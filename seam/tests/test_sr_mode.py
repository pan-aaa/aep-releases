# -*- coding: utf-8 -*-
"""SR 驾驶模式状态（spec 用户故事 4、实现决策 §3）。

规则：模式只由真实车辆信号驱动；信号缺失/未知→显式不可用（不伪造模式）；
冷启动恢复：持久化值有效才恢复，损坏/非法→不可用并标注原因。
"""
import unittest

from seam.core import Event, MigrationSeam
from seam.tests.helpers import FakeClock

DOMAIN = "sr_mode"
MODES = ("normal", "eco", "sport", "dantaban")


def ev(type_, payload, seq, ts=10_000):
    return Event(DOMAIN, type_, payload, ts_ms=ts, seq=seq)


class SrHarness(unittest.TestCase):
    def setUp(self):
        self.seam = MigrationSeam(vehicle="ep32", clock_ms=FakeClock(10_000))
        self.m = self.seam._machines[DOMAIN]


class TestSrMode(SrHarness):
    def test_mode_transitions(self):
        """正向：Normal→Eco→Sport→单踏板 切换全部生效。"""
        for i, mode in enumerate(MODES):
            self.seam.on_event(ev("drive_mode", {"mode": mode}, i + 1))
            self.assertEqual(self.m.snapshot()["mode"], mode)

    def test_unknown_mode_shows_unavailable(self):
        """异常：未知模式值 → 不可用（不伪造模式）。"""
        self.seam.on_event(ev("drive_mode", {"mode": "normal"}, 1))
        self.seam.on_event(ev("drive_mode", {"mode": "weird"}, 2))
        snap = self.m.snapshot()
        self.assertIsNone(snap["mode"])
        self.assertEqual(snap["reason"], "unknown_signal")

    def test_signal_lost_shows_unavailable(self):
        """异常：车辆信号缺失 → 不可用 signal_missing。"""
        self.seam.on_event(ev("drive_mode", {"mode": "eco"}, 1))
        self.seam.on_event(ev("signal_lost", {}, 2))
        snap = self.m.snapshot()
        self.assertIsNone(snap["mode"])
        self.assertEqual(snap["reason"], "signal_missing")

    def test_restore_valid_persisted_mode(self):
        """冷启动恢复：持久化值合法 → 恢复该模式。"""
        self.m.restore("sport")
        self.assertEqual(self.m.snapshot()["mode"], "sport")

    def test_restore_invalid_value_is_unavailable(self):
        """冷启动恢复：损坏/非法持久化值 → 不可用 restore_invalid。"""
        self.m.restore("garbage")
        snap = self.m.snapshot()
        self.assertIsNone(snap["mode"])
        self.assertEqual(snap["reason"], "restore_invalid")

    def test_initial_state_unavailable(self):
        """首次启动（无信号无持久化）→ 不可用 no_signal。"""
        snap = self.m.snapshot()
        self.assertIsNone(snap["mode"])
        self.assertEqual(snap["reason"], "no_signal")

    def test_rollback_resets_to_unavailable(self):
        self.seam.on_event(ev("drive_mode", {"mode": "sport"}, 1))
        self.seam.rollback()
        snap = self.m.snapshot()
        self.assertIsNone(snap["mode"])
        self.assertEqual(snap["reason"], "rolled_back")


if __name__ == "__main__":
    unittest.main()
