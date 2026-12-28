"""tools/export_connections_data.py 的单元测试。"""

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from export_connections_data import build  # noqa: E402


class ExportConnectionsDataTest(unittest.TestCase):
    def test_build_preserves_chapters_levels_and_challenge(self):
        sample = {
            "version": 1,
            "chapters": [
                {
                    "id": "ch1",
                    "title": {"en": "Chapter One", "zh": "第一章"},
                    "levels": [
                        {
                            "id": "ch1-1",
                            "band": "Easy",
                            "groups": [
                                {
                                    "tag": "t1",
                                    "title": {"en": "Group A", "zh": "第一组"},
                                    "terms": [
                                        {"id": "a1", "name": "Alpha", "nameZh": "甲"},
                                        {"id": "a2", "name": "Beta"},
                                    ],
                                }
                            ],
                        }
                    ],
                    "challenge": {
                        "id": "ch1-x",
                        "band": "Hard",
                        "groups": [],
                    },
                }
            ],
        }
        out = build(sample)
        self.assertEqual(out["version"], 1)
        self.assertEqual(len(out["chapters"]), 1)
        ch = out["chapters"][0]
        self.assertEqual(ch["title"], {"enUS": "Chapter One", "zhCN": "第一章"})
        self.assertEqual(len(ch["levels"]), 1)
        terms = ch["levels"][0]["groups"][0]["terms"]
        self.assertEqual(terms[0], {"id": "a1", "enUS": "Alpha", "zhCN": "甲"})
        self.assertEqual(terms[1], {"id": "a2", "enUS": "Beta", "zhCN": "Beta"})
        self.assertEqual(ch["challenge"]["id"], "ch1-x")


if __name__ == "__main__":
    unittest.main()
