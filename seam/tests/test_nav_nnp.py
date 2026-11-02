# -*- coding: utf-8 -*-
"""导航/NNP 导航线门控（P0，spec 用户故事 1-3、23-24）。

规则（research/03 最小原车逻辑接缝）：
- 线可见 = 服务绑定 ∧ Surface 存活 ∧ 有有效路线 ∧ 路线未过期 ∧ NNP 处于 active。
- NNP 关闭/待机/暂停/故障/接管/校准、路线无效/过期、服务死亡、Surface 丢失、
  状态未知 → 立即隐藏并记录原因；禁止伪造智驾/导航信号。
"""
import unittest

from seam.core import Event, MigrationSeam
from seam.tests.helpers import FakeClock

DOMAIN = "nav_nnp"


def ev(type_, payload, seq, ts=10_000):
    return Event(DOMAIN, type_, payload, ts_ms=ts, seq=seq)


class NnpHarness(unittest.TestCase):
    def setUp(self):
        self.seam = MigrationSeam(vehicle="ep32", clock_ms=FakeClock(10_000))
        self.m = self.seam._machines[DOMAIN]

    def feed(self, *events):
        for i, e in enumerate(events):
            v = self.seam.on_event(e)
            self.assertIs(v.value, "accepted", f"事件被门控拒绝: {e} -> {v}")


class TestNnpLineGate(NnpHarness):
    def test_line_visible_when_all_conditions_met(self):
        """正向：服务+Surface+有效路线+NNP active → 线可见。"""
        self.feed(
            ev("service", {"bound": True}, 1),
            ev("surface", {"alive": True}, 2),
            ev("route", {"has_route": True}, 3),
            ev("nnp_state", {"state": "active"}, 4),
        )
        snap = self.m.snapshot()
        self.assertTrue(snap["line_visible"])
        self.assertEqual(snap["reason"], "")

    def test_line_hidden_before_nnp_active(self):
        """数据齐全但 NNP 未 active（如普通导航）→ 不画 NNP 线。"""
        self.feed(
            ev("service", {"bound": True}, 1),
            ev("surface", {"alive": True}, 2),
            ev("route", {"has_route": True}, 3),
            ev("nnp_state", {"state": "standby"}, 4),
        )
        snap = self.m.snapshot()
        self.assertFalse(snap["line_visible"])
        self.assertEqual(snap["reason"], "nnp_inactive")

    def test_line_hides_on_nnp_exit_states(self):
        """退出：off/suspend → nnp_inactive；fault → nnp_fault；takeover → nnp_takeover。"""
        expect = {"off": "nnp_inactive", "suspend": "nnp_inactive",
                  "fault": "nnp_fault", "takeover": "nnp_takeover",
                  "calibrating": "nnp_calibrating"}
        for state, reason in expect.items():
            with self.subTest(state=state):
                self.setUp()
                self.feed(
                    ev("service", {"bound": True}, 1),
                    ev("surface", {"alive": True}, 2),
                    ev("route", {"has_route": True}, 3),
                    ev("nnp_state", {"state": "active"}, 4),
                    ev("nnp_state", {"state": state}, 5),
                )
                snap = self.m.snapshot()
                self.assertFalse(snap["line_visible"])
                self.assertEqual(snap["reason"], reason)

    def test_unknown_nnp_state_hides_line(self):
        """异常：未知 NNP 状态值 → 隐藏且标注 unknown_state（不伪造）。"""
        self.feed(
            ev("service", {"bound": True}, 1),
            ev("surface", {"alive": True}, 2),
            ev("route", {"has_route": True}, 3),
            ev("nnp_state", {"state": "active"}, 4),
            ev("nnp_state", {"state": "weird_value"}, 5),
        )
        snap = self.m.snapshot()
        self.assertFalse(snap["line_visible"])
        self.assertEqual(snap["reason"], "unknown_state")

    def test_no_route_hides_line(self):
        """退出：无路线/规划失败 → 隐藏 no_route。"""
        self.feed(
            ev("service", {"bound": True}, 1),
            ev("surface", {"alive": True}, 2),
            ev("route", {"has_route": False}, 3),
            ev("nnp_state", {"state": "active"}, 4),
        )
        snap = self.m.snapshot()
        self.assertFalse(snap["line_visible"])
        self.assertEqual(snap["reason"], "no_route")

    def test_route_expiry_hides_line_on_tick(self):
        """异常：路线数据过期 → tick 时隐藏 expired（不留残影）。"""
        self.feed(
            ev("service", {"bound": True}, 1),
            ev("surface", {"alive": True}, 2),
            ev("route", {"has_route": True}, 3, ts=10_000),
            ev("nnp_state", {"state": "active"}, 4, ts=10_000),
        )
        self.seam.tick(now_ms=10_000 + 6_000)  # 超过 ROUTE_MAX_AGE_MS
        snap = self.m.snapshot()
        self.assertFalse(snap["line_visible"])
        self.assertEqual(snap["reason"], "expired")

    def test_fresh_route_recovers_visibility(self):
        """过期后新路线到达 → 恢复可见（正向回归）。"""
        self.feed(
            ev("service", {"bound": True}, 1),
            ev("surface", {"alive": True}, 2),
            ev("route", {"has_route": True}, 3, ts=10_000),
            ev("nnp_state", {"state": "active"}, 4, ts=10_000),
        )
        self.seam.tick(now_ms=10_000 + 6_000)
        self.feed(ev("route", {"has_route": True}, 5, ts=16_000))
        self.seam.tick(now_ms=16_500)
        self.assertTrue(self.m.snapshot()["line_visible"])

    def test_service_or_surface_loss_hides_line(self):
        """异常：服务断链/Surface 丢失 → 隐藏并给出对应原因。"""
        self.feed(
            ev("service", {"bound": True}, 1),
            ev("surface", {"alive": True}, 2),
            ev("route", {"has_route": True}, 3),
            ev("nnp_state", {"state": "active"}, 4),
            ev("service", {"bound": False}, 5),
        )
        self.assertFalse(self.m.snapshot()["line_visible"])
        self.assertEqual(self.m.snapshot()["reason"], "service_down")
        self.setUp()
        self.feed(
            ev("service", {"bound": True}, 1),
            ev("surface", {"alive": True}, 2),
            ev("route", {"has_route": True}, 3),
            ev("nnp_state", {"state": "active"}, 4),
            ev("surface", {"alive": False}, 5),
        )
        self.assertEqual(self.m.snapshot()["reason"], "surface_lost")

    def test_initial_state_hidden_without_data(self):
        """初始：无任何数据 → 安全隐藏。"""
        snap = self.m.snapshot()
        self.assertFalse(snap["line_visible"])
        self.assertEqual(snap["reason"], "no_data")

    def test_rollback_resets_to_hidden(self):
        """回滚：恢复 EP32 原车行为（本模型中=适配线不显示）。"""
        self.feed(
            ev("service", {"bound": True}, 1),
            ev("surface", {"alive": True}, 2),
            ev("route", {"has_route": True}, 3),
            ev("nnp_state", {"state": "active"}, 4),
        )
        self.assertTrue(self.m.snapshot()["line_visible"])
        self.seam.rollback()
        snap = self.m.snapshot()
        self.assertFalse(snap["line_visible"])
        self.assertEqual(snap["reason"], "rolled_back")


if __name__ == "__main__":
    unittest.main()
