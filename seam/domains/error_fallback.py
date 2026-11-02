# -*- coding: utf-8 -*-
"""异常/降级状态机。

行为契约（spec §6）：复用错误弹窗/服务死亡/路由缺失降级路径；任何服务
死亡都保持桌面可用（不卡死黑屏）；错误可观测、可恢复。
"""
from __future__ import annotations

from seam.core import DomainMachine, Event

KNOWN_SERVICES = {"unity", "map", "car_service", "window"}


class ErrorFallbackMachine(DomainMachine):
    domain = "error_fallback"

    def __init__(self, ctx):
        super().__init__(ctx)
        self.reset()

    def reset(self, reason: str | None = None) -> None:
        self._errors: dict[str, str] = {}
        self._reason = reason or ""

    def on_event(self, event: Event) -> None:
        p = event.payload
        service = p.get("service")
        if event.type == "service_died":
            if service in KNOWN_SERVICES:
                self._errors[service] = f"service_died:{service}"
                self._reason = f"service_died:{service}"
            else:
                self._reason = "unknown_service"
        elif event.type == "recover":
            if service in self._errors:
                del self._errors[service]
                self._reason = ""
            elif service not in KNOWN_SERVICES:
                self._reason = "unknown_service"

    def snapshot(self) -> dict:
        return {
            "available": True,
            "desktop_usable": True,  # 任何错误下桌面都保持可用
            "active_errors": dict(self._errors),
            "error_surface_visible": bool(self._errors),
            "reason": self._reason,
        }
