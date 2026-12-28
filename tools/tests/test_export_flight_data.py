"""tools/export_flight_data.py 的单元测试。"""

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from export_flight_data import build, extract_from_lua  # noqa: E402


class ExportFlightDataTest(unittest.TestCase):
    def test_extract_and_build(self):
        lua_src = """
        ns.MapFlights = {
            nodes = {
                [2] = { "Stormwind, Elwynn", 0, -8832.8, 478.6, 1 },
                [4] = { "Sentinel Hill, Westfall", 0, -10628.9, 1036.7, 1 },
            },
            paths = {
                { 2, 4, 2100.4, 50, { -8832, 478, -10628, 1036 } },
                { 4, 2, 2150.6, 50, { -10628, 1036, -8832, 478 } },
            },
        }
        """
        extracted = extract_from_lua(lua_src)
        self.assertEqual(len(extracted["nodes"]), 2)
        self.assertEqual(extracted["edges"], [[2, 4, 2100], [4, 2, 2151]])
        built = build(extracted)
        self.assertEqual(built["speed"], 30)
        self.assertEqual(built["nodes"][2], ["Stormwind, Elwynn", 0, 1])
        self.assertEqual(built["edges"][2], [[4, 2100]])


if __name__ == "__main__":
    unittest.main()
