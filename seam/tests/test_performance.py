# -*- coding: utf-8 -*-
"""性能预算（spec 验收门槛：首帧/掉帧不劣化）。

规则：首帧超预算或掉帧累计超阈值 → 触发 degrade_animation 信号
（协调动画域降级）并记录原因；预算数值为 L1 常量，L2 基线测量后冻结。
"""
import unittest

from seam.core import Event, MigrationSeam
from seam.tests.helpers import FakeClock
from seam.domains.performance import FIRST_FRAME_BUDGET_MS, DROPPED_FRAME_BUDGET

DOMAIN = "performance"


def ev(type_, payload, seq, ts=10_000):
    return Event(DOMAIN, type_, payload, ts_ms=ts, seq=seq)


class PerformanceTest(unittest.TestCase):
    def setUp(self):
        self.seam = MigrationSeam(vehicle="ep32", clock_ms=FakeClock(10_000))
        self.m = self.seam._machines[DOMAIN]

    def feed(self, *events):
        for e in events:
            v = self.seam.on_event(e)
            self.assertIs(v.value, "accepted", f"{e} -> {v}")

    def test_within_budget_no_degrade(self):
        """正向：首帧与掉帧在预算内 → 不降级。"""
        self.feed(ev("first_frame", {"ms": 800}, 1))
        self.feed(ev("frame", {"dropped": 5}, 2))
        snap = self.m.snapshot()
        self.assertTrue(snap["within_budget"])
        self.assertFalse(snap["degrade_animation"])

    def test_first_frame_over_budget_degrades(self):
        """异常：首帧超预算 → 降级动画并记录原因。"""
        self.feed(ev("first_frame", {"ms": FIRST_FRAME_BUDGET_MS + 1}, 1))
        snap = self.m.snapshot()
        self.assertFalse(snap["within_budget"])
        self.assertTrue(snap["degrade_animation"])
        self.assertEqual(snap["reason"], "first_frame_over_budget")

    def test_dropped_frames_accumulate_to_breach(self):
        """异常：掉帧累计超阈值 → 降级。"""
        for i in range(7):
            self.feed(ev("frame", {"dropped": 5}, i + 1))
        snap = self.m.snapshot()
        self.assertFalse(snap["within_budget"])
        self.assertTrue(snap["degrade_animation"])
        self.assertEqual(snap["reason"], "dropped_frames_over_budget")

    def test_rollback_resets_budget_state(self):
        self.feed(ev("first_frame", {"ms": FIRST_FRAME_BUDGET_MS + 1}, 1))
        self.assertTrue(self.m.snapshot()["degrade_animation"])
        self.seam.rollback()
        snap = self.m.snapshot()
        self.assertTrue(snap["within_budget"])
        self.assertFalse(snap["degrade_animation"])


if __name__ == "__main__":
    unittest.main()
