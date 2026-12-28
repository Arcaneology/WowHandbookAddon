#!/usr/bin/env python3
"""任务奖励补充数据：抓取到 tools/data/quest-rewards.json，再生成 WowHandbook/Data/QuestRewards.lua。

网站的副本任务数据（Data/Quests.lua）只有一部分任务带奖励，解谜助手的任务链（SecretChains、EpicChains）
完全没有逐环奖励。这里按任务 ID 从无限图鉴（wuxianwow.com，国服客户端与服务器下发的任务记录）
的任务页 Markdown 取经验、金钱、奖励物品与任选物品，只存 ID 与数值；物品名称、图标运行时向客户端获取。

抓取范围：解谜助手各条链用到的任务（lua tools/list_chain_quests.lua），加上 Data/Quests.lua 里没有奖励的任务。

用法（仓库根目录）：
    python3 tools/export_quest_rewards.py --fetch   # 重新抓取并生成
    python3 tools/export_quest_rewards.py           # 只用已抓取的 JSON 生成
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
import time
import urllib.error
import urllib.request
from datetime import date
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
DATA_JSON = REPO_ROOT / "tools" / "data" / "quest-rewards.json"
QUESTS_LUA = REPO_ROOT / "WowHandbook" / "Data" / "Quests.lua"
OUTPUT = REPO_ROOT / "WowHandbook" / "Data" / "QuestRewards.lua"
SOURCE_URL = "https://wuxianwow.com/quest/{id}.md"

sys.path.insert(0, str(REPO_ROOT / "tools"))
from export_site_data import lua_value  # noqa: E402

MONEY_UNITS = {"金": 10000, "银": 100, "铜": 1}
ITEM_RE = re.compile(r"^- \[[^\]]*?(?: ×(\d+))?\]\(https://wuxianwow\.com/item/(\d+)\)")


def parse_money(text: str) -> int | None:
    total = 0
    for amount, unit in re.findall(r"(\d+)\s*(金|银|铜)", text or ""):
        total += int(amount) * MONEY_UNITS[unit]
    return total or None


def parse_markdown(text: str) -> dict:
    """从无限图鉴任务页 Markdown 取奖励：{xp, money, items, choices}，没有的键不出现。"""
    rewards: dict = {}
    section = None
    for line in text.splitlines():
        row = re.match(r"^\| (经验|金钱) \| (.+?) \|$", line)
        if row:
            if row.group(1) == "经验" and row.group(2).strip().isdigit():
                rewards["xp"] = int(row.group(2).strip())
            elif row.group(1) == "金钱":
                money = parse_money(row.group(2))
                if money:
                    rewards["money"] = money
            continue
        if line.startswith("## "):
            heading = line[3:]
            if heading.startswith("奖励物品"):
                section = "items"
            elif heading.startswith("可选奖励"):
                section = "choices"
            else:
                section = None
            continue
        if section:
            item = ITEM_RE.match(line)
            if item:
                rewards.setdefault(section, []).append({"id": int(item.group(2)), "count": int(item.group(1) or 1)})
    return rewards


def chain_quest_ids() -> list[int]:
    out = subprocess.run(["lua", "tools/list_chain_quests.lua"], cwd=REPO_ROOT, check=True,
                         capture_output=True, text=True).stdout
    return [int(x) for x in out.split()]


def quests_without_rewards(lua_text: str) -> list[int]:
    """Data/Quests.lua 里没有 rewards 的任务 ID。"""
    parts = re.split(r"\n    \[(\d+)\] = \{", lua_text)
    ids = []
    for index in range(1, len(parts), 2):
        if "rewards = {" not in parts[index + 1]:
            ids.append(int(parts[index]))
    return ids


def fetch_one(qid: int, tries: int = 3) -> dict:
    """取一个任务页；404 表示图鉴里没有这个任务，记成空；连接出错时重试。"""
    request = urllib.request.Request(SOURCE_URL.format(id=qid), headers={"User-Agent": "WowHandbookAddon-export"})
    for attempt in range(tries):
        try:
            with urllib.request.urlopen(request, timeout=30) as response:
                return parse_markdown(response.read().decode("utf-8"))
        except urllib.error.HTTPError as error:
            if error.code == 404:
                return {}
            last = error
        except Exception as error:  # 连接中断等
            last = error
        time.sleep(1 + attempt)
    print(f"  {qid}: {last}", file=sys.stderr)
    return {}


def fetch(ids: list[int], delay: float) -> dict:
    quests = {}
    for count, qid in enumerate(ids, 1):
        quests[str(qid)] = fetch_one(qid)
        if count % 50 == 0:
            print(f"  {count}/{len(ids)}", file=sys.stderr)
        time.sleep(delay)
    return quests


def build(data: dict) -> dict:
    return {int(qid): rewards for qid, rewards in sorted(data.get("quests", {}).items(), key=lambda kv: int(kv[0]))
            if rewards}


def write_lua(rewards: dict, path: Path = OUTPUT) -> None:
    lines = [
        "-- 自动生成的数据文件，请勿手工编辑。由 tools/export_quest_rewards.py 生成。",
        "-- 任务奖励补充：解谜助手任务链与副本任务数据里缺奖励的任务；来源无限图鉴 wuxianwow.com（国服客户端与服务器任务记录）。",
        "local ADDON_NAME, ns = ...",
        "ns.Data = ns.Data or {}",
        "ns.Data.questRewards = " + lua_value(rewards, 0),
        "",
    ]
    path.write_text("\n".join(lines), encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--fetch", action="store_true", help="重新从无限图鉴抓取")
    parser.add_argument("--delay", type=float, default=0.2, help="两次请求之间的间隔（秒）")
    args = parser.parse_args()
    if args.fetch:
        ids = sorted(set(chain_quest_ids()) | set(quests_without_rewards(QUESTS_LUA.read_text(encoding="utf-8"))))
        print(f"fetching {len(ids)} quests", file=sys.stderr)
        data = {"source": "wuxianwow.com", "fetched": date.today().isoformat(), "quests": fetch(ids, args.delay)}
        DATA_JSON.write_text(json.dumps(data, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    data = json.loads(DATA_JSON.read_text(encoding="utf-8"))
    rewards = build(data)
    write_lua(rewards)
    print(f"{OUTPUT.relative_to(REPO_ROOT)}: {len(rewards)} quests with rewards", file=sys.stderr)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
