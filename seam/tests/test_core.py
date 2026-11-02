# -*- coding: utf-8 -*-
"""统一接缝核心（spec §统一接缝与数据契约）的行为测试。

被测接缝（预先约定，spec 明文）：
  - MigrationSeam.on_event(Event) -> Verdict   接收 OEM 事件
  - MigrationSeam.state() -> dict              输出可消费的稳定状态
  - MigrationSeam.rollback(domain=None)        关闭适配、恢复 EP32 原车行为
覆盖：事件去重、顺序/时间戳校验、能力门控、功能开关、可观测日志（不含敏感数据）。
"""
import unittest

from seam.core import Event, MigrationSeam, Verdict, EventLog


class FakeClock:
    def __init__(self, now=10_000):
        self.now = now

    def __call__(self):
        return self.now


def make_seam(clock=None, capabilities=None, switches=None, log=None):
    return MigrationSeam(
        vehicle="ep32",
        capabilities=capabilities,
        switches=switches,
        clock_ms=clock or FakeClock(),
        log=log or EventLog(cap=50),
    )


class TestEventEnvelope(unittest.TestCase):
    """事件去重、顺序与时间戳校验（防导航线残留/媒体回退/焦点漂移的接缝级保证）。"""

    def test_duplicate_event_accepted_only_once(self):
        seam = make_seam()
        seen = []
        seam.register_probe("media", seen.append)
        first = seam.on_event(Event("media", "session", {}, ts_ms=10_000, seq=1))
        again = seam.on_event(Event("media", "session", {}, ts_ms=10_001, seq=1))
        self.assertIs(first, Verdict.ACCEPTED)
        self.assertIs(again, Verdict.DUPLICATE)
        self.assertEqual(len(seen), 1)

    def test_sequence_regression_rejected(self):
        """旧序号事件不得覆盖新状态（例：迟到的旧导航数据导致线残留）。"""
        seam = make_seam()
        seen = []
        seam.register_probe("media", seen.append)
        seam.on_event(Event("media", "session", {}, ts_ms=10_000, seq=7))
        late = seam.on_event(Event("media", "session", {}, ts_ms=10_001, seq=6))
        self.assertIs(late, Verdict.OUT_OF_ORDER)
        self.assertEqual(len(seen), 1)

    def test_stale_event_rejected(self):
        clock = FakeClock(now=20_000)
        seam = make_seam(clock=clock)
        verdict = seam.on_event(Event("media", "session", {}, ts_ms=10_000, seq=1))  # 10s 旧
        self.assertIs(verdict, Verdict.STALE)

    def test_future_event_beyond_skew_rejected(self):
        clock = FakeClock(now=10_000)
        seam = make_seam(clock=clock)
        verdict = seam.on_event(Event("media", "session", {}, ts_ms=60_000, seq=1))  # 50s 未来
        self.assertIs(verdict, Verdict.FUTURE)

    def test_unknown_domain_rejected_safely(self):
        seam = make_seam()
        verdict = seam.on_event(Event("no_such_domain", "x", {}, ts_ms=10_000, seq=1))
        self.assertIs(verdict, Verdict.UNKNOWN_DOMAIN)


class TestCapabilityAndSwitchGates(unittest.TestCase):
    """统一能力查询与车型配置；未知能力安全拒绝；开关可关闭适配。"""

    def test_capability_denied_blocks_delivery(self):
        caps = {"ep32": {"nnp_line": False}}
        seam = make_seam(capabilities=caps)
        seen = []
        seam.register_probe("nav_nnp", seen.append)
        seam.on_event(Event("nav_nnp", "route", {}, ts_ms=10_000, seq=1))
        self.assertEqual(seen, [])  # 未送达域状态机

    def test_unknown_vehicle_or_capability_is_denied(self):
        """未知车型/未知能力 → 安全默认：拒绝（禁止按资源名推断能力）。"""
        seam = make_seam(capabilities={"ep40": {"nnp_line": True}})
        seen = []
        seam.register_probe("nav_nnp", seen.append)
        verdict = seam.on_event(Event("nav_nnp", "route", {}, ts_ms=10_000, seq=1))
        self.assertIs(verdict, Verdict.CAPABILITY_DENIED)
        self.assertEqual(seen, [])

    def test_switch_off_blocks_delivery(self):
        seam = make_seam(switches={"media": False})
        verdict = seam.on_event(Event("media", "session", {}, ts_ms=10_000, seq=1))
        self.assertIs(verdict, Verdict.SWITCH_OFF)


class TestStateAndObservability(unittest.TestCase):
    def test_state_aggregates_domain_snapshots(self):
        seam = make_seam()
        snap = seam.state()
        self.assertIn("vehicle", snap)
        self.assertIn("domains", snap)
        self.assertIn("nav_nnp", snap["domains"])

    def test_log_records_verdicts_without_sensitive_payload(self):
        """可观测日志：记录事件/判定/原因，但不落任何 payload 字段值。"""
        log = EventLog(cap=50)
        seam = make_seam(log=log)
        seam.on_event(Event("media", "session", {"track": "SECRET_TRACK_NAME"}, ts_ms=10_000, seq=1))
        lines = [str(e) for e in log.entries]
        self.assertTrue(lines, "应有日志条目")
        self.assertFalse(any("SECRET_TRACK_NAME" in ln for ln in lines), "日志不得记录敏感数据")

    def test_log_capacity_bounded(self):
        log = EventLog(cap=3)
        seam = make_seam(log=log)
        for i in range(10):
            seam.on_event(Event("media", "session", {}, ts_ms=10_000, seq=i + 1))
        self.assertEqual(len(log.entries), 3)


class TestRollback(unittest.TestCase):
    def test_rollback_restores_ep32_native_posture(self):
        """适配失败回滚：全域开关关闭、状态机复位、原因可观测。"""
        caps = {"ep32": {"media": True}}
        seam = make_seam(capabilities=caps, switches={"media": True})
        seam.on_event(Event("media", "session", {"source": "bt"}, ts_ms=10_000, seq=1))
        seam.rollback()
        self.assertFalse(seam.switches.enabled("media"))
        verdict = seam.on_event(Event("media", "session", {}, ts_ms=10_001, seq=2))
        self.assertIs(verdict, Verdict.SWITCH_OFF)
        snap = seam.state()
        self.assertEqual(snap["rollback"], {"active": True, "reason": "manual_rollback"})


if __name__ == "__main__":
    unittest.main()
