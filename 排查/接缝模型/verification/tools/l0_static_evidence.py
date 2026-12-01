# -*- coding: utf-8 -*-
"""L0 静态证据提取：按 11 个功能域抽取 EP32(target)/EP40(donor) 的候选证据。

只读：不修改 APK，只读取既有抽取文件并复核 APK SHA-256。
输出：
  verification/evidence/00-identity.json          双包身份与基线比对
  verification/evidence/<NN>-<slug>.json          每域候选证据（计数+样本）
  verification/evidence/full/<NN>-<slug>-*.txt    每域完整清单（可复查）

证据等级：L0（静态打包候选）。命中不等于运行时支持——该结论由
verification/report.md 的分级门禁统一表述。
"""
from __future__ import annotations

import hashlib
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
STATIC_REPORTS = ROOT / "排查" / "双版本静态对照"
EVID = Path(__file__).resolve().parents[1] / "evidence"
FULL = EVID / "full"

EP32_APK = ROOT / "HozonMultiWindow-app-enhance/input/original.apk"
EP40_APK = ROOT / "HozonMultiWindow-app-enhance/input/baselines/originals/application-3.08.16/com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk"

EP32_BASE_SHA = "28F517575A421F21753A8F26ACD103CBFFD86BE9DC2FA1B2B9D038AA8E3E3811"
EP40_BASE_SHA = "07D5CB9B6D9F6BDB6369B449F941A2F14261D54F138B9036A64624008EE95386"

