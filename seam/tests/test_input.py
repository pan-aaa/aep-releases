# -*- coding: utf-8 -*-
"""输入/焦点状态（spec 用户故事 10，实现决策 §6）。

规则：捕获授予/拒绝、非法输入拒绝且不污染状态、取消即释放并恢复焦点。
"""
import unittest

from seam.core import Event, MigrationSeam
from seam.tests.helpers import FakeClock

DOMAIN = "input"
ALLOWED_KEYS = {"up", "down", "left", "right", "enter", "back"}


def ev(type_, payload, seq, ts=10_000):
    return Event(DOMAIN, type_, payload, ts_ms=ts, seq=seq)


class InputTest(unittest.TestCase):
    def setUp(self):
        self.seam = MigrationSeam(vehicle="ep32", clock_ms=FakeClock(10_000))
        self.m = self.seam._machines[DOMAIN]

    def feed(self, *events):
        for e in events:
            v = self.seam.on_event(e)
            self.assertIs(v.value, "accepted", f"{e} -> {v}")

    def test_capture_then_keys_accepted(self):
        """正向：捕获授予后方向/确认键被接受。"""
        self.feed(ev("input_capture", {"granted": True}, 1))
        self.assertEqual(self.m.snapshot()["capture"], "captured")
        self.feed(ev("key", {"code": "enter"}, 2))
        self.feed(ev("key", {"code": "down"}, 3))
        snap = self.m.snapshot()
        self.assertEqual(snap["accepted_keys"], ["enter", "down"])
        self.assertEqual(snap["reason"], "")

    def test_capture_denied_releases_focus(self):
        """异常：捕获拒绝 → 保持释放并记录原因（可恢复）。"""
        self.feed(ev("input_capture", {"granted": False}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["capture"], "released")
        self.assertEqual(snap["reason"], "capture_denied")

    def test_illegal_key_rejected_without_state_damage(self):
        """异常：非法键被拒绝，状态不受污染。"""
        self.feed(ev("input_capture", {"granted": True}, 1))
        self.feed(ev("key", {"code": "evil_key"}, 2))
        snap = self.m.snapshot()
        self.assertEqual(snap["accepted_keys"], [])
        self.assertEqual(snap["reason"], "illegal_input")
        self.assertEqual(snap["capture"], "captured")

    def test_cancel_releases_and_restores(self):
        """退出：取消 → 释放捕获、恢复焦点。"""
        self.feed(ev("input_capture", {"granted": True}, 1))
        self.feed(ev("key", {"code": "up"}, 2))
        self.feed(ev("cancel", {}, 3))
        snap = self.m.snapshot()
        self.assertEqual(snap["capture"], "released")
        self.assertEqual(snap["reason"], "cancelled")


if __name__ == "__main__":
    unittest.main()
