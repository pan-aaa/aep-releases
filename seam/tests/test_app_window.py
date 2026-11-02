# -*- coding: utf-8 -*-
"""应用框/窗口生命周期（spec 用户故事 9-10，实现决策 §2）。

规则：创建/全屏/退出/关闭生命周期由接缝协调；关闭与创建失败后焦点
恢复到桌面；键盘遮挡可恢复；失败必须回收（不卡死）。
"""
import unittest

from seam.core import Event, MigrationSeam
from seam.tests.helpers import FakeClock

DOMAIN = "app_window"


def ev(type_, payload, seq, ts=10_000):
    return Event(DOMAIN, type_, payload, ts_ms=ts, seq=seq)


class AppWindowTest(unittest.TestCase):
    def setUp(self):
        self.seam = MigrationSeam(vehicle="ep32", clock_ms=FakeClock(10_000))
        self.m = self.seam._machines[DOMAIN]

    def feed(self, *events):
        for e in events:
            v = self.seam.on_event(e)
            self.assertIs(v.value, "accepted", f"{e} -> {v}")

    def test_full_lifecycle_with_focus(self):
        """正向：打开→全屏→退出→关闭，焦点全程归属正确。"""
        self.feed(ev("window", {"action": "open", "target": "maps"}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["app_window"], "open")
        self.assertEqual(snap["focus_owner"], "app_frame")
        self.feed(ev("window", {"action": "fullscreen", "target": "maps"}, 2))
        self.assertEqual(self.m.snapshot()["app_window"], "fullscreen")
        self.feed(ev("window", {"action": "exit", "target": "maps"}, 3))
        self.assertEqual(self.m.snapshot()["app_window"], "open")
        self.feed(ev("window", {"action": "close", "target": "maps"}, 4))
        snap = self.m.snapshot()
        self.assertEqual(snap["app_window"], "closed")
        self.assertEqual(snap["focus_owner"], "desktop")

    def test_close_restores_focus_and_back_key(self):
        """退出：关闭后焦点恢复桌面（返回键/方向盘回到正确对象）。"""
        self.feed(ev("window", {"action": "open", "target": "music"}, 1))
        self.feed(ev("window", {"action": "close", "target": "music"}, 2))
        snap = self.m.snapshot()
        self.assertEqual(snap["focus_owner"], "desktop")
        self.assertEqual(snap["reason"], "")

    def test_create_failure_recovers_to_desktop(self):
        """异常：创建失败 → 关闭回收、焦点回桌面、原因可观测。"""
        self.feed(ev("create_failed", {"detail": "surface_null"}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["app_window"], "closed")
        self.assertEqual(snap["focus_owner"], "desktop")
        self.assertEqual(snap["reason"], "create_failed")
        self.assertTrue(snap["recoverable"])

    def test_keyboard_occlusion_recovers(self):
        """异常：键盘遮挡 → 标记遮挡；键盘收起 → 恢复。"""
        self.feed(ev("window", {"action": "open", "target": "search"}, 1))
        self.feed(ev("keyboard", {"occluded": True}, 2))
        self.assertTrue(self.m.snapshot()["occluded"])
        self.feed(ev("keyboard", {"occluded": False}, 3))
        self.assertFalse(self.m.snapshot()["occluded"])
        self.assertEqual(self.m.snapshot()["app_window"], "open")

    def test_unknown_action_is_ignored_safely(self):
        """异常：未知动作 → 状态不变（不漂移）。"""
        self.feed(ev("window", {"action": "open", "target": "maps"}, 1))
        self.feed(ev("window", {"action": "weird", "target": "maps"}, 2))
        self.assertEqual(self.m.snapshot()["app_window"], "open")


if __name__ == "__main__":
    unittest.main()