# 11 个功能域：pattern 元素为正则；classes 大小写敏感（避免 android.* 噪声），
# paths/strings 不区分大小写。contract 为数据/能力契约符号（判据来自 research/01,02,03）。
DOMAINS = [
    dict(slug="01-desktop-shell", title="桌面壳/Launcher",
         paths=[r"launcher", r"dock_ep\d+", r"defaultcardlist", r"dock_card(?!_media|_button)"],
         classes=[r"Launcher", r"UnityPlayer", r"DockCard", r"CardShowManager"],
         strings=[r"defaultcardlist", r"dock_ep32", r"dock_ep40", r"UnityPlayerActivity"]),
    dict(slug="02-sr", title="SR/驾驶模式",
         paths=[r"icon_sr_", r"img_sr_", r"drivemode"],
         classes=[r"DriveMode", r"DrivingMode", r"/Sr[A-Z]", r"SR[A-Z][a-zA-Z]*View"],
         strings=[r"icon_sr_dantaban", r"drivemode", r"ep40_drivemode", r"NORMAL_MODE", r"SPORT_MODE"]),
    dict(slug="03-music-card", title="音乐卡片/媒体",
         paths=[r"dock_card_media", r"launcher_music", r"dock_card_button", r"lyric", r"media_selector"],
         classes=[r"CarMediaManager", r"MediaSession", r"DockCardItemMedia", r"MediaStyle", r"MediaController"],
         strings=[r"CarMediaManager", r"dock_card_media_selector_bg", r"onMediaSession", r"MediaSession"]),
    dict(slug="04-app-window", title="应用框/窗口",
         paths=[r"bg_activity_window", r"bg_dialog_window", r"ic_common_fullscreen", r"fullscreen_mask", r"exit_fullscreen"],
         classes=[r"ActivityView", r"WindowManager", r"WindowInsets", r"TaskView"],
         strings=[r"bg_activity_window", r"ActivityView", r"fullscreen", r"WindowInsets"]),
    dict(slug="05-split-screen", title="布局/分屏",
         paths=[r"split", r"traffic_lane_divide"],
         classes=[r"SplitConstraintLayout", r"SplitReceiver", r"SplitUtil", r"[Ss]plitScreen", r"SplitGuidanceTbtFloatingView", r"SplitSkinTrafficLaneView"],
         strings=[r"ACTION_SPLIT", r"com\.hozonauto\.splitMode", r"SplitConstraintLayout", r"splitscreen"]),
    dict(slug="06-nav-nnp", title="导航/NNP（P0）",
         paths=[r"nnp", r"adas", r"guidance", r"nav_lane", r"route_guide", r"public_route", r"public_nav", r"navi_alarm", r"traffic_lane(?!_divide)"],
         classes=[r"INavInfoService", r"INavInfoListener", r"NavInfoServiceManager", r"NavServiceManager",
                  r"AdasNnpView", r"TrafficLaneView", r"SplitGuidanceRoadLineFloatingCard", r"GuidanceRoadLineFloatingBinding",
                  r"RemoteSurfaceManager", r"NavContentProvider", r"NavigationRenderer", r"CarNavigationInstrumentCluster",
                  r"INavAlarmListener", r"GuidanceTbtFloatingView", r"SplitGuidanceRoadInfoView"],
         strings=[r"HZ_NNP_", r"HZ_DRIVING_ADCS_NNP_", r"HZ_NETA_PILOT_ON", r"HZ_LANE_NAVIGATION",
                  r"onTbtInfo", r"onLaneInfo", r"onHighWayInfo", r"onNePointInfo", r"onSignalInfo", r"onSpeedLimit",
                  r"navi_alarm_info", r"icon_pop_warning_no_lane_line", r"IDT_LaneData", r"INavInfoService"]),
    dict(slug="07-input", title="输入/方向盘/触控",
         paths=[r"input", r"keyboard", r"gesture", r"seekbar", r"password", r"verification_code", r"captcha"],
         classes=[r"CarInputManager", r"GesturesView", r"HorizontalSeekBar", r"InputCaptureResponseEnum"],
         strings=[r"CarInputManager", r"InputCaptureResponseEnum", r"GesturesView", r"onKey", r"input_capture"]),
    dict(slug="08-animation", title="动画/转场",
         paths=[r"^res/anim/", r"animator", r"dock_card_activity", r"^res/drawable[^/]*/(activity|dialog|toast|hud)_"],
         classes=[r"WindowInsetsAnimationCompat", r"AnimatorSet"],
         strings=[r"dock_card_activity", r"toast_", r"animator", r"anim_"]),
    dict(slug="09-persistence", title="持久化/恢复",
         paths=[r"mmkv", r"persistent", r"sharedprefs"],
         classes=[r"MMKV", r"Persistent[A-Z]", r"SharedPreferences"],
         strings=[r"MMKV", r"mmkv", r"SensorsData", r"persistent"]),
    dict(slug="10-error-fallback", title="异常/降级",
         paths=[r"error", r"pop_warning", r"fallback"],
         classes=[r"ErrorDialog", r"LeftCardFullScreenErrorBinding", r"NoRouteFoundException", r"UnsatisfiedLinkError", r"DeadObject"],
         strings=[r"DeadObjectException", r"NoRouteFound", r"fallback", r"error_dialog", r"LeftCardFullScreenError"]),
    dict(slug="11-performance-a11y", title="性能/可访问性",
         paths=[r"accessib", r"talkback"],
         classes=[r"FrameMetrics", r"Accessibility", r"Choreographer", r"PerformClick"],
         strings=[r"WindowOnFrameMetricsAvailableListener", r"accessibility", r"ContentDescription", r"choreographer"]),
]

SAMPLE_CAP = 30
STRING_SAMPLE_CAP = 10


def read_lines(path: Path, errors="replace") -> list[str]:
    with open(path, "r", encoding="utf-8", errors=errors) as f:
        return [ln.rstrip("\r\n") for ln in f if ln.strip()]


def load_paths(apk_key: str) -> list[str]:
    p = STATIC_REPORTS / (".ep32.paths.txt" if apk_key == "ep32" else ".ep40.paths.txt")
    lines = read_lines(p, errors="strict")
    # 首行为 APK 文件名，非 ZIP 条目
    return [ln for ln in lines if "/" in ln or "\\" in ln]


def load_classes(apk_key: str) -> list[str]:
    p = STATIC_REPORTS / (".tmp_ep32.classes.txt" if apk_key == "ep32" else ".tmp_ep40.classes.txt")
    return read_lines(p)


def load_strings(apk_key: str) -> list[str]:
    p = STATIC_REPORTS / (".tmp_ep32.strings.txt" if apk_key == "ep32" else ".tmp_ep40.strings.txt")
    return read_lines(p)


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 22), b""):
            h.update(chunk)
    return h.hexdigest().upper()


def partition(items: list[str], pat: str, ci: bool) -> list[str]:
    rx = re.compile(pat, re.IGNORECASE if ci else 0)
    return [it for it in items if rx.search(it)]


