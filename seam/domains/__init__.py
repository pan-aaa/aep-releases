# -*- coding: utf-8 -*-
"""功能域状态机注册表：11 个功能域全部登记（由 MigrationSeam 自动装配）。"""
from seam.domains.animation import AnimationMachine
from seam.domains.app_window import AppWindowMachine
from seam.domains.desktop_shell import DesktopShellMachine
from seam.domains.error_fallback import ErrorFallbackMachine
from seam.domains.input import InputMachine
from seam.domains.media import MediaCardMachine
from seam.domains.nav_nnp import NnpLineMachine
from seam.domains.performance import PerformanceMachine
from seam.domains.persistence import PersistenceMachine
from seam.domains.split_screen import SplitScreenMachine
from seam.domains.sr_mode import SrModeMachine

REGISTRY = {
    "desktop_shell": DesktopShellMachine,
    "sr_mode": SrModeMachine,
    "media": MediaCardMachine,
    "app_window": AppWindowMachine,
    "split_screen": SplitScreenMachine,
    "nav_nnp": NnpLineMachine,
    "input": InputMachine,
    "animation": AnimationMachine,
    "persistence": PersistenceMachine,
    "error_fallback": ErrorFallbackMachine,
    "performance": PerformanceMachine,
}
