#!/usr/bin/env python3
"""从网站数据生成插件内小游戏（Azeroth Connections）题库 WowHandbook/Data/Connections.lua。

来源是网站 src/data/games/connections/levels.json（4 章 × 10 关 + 4 个挑战关，中英文双语）。
只读网站仓库。用法（仓库根目录）：
    python3 tools/export_connections_data.py [--site /path/to/WowHandbook] [--json /path/to/levels.json]
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
OUTPUT = REPO_ROOT / "WowHandbook" / "Data" / "Connections.lua"

sys.path.insert(0, str(REPO_ROOT / "tools"))
from export_site_data import DEFAULT_SITE, load, lua_value  # noqa: E402


def convert_board(board: dict) -> dict:
    groups = []
    for group in board.get("groups", []):
        title = group.get("title") or {}
        en_title = title.get("en") or ""
        zh_title = title.get("zh") or en_title
        terms = []
        for term in group.get("terms", []):
            en_name = term.get("name") or ""
            zh_name = term.get("nameZh") or en_name
            terms.append({
                "id": term["id"],
                "enUS": en_name,
                "zhCN": zh_name,
            })
        groups.append({
            "title": {"enUS": en_title, "zhCN": zh_title},
            "terms": terms,
        })
    return {
        "id": board["id"],
        "band": board.get("band") or "Easy",
        "groups": groups,
    }


def build(data: dict) -> dict:
    chapters = []
    for chapter in data.get("chapters", []):
        title = chapter.get("title") or {}
        en_title = title.get("en") or ""
        zh_title = title.get("zh") or en_title
        levels = [convert_board(level) for level in chapter.get("levels", [])]
        entry = {
            "id": chapter["id"],
            "title": {"enUS": en_title, "zhCN": zh_title},
            "levels": levels,
        }
        if chapter.get("challenge"):
            entry["challenge"] = convert_board(chapter["challenge"])
        chapters.append(entry)
    return {
        "version": data.get("version") or 1,
        "chapters": chapters,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--site", type=Path, default=DEFAULT_SITE)
    parser.add_argument("--json", type=Path, default=None, help="levels.json（默认取网站仓库里的）")
    args = parser.parse_args()
    source = args.json or args.site / "src" / "data" / "games" / "connections" / "levels.json"
    data = build(load(source))
    OUTPUT.write_text(
        "-- 自动生成的数据文件，请勿手工编辑（tools/export_connections_data.py）。\n"
        "local ADDON_NAME, ns = ...\n"
        "ns.Data = ns.Data or {}\n"
        f"ns.Data.connections = {lua_value(data)}\n",
        encoding="utf-8",
    )
    total_levels = sum(len(c["levels"]) + (1 if c.get("challenge") else 0) for c in data["chapters"])
    print(f"Connections.lua：{len(data['chapters'])} 章，共 {total_levels} 关")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