def split_common(ep32: list[str], ep40: list[str]) -> dict:
    s32, s40 = set(ep32), set(ep40)
    return {
        "common": sorted(s32 & s40),
        "ep32_only": sorted(s32 - s40),
        "ep40_only": sorted(s40 - s32),
    }


def summarize(parts: dict) -> dict:
    out = {}
    for key, items in parts.items():
        out[key] = {"count": len(items), "samples": items[:SAMPLE_CAP]}
    return out


def write_full(domain_slug: str, kind: str, parts: dict) -> None:
    FULL.mkdir(parents=True, exist_ok=True)
    for key, items in parts.items():
        fp = FULL / f"{domain_slug}-{kind}-{key}.txt"
        fp.write_text("\n".join(items), encoding="utf-8")


def verify_identity() -> dict:
    s32, s40 = sha256(EP32_APK), sha256(EP40_APK)
    identity = {
        "ep32_target": {
            "file": EP32_APK.name, "sha256": s32, "sha256_matches_research_baseline": s32 == EP32_BASE_SHA,
        },
        "ep40_donor": {
            "file": EP40_APK.name, "sha256": s40, "sha256_matches_research_baseline": s40 == EP40_BASE_SHA,
        },
    }
    (EVID / "00-identity.json").write_text(
        json.dumps(identity, ensure_ascii=False, indent=2), encoding="utf-8")
    return identity


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    EVID.mkdir(parents=True, exist_ok=True)

    identity = verify_identity()
    ok32 = identity["ep32_target"]["sha256_matches_research_baseline"]
    ok40 = identity["ep40_donor"]["sha256_matches_research_baseline"]
    print(f"[identity] EP32 SHA-256 匹配研究基线: {ok32}; EP40: {ok40}")
    if not (ok32 and ok40):
        print("[identity] FATAL: APK 与研究基线不一致，证据链失效")
        return 2

    data = {k: {"paths": load_paths(k), "classes": load_classes(k), "strings": load_strings(k)}
            for k in ("ep32", "ep40")}
    print(f"[load] ep32 paths={len(data['ep32']['paths'])} classes={len(data['ep32']['classes'])} strings={len(data['ep32']['strings'])}")
    print(f"[load] ep40 paths={len(data['ep40']['paths'])} classes={len(data['ep40']['classes'])} strings={len(data['ep40']['strings'])}")

    print(f"{'域':<22}{'类:共/32有/40有':>20}{'路径:共/32有/40有':>20}{'契约符号':>10}")
    for d in DOMAINS:
        p32 = set()
        p40 = set()
        for pat in d["paths"]:
            p32 |= set(partition(data["ep32"]["paths"], pat, True))
            p40 |= set(partition(data["ep40"]["paths"], pat, True))
        c32, c40 = set(), set()
        for pat in d["classes"]:
            c32 |= set(partition(data["ep32"]["classes"], pat, False))
            c40 |= set(partition(data["ep40"]["classes"], pat, False))
        p_parts = split_common(sorted(p32), sorted(p40))
        c_parts = split_common(sorted(c32), sorted(c40))
        write_full(d["slug"], "paths", p_parts)
        write_full(d["slug"], "classes", c_parts)

        str_hits = {}
        for pat in d["strings"]:
            n32 = len(partition(data["ep32"]["strings"], pat, True))
            n40 = len(partition(data["ep40"]["strings"], pat, True))
            samples = sorted(set(partition(data["ep32"]["strings"], pat, True) +
                                 partition(data["ep40"]["strings"], pat, True)))[:STRING_SAMPLE_CAP]
            str_hits[pat] = {"ep32": n32, "ep40": n40, "samples": samples}

        doc = {
            "domain": d["slug"], "title": d["title"], "evidence_level": "L0-static",
            "paths": summarize(p_parts), "classes": summarize(c_parts), "string_hits": str_hits,
        }
        (EVID / f"{d['slug']}.json").write_text(json.dumps(doc, ensure_ascii=False, indent=2), encoding="utf-8")
        print(f"{d['slug']:<22}{len(c_parts['common']):>6}/{len(c_parts['ep32_only']):>6}/{len(c_parts['ep40_only']):>6}"
              f"{len(p_parts['common']):>9}/{len(p_parts['ep32_only']):>6}/{len(p_parts['ep40_only']):>6}"
              f"{len(str_hits):>10}")
    print(f"[done] 证据目录: {EVID}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
