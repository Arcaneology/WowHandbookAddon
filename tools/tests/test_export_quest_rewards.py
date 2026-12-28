"""tools/export_quest_rewards.py 的单元测试。"""

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from export_quest_rewards import build, parse_markdown, parse_money, quests_without_rewards  # noqa: E402

PAGE = """# 莱恩的净化

| 项目 | 内容 |
|---|---|
| 经验 | 3050 |
| 金钱 | 1金 70银 5铜 |
| 声望 | 达纳苏斯 +150 |

## 需要

- [兰恩·血牙的颅骨 ×1](https://wuxianwow.com/item/5388)

## 可选奖励（任选其一）

- [冰川石](https://wuxianwow.com/item/5815) · 双手 · 双手锤
- [开槽之刃](https://wuxianwow.com/item/17046) · 单手 · 单手斧

## 奖励物品

- [真银之戒](https://wuxianwow.com/item/1116) · 戒指
- [治疗药水 ×5](https://wuxianwow.com/item/929)

## 前后任务

- [前一个](https://wuxianwow.com/quest/1045) · 前一个任务
"""


class ExportQuestRewardsTest(unittest.TestCase):
    def test_parse_markdown(self):
        rewards = parse_markdown(PAGE)
        self.assertEqual(rewards["xp"], 3050)
        self.assertEqual(rewards["money"], 17005)
        self.assertEqual(rewards["choices"], [{"id": 5815, "count": 1}, {"id": 17046, "count": 1}])
        self.assertEqual(rewards["items"], [{"id": 1116, "count": 1}, {"id": 929, "count": 5}])

    def test_required_items_are_not_rewards(self):
        rewards = parse_markdown(PAGE)
        ids = [item["id"] for item in rewards["items"] + rewards["choices"]]
        self.assertNotIn(5388, ids)

    def test_parse_money(self):
        self.assertEqual(parse_money("2金 70银"), 27000)
        self.assertIsNone(parse_money("无"))

    def test_build_drops_empty(self):
        self.assertEqual(build({"quests": {"10": {}, "2": {"xp": 5}}}), {2: {"xp": 5}})

    def test_quests_without_rewards(self):
        lua = 'ns.Data.quests = {\n    [1] = {\n        rewards = {\n        },\n    },\n    [2] = {\n        level = 3,\n    },\n}'
        self.assertEqual(quests_without_rewards(lua), [2])


if __name__ == "__main__":
    unittest.main()
