# -*- coding: utf-8 -*-
"""动画/转场状态（spec 实现决策 §6）。

规则：转场按 id 登记；快速重复点击幂等（同一 id 只登记一次，不卡死）；
end 移除；中断清空全部并记录原因；未知 id 的 end 防御性忽略。
"""
import unittest

from seam.core import Event, MigrationSeam
from seam.tests.helpers import FakeClock

DOMAIN = "animation"


def ev(type_, payload, seq, ts=10_000):
    return Event(DOMAIN, type_, payload, ts_ms=ts, seq=seq)


class AnimationTest(unittest.TestCase):
    def setUp(self):
        self.seam = MigrationSeam(vehicle="ep32", clock_ms=FakeClock(10_000))
        self.m = self.seam._machines[DOMAIN]

    def feed(self, *events):
        for e in events:
            v = self.seam.on_event(e)
            self.assertIs(v.value, "accepted", f"{e} -> {v}")

    def test_transition_start_end(self):
        """正向：start → busy；end → idle。"""
        self.feed(ev("transition", {"id": "t1", "action": "start"}, 1))
        self.assertTrue(self.m.snapshot()["busy"])
        self.feed(ev("transition", {"id": "t1", "action": "end"}, 2))
        snap = self.m.snapshot()
        self.assertFalse(snap["busy"])
        self.assertEqual(snap["reason"], "")

    def test_rapid_reclick_is_idempotent(self):
        """异常：快速重复点击（同 id 多次 start）不叠加、不卡死。"""
        self.feed(
            ev("transition", {"id": "t1", "action": "start"}, 1),
            ev("transition", {"id": "t1", "action": "start"}, 2),
            ev("transition", {"id": "t1", "action": "start"}, 3),
        )
        snap = self.m.snapshot()
        self.assertEqual(snap["active"], ["t1"])
        self.feed(ev("transition", {"id": "t1", "action": "end"}, 4))
        self.assertFalse(self.m.snapshot()["busy"])

    def test_interrupt_clears_all(self):
        """异常：中断清空全部转场并记录原因。"""
        self.feed(
            ev("transition", {"id": "a", "action": "start"}, 1),
            ev("transition", {"id": "b", "action": "start"}, 2),
            ev("transition", {"id": "", "action": "interrupt"}, 3),
        )
        snap = self.m.snapshot()
        self.assertFalse(snap["busy"])
        self.assertEqual(snap["reason"], "interrupted")

    def test_end_unknown_id_is_defensive_noop(self):
        """异常：end 未知 id → 忽略，不产生错误状态。"""
        self.feed(ev("transition", {"id": "ghost", "action": "end"}, 1))
        snap = self.m.snapshot()
        self.assertFalse(snap["busy"])
        self.assertEqual(snap["reason"], "")


if __name__ == "__main__":
    unittest.main()
