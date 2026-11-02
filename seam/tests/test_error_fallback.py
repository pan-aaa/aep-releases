# -*- coding: utf-8 -*-
"""异常/降级（spec 用户故事 15，实现决策 §6）。

规则：任一服务死亡 → 记录错误、可见错误态，但桌面保持可用（不卡死黑屏）；
恢复清除对应错误；部分恢复不影响其他错误。
"""
import unittest

from seam.core import Event, MigrationSeam
from seam.tests.helpers import FakeClock

DOMAIN = "error_fallback"


def ev(type_, payload, seq, ts=10_000):
    return Event(DOMAIN, type_, payload, ts_ms=ts, seq=seq)


class ErrorFallbackTest(unittest.TestCase):
    def setUp(self):
        self.seam = MigrationSeam(vehicle="ep32", clock_ms=FakeClock(10_000))
        self.m = self.seam._machines[DOMAIN]

    def feed(self, *events):
        for e in events:
            v = self.seam.on_event(e)
            self.assertIs(v.value, "accepted", f"{e} -> {v}")

    def test_service_death_keeps_desktop_usable(self):
        """异常：Unity 死亡 → 错误可观测，但桌面可用（不卡死/不黑屏）。"""
        self.feed(ev("service_died", {"service": "unity"}, 1))
        snap = self.m.snapshot()
        self.assertIn("unity", snap["active_errors"])
        self.assertTrue(snap["error_surface_visible"])
        self.assertTrue(snap["desktop_usable"])

    def test_recover_clears_error(self):
        """退出：服务恢复 → 清除对应错误。"""
        self.feed(ev("service_died", {"service": "map"}, 1))
        self.feed(ev("recover", {"service": "map"}, 2))
        snap = self.m.snapshot()
        self.assertEqual(snap["active_errors"], {})
        self.assertFalse(snap["error_surface_visible"])
        self.assertEqual(snap["reason"], "")

    def test_partial_recover_keeps_other_errors(self):
        """异常：多服务失败后仅一个恢复 → 其余错误保留。"""
        self.feed(
            ev("service_died", {"service": "unity"}, 1),
            ev("service_died", {"service": "car_service"}, 2),
            ev("recover", {"service": "unity"}, 3),
        )
        snap = self.m.snapshot()
        self.assertNotIn("unity", snap["active_errors"])
        self.assertIn("car_service", snap["active_errors"])

    def test_unknown_service_rejected_safely(self):
        """异常：未知服务名 → 安全拒绝记录，状态不受污染。"""
        self.feed(ev("service_died", {"service": "mystery_svc"}, 1))
        snap = self.m.snapshot()
        self.assertEqual(snap["active_errors"], {})
        self.assertEqual(snap["reason"], "unknown_service")


if __name__ == "__main__":
    unittest.main()
