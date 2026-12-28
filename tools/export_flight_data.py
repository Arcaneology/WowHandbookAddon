#!/usr/bin/env python3
"""从 tools/data/flight-paths.json 生成飞行网络数据 WowHandbook/Data/FlightPaths.lua。

用于飞行计时器在首次飞某航段时按最短航线长度估算飞行时间（约 30 码/秒）；飞过的航段自动记录实测耗时。
只存节点 ID、英文名（兜底匹配）、阵营位掩码（1 联盟、2 部落、3 双阵营）与有向航段长度（码）。

用法（仓库根目录）：
    python3 tools/export_flight_data.py [--json /path/to/flight-paths.json]
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
DEFAULT_JSON = REPO_ROOT / "tools" / "data" / "flight-paths.json"
OUTPUT = REPO_ROOT / "WowHandbook" / "Data" / "FlightPaths.lua"

sys.path.insert(0, str(REPO_ROOT / "tools"))
from export_site_data import load, lua_value  # noqa: E402


def extract_from_lua(lua_text: str) -> dict:
    """从游戏飞行表 Lua 源码提取节点和航段长度（不保留地图绘制点列）。"""
    node_re = re.compile(
        r'\[(\d+)\]\s*=\s*\{\s*"((?:[^"\\]|\\.)*)"\s*,\s*(-?\d+)\s*,\s*[-0-9.]+\s*,\s*[-0-9.]+\s*,\s*(\d+)\s*\}'
    )
    path_re = re.compile(
        r'\{\s*(\d+)\s*,\s*(\d+)\s*,\s*([0-9.]+)\s*,\s*\d+\s*,\s*\{'
    )
    nodes = {}
    for match in node_re.finditer(lua_text):
        node_id = int(match.group(1))
        name = match.group(2).replace('\\"', '"')
        continent = int(match.group(3))
        factions = int(match.group(4))
        nodes[str(node_id)] = {"name": name, "continent": continent, "factions": factions}
    edges = []
    seen = set()
    for match in path_re.finditer(lua_text):
        src = int(match.group(1))
        dst = int(match.group(2))
        length = int(round(float(match.group(3))))
        key = (src, dst)
        if key not in seen and str(src) in nodes and str(dst) in nodes and length > 0:
            seen.add(key)
            edges.append([src, dst, length])
    edges.sort()
    return {
        "speed": 30,
        "nodes": dict(sorted(nodes.items(), key=lambda kv: int(kv[0]))),
        "edges": edges,
    }


def build(data: dict) -> dict:
    nodes = {}
    for key, info in (data.get("nodes") or {}).items():
        node_id = int(key)
        nodes[node_id] = [
            info["name"],
            int(info.get("continent", 0)),
            int(info.get("factions", 3)),
        ]
    edges = {}
    for row in data.get("edges") or []:
        src, dst, length = int(row[0]), int(row[1]), int(row[2])
        if src in nodes and dst in nodes and length > 0:
            edges.setdefault(src, []).append([dst, length])
    for src in edges:
        edges[src].sort()
    return {
        "speed": int(data.get("speed") or 30),
        "nodes": dict(sorted(nodes.items())),
        "edges": dict(sorted(edges.items())),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--json", type=Path, default=DEFAULT_JSON)
    parser.add_argument("--extract-lua", type=Path, default=None, help="从 Lua 飞行数据文件提取并更新 JSON")
    args = parser.parse_args()
    if args.extract_lua:
        extracted = extract_from_lua(args.extract_lua.read_text(encoding="utf-8"))
        args.json.parent.mkdir(parents=True, exist_ok=True)
        args.json.write_text(json.dumps(extracted, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(f"已提取 {args.json.name}：{len(extracted['nodes'])} 个飞行点，{len(extracted['edges'])} 条航段")
    data = build(load(args.json))
    OUTPUT.write_text(
        "-- 自动生成的数据文件，请勿手工编辑（tools/export_flight_data.py）。\n"
        "local ADDON_NAME, ns = ...\n"
        "ns.Data = ns.Data or {}\n"
        f"ns.Data.flightPaths = {lua_value(data)}\n",
        encoding="utf-8",
    )
    edge_count = sum(len(v) for v in data["edges"].values())
    print(f"FlightPaths.lua：{len(data['nodes'])} 个飞行点，{edge_count} 条航段")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
