# -*- coding: utf-8 -*-
"""分屏布局状态（spec 用户故事 11-12，实现决策 §2）。

规则：分屏进入需地图就绪；分割线拖动不得越界（钳制到边界）；
广播丢失/地图未就绪 → 降级单窗/原车布局；退出恢复正常。
"""
import unittest

from seam.core import Event, MigrationSeam
from seam.tests.helpers import FakeClock

DOMAIN = "split_screen"
RATIO_MIN, RATIO_MAX = 0.2, 0.8


def ev(type_, payload, seq, ts=10_000):
    return Event(DOMAIN, type_, payload, ts_ms=ts, seq=seq)


class SplitScreenTest(unittest.TestCase):
    def setUp(self):
        self.seam = MigrationSeam(vehicle="ep32", clock_ms=FakeClock(10_000))
        self.m = self.seam._machines[DOMAIN]

    def feed(self, *events):
        for e in events:
            v = self.seam.on_event(e)
            self.assertIs(v.value, "accepted", f"{e} -> {v}")

    def test_enter_split_and_drag(self):
        """正向：地图就绪进入分屏，拖动分割线生效。"""
        self.feed(ev("split_enter", {"map_ready": True}, 1))
        self.assertEqual(self.m.snapshot()["mode"], "split")
        self.feed(ev("divider_drag", {"ratio": 0.65}, 2))
        self.assertAlmostEqual(self.m.snapshot()["ratio"], 0.65)

    def test_drag_clamped_to_bounds(self):
        """边界：拖动越界被钳制，不超出边界。"""
        self.feed(ev("split_enter", {"map_ready": True}, 1))
        self.feed(ev("divider_drag", {"ratio": 0.95}, 2))
        self.assertAlmostEqual(self.m.snapshot()["ratio"], RATIO_MAX)
        self.feed(ev("divider_drag", {"ratio": 0.05}, 3))
        self.assertAlmostEqual(self.m.snapshot()["ratio"], RATIO_MIN)

    def test_map_not_ready_degrades_to_single(self):
        """异常：地图未就绪 → 降级单窗（原车布局）。"""
        self.feed(ev("split_enter", {"map_ready": False}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["mode"], "single")
        self.assertEqual(snap["reason"], "map_not_ready")

    def test_broadcast_lost_degrades(self):
        """异常：分屏中广播丢失 → 降级并记录原因。"""
        self.feed(ev("split_enter", {"map_ready": True}, 1))
        self.feed(ev("broadcast_lost", {}, 2))
        snap = self.m.snapshot()
        self.assertEqual(snap["mode"], "degraded")
        self.assertEqual(snap["reason"], "broadcast_lost")

    def test_split_exit_returns_single(self):
        """退出：分屏退出 → 单窗，无残留比例。"""
        self.feed(ev("split_enter", {"map_ready": True}, 1))
        self.feed(ev("divider_drag", {"ratio": 0.7}, 2))
        self.feed(ev("split_exit", {}, 3))
        snap = self.m.snapshot()
        self.assertEqual(snap["mode"], "single")
        self.assertEqual(snap["reason"], "")


if __name__ == "__main__":
    unittest.main()
