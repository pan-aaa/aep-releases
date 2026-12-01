# -*- coding: utf-8 -*-
"""总验证运行器：L0 静态核验 + L1 桩/模拟套件 + 逐功能域完整性审计 → report.md。

门禁语义（spec 测试决策）：
- L0/L1 通过是本仓库可交付的上限；L2（授权设备/ADB）、L3（EP32 实车）在当前
  授权边界内无法执行，全部条目按 spec 标记"待验收"，不得写成"功能已支持"。
- 退出码 0 = L0+L1+完整性审计全部通过；非 0 = 存在失败项。
"""
from __future__ import annotations

import io
import json
import re
import sys
import unittest
from contextlib import redirect_stderr, redirect_stdout
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
MODEL_ROOT = ROOT / "排查" / "接缝模型"
EVID = MODEL_ROOT / "verification" / "evidence"
DOMAINS_DIR = ROOT / "specs" / "ep32-multiwindow-migration" / "domains"
REPORT = MODEL_ROOT / "verification" / "report.md"

# 元组：(编号, 决策记录, 测试文件, 标题, L0 证据 slug（l0_static_evidence.py 的命名）)
DOMAIN_SPECS = {
    "desktop_shell": ("01", "01-desktop-shell.md", "test_desktop_shell.py", "桌面壳/Launcher", "01-desktop-shell"),
    "sr_mode": ("02", "02-sr.md", "test_sr_mode.py", "SR/驾驶模式", "02-sr"),
    "media": ("03", "03-music-card.md", "test_media.py", "音乐卡片/媒体", "03-music-card"),
    "app_window": ("04", "04-app-window.md", "test_app_window.py", "应用框/窗口", "04-app-window"),
    "split_screen": ("05", "05-split-screen.md", "test_split_screen.py", "布局/分屏", "05-split-screen"),
    "nav_nnp": ("06", "06-nav-nnp.md", "test_nav_nnp.py", "导航/NNP（P0）", "06-nav-nnp"),
    "input": ("07", "07-input.md", "test_input.py", "输入/方向盘/触控", "07-input"),
    "animation": ("08", "08-animation.md", "test_animation.py", "动画/转场", "08-animation"),
    "persistence": ("09", "09-persistence.md", "test_persistence.py", "持久化/恢复", "09-persistence"),
    "error_fallback": ("10", "10-error-fallback.md", "test_error_fallback.py", "异常/降级", "10-error-fallback"),
    "performance": ("11", "11-performance-a11y.md", "test_performance.py", "性能/可访问性", "11-performance-a11y"),
}

REQUIRED_SECTIONS = ["差异证据", "移植决策", "触发条件", "数据契约", "状态机",
                     "渲染", "依赖", "异常与降级", "回滚", "验收用例", "L2/L3", "未验证项"]


def check_l0() -> tuple[bool, list[str]]:
    issues = []
    identity_fp = EVID / "00-identity.json"
    if not identity_fp.exists():
        return False, ["缺少 00-identity.json（先运行 l0_static_evidence.py）"]
    identity = json.loads(identity_fp.read_text(encoding="utf-8"))
    for side, key in (("EP32", "ep32_target"), ("EP40", "ep40_donor")):
        if not identity.get(key, {}).get("sha256_matches_research_baseline"):
            issues.append(f"{side} APK SHA-256 与研究基线不一致")
    # 逐域证据 JSON 完整性
    for domain, (nn, record, tests, _title, l0_slug) in DOMAIN_SPECS.items():
        fp = EVID / f"{l0_slug}.json"
        if not fp.exists():
            issues.append(f"缺少 L0 证据 {fp.name}")
            continue
        d = json.loads(fp.read_text(encoding="utf-8"))
        if d.get("domain") != l0_slug:
            issues.append(f"{fp.name} 域标识不符")
        if d.get("evidence_level") != "L0-static":
            issues.append(f"{fp.name} 证据等级异常")
        for kind in ("classes", "paths"):
            if kind not in d or "common" not in d.get(kind, {}):
                issues.append(f"{fp.name} 缺少 {kind} 证据")
    return (not issues), issues


def check_l1() -> tuple[bool, dict]:
    loader = unittest.TestLoader()
    suite = loader.discover(str(MODEL_ROOT / "seam" / "tests"), top_level_dir=str(MODEL_ROOT))
    buf_out, buf_err = io.StringIO(), io.StringIO()
    runner = unittest.TextTestRunner(stream=buf_out, verbosity=0)
    with redirect_stdout(buf_out), redirect_stderr(buf_err):
        result = runner.run(suite)
    ok = result.wasSuccessful()
    return ok, {
        "run": result.testsRun,
        "failures": len(result.failures),
        "errors": len(result.errors),
        "output": buf_out.getvalue().strip().splitlines()[-1] if buf_out.getvalue().strip() else "",
    }


def count_tests(test_file: str) -> int:
    """统计某域测试文件中的 test_* 方法数（静态计数，避免执行两次）。"""
    fp = MODEL_ROOT / "seam" / "tests" / test_file
    if not fp.exists():
        return 0
    return len(re.findall(r"def (test_\w+)", fp.read_text(encoding="utf-8")))


def check_machine_registered(domain: str) -> bool:
    sys.path.insert(0, str(MODEL_ROOT))
    from seam import domains as registry
    from seam.core import MigrationSeam
    if domain not in registry.REGISTRY:
        return False
    seam = MigrationSeam(vehicle="ep32")
    return domain in seam._machines


def check_record(nn: str, record: str, domain: str) -> tuple[bool, list[str]]:
    issues = []
    fp = DOMAINS_DIR / record
    if not fp.exists():
        return False, [f"缺少决策记录 {record}"]
    text = fp.read_text(encoding="utf-8")
    for section in REQUIRED_SECTIONS:
        if section not in text:
            issues.append(f"{record} 缺少章节: {section}")
    # 验收用例必须覆盖三类：正向/退出/异常（spec 测试决策）
    for kw in ("正向", "退出", "异常"):
        if kw not in text:
            issues.append(f"{record} 验收用例缺少「{kw}」类用例")
    # 决策代码必须在 A/B/C/D 中显式出现
    if not re.search(r"决策：\*\*[ABCD]", text):
        issues.append(f"{record} 未写明 A/B/C/D 移植决策")
    # 证据引用必须指向 L0 证据文件
    if f"{nn}-" not in text or "verification/evidence" not in text:
        issues.append(f"{record} 未引用 L0 证据文件")
    return (not issues), issues


def domain_status(domain: str) -> dict:
    nn, record, tests, title, l0_slug = DOMAIN_SPECS[domain]
    st = {"nn": nn, "domain": domain, "title": title}
    st["l0"] = (EVID / f"{l0_slug}.json").exists()
    st["machine"] = check_machine_registered(domain)
    st["tests"] = count_tests(tests)
    ok, issues = check_record(nn, record, domain)
    st["record"] = ok
    st["record_issues"] = issues
    st["complete"] = st["l0"] and st["machine"] and st["tests"] >= 3 and st["record"]
    return st


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    print("[1/4] L0 静态核验 ...")
    l0_ok, l0_issues = check_l0()

    print("[2/4] L1 接缝状态机套件 ...")
    l1_ok, l1 = check_l1()

    print("[3/4] 逐功能域完整性审计 ...")
    statuses = [domain_status(d) for d in DOMAIN_SPECS]
    all_complete = all(s["complete"] for s in statuses)

    print("[4/4] 生成报告 ...")
    lines = []
    lines.append("# EP32 多窗口桌面拆分迁移 · 验证报告")
    lines.append("")
    lines.append("生成：`verification/run_verification.py` ｜ 依据：[spec.md](../../../specs/ep32-multiwindow-migration/spec.md)")
    lines.append("")
    lines.append("## 1. 结论总览")
    lines.append("")
    lines.append("| 关卡 | 结果 | 说明 |")
    lines.append("|---|---|---|")
    lines.append(f"| L0 静态核验 | {'✅ 通过' if l0_ok else '❌ 失败'} | "
                 + ("双 APK SHA-256 与研究基线一致；11 域证据 JSON 完整" if l0_ok
                    else "；".join(l0_issues) or "存在 L0 问题") + " |")
    lines.append(f"| L1 桩/模拟套件 | {'✅ 通过' if l1_ok else '❌ 失败'} | {l1['run']} 用例，失败 {l1['failures']}，错误 {l1['errors']} |")
    lines.append(f"| 域完整性审计 | {'✅ 11/11' if all_complete else '❌ 有缺失'} | 每域：证据 JSON + 状态机 + ≥3 测试 + 决策记录 |")
    lines.append("| L2 授权设备 | ⏳ 待验收 | 当前授权边界内无 ADB 设备/台架（`adb devices` 为空） |")
    lines.append("| L3 EP32 实车 | ⏳ 待验收 | 需安全负责人批准的车辆/路线/测试窗口 |")
    lines.append("")
    lines.append(f"**总体状态：{'L0+L1 全部通过' if (l0_ok and l1_ok) else 'L0/L1 存在失败项'}；"
                 "所有运行时行为按 spec 标记「待验收」，不宣称功能已支持。**")
    lines.append("")

    if l0_issues:
        lines.append("### L0 问题清单")
        lines.extend(f"- {i}" for i in l0_issues)
        lines.append("")

    lines.append("## 2. 逐功能域验证矩阵")
    lines.append("")
    lines.append("| # | 功能域 | L0 证据 | L1 状态机 | L1 测试 | 决策记录 | 域状态 |")
    lines.append("|---|---|---|---|---|---|---|")
    for s in statuses:
        lines.append(
            f"| {s['nn']} | {s['title']} "
            f"| {'✅' if s['l0'] else '❌'} "
            f"| {'✅' if s['machine'] else '❌'} "
            f"| {s['tests']} 例 {'✅' if s['tests'] >= 3 else '❌'} "
            f"| {'✅' if s['record'] else '❌ ' + ';'.join(s['record_issues'])} "
            f"| {'完成（待 L2/L3 验收）' if s['complete'] else '未完成'} |")
    lines.append("")

    lines.append("## 3. P0 导航/NNP 域专项结论")
    lines.append("")
    nav = json.loads((EVID / "06-nav-nnp.json").read_text(encoding="utf-8"))
    nav_cls = nav["classes"]["common"]["count"]
    nav_cls32 = nav["classes"]["ep32_only"]["count"]
    nav_cls40 = nav["classes"]["ep40_only"]["count"]
    hits = nav["string_hits"]
    lines.append(f"- L0 证据（自 `排查/接缝模型/verification/evidence/06-nav-nnp.json` 实时读取）："
                 f"导航链 {nav_cls} 类零分叉（EP32-only {nav_cls32}/EP40-only {nav_cls40}）、"
                 f"`HZ_NNP_` {hits['HZ_NNP_']['ep32']}/{hits['HZ_NNP_']['ep40']}、"
                 f"`INavInfoService` {hits['INavInfoService']['ep32']}/{hits['INavInfoService']['ep40']}、"
                 f"`icon_pop_warning_no_lane_line` EP32 {hits['icon_pop_warning_no_lane_line']['ep32']}/"
                 f"EP40 {hits['icon_pop_warning_no_lane_line']['ep40']}"
                 " → EP32 已打包完整链路，缺线断点必须由 L2 运行时定位"
                 "（见 [domains/06-nav-nnp.md](../specs/ep32-multiwindow-migration/domains/06-nav-nnp.md)）。")
    lines.append("- L1 门控：`排查/接缝模型/seam/domains/nav_nnp.py` 10 用例覆盖正向/六类退出/过期/断链/回滚，"
                 "隐藏原因全集可审计。")
    lines.append("- **未获 L2/L3 证据前，不提交「导航线已移植」结论（spec 其他备注）。**")
    lines.append("")

    lines.append("## 4. L2/L3 待验收清单（go/no-go 前置）")
    lines.append("")
    lines.append("| 项 | 门槛（spec） | 状态 |")
    lines.append("|---|---|---|")
    for item in [
        ("L2 台架", "dumpsys 组件/权限、NNP 状态回放、SurfaceFlinger 层级、告警 10072 回退", "待验收"),
        ("P0 状态转移", "NNP 开/关及异常连续 20 次无错状态转移", "待验收"),
        ("导航线残留", "无效/退出状态零残留；时延不劣于 donor 基线", "待验收"),
        ("关键内容遮挡", "分屏/TBT/导航线零遮挡、无黑屏/崩溃/ANR", "待验收"),
        ("60 分钟稳定性", "组合操作无未解释错误", "待验收"),
        ("性能基线", "CPU/内存/首帧/掉帧不劣于 EP32 原版，阈值 L2 后冻结", "待验收"),
        ("证据完备", "每项通过附步骤/时间戳/截图/日志/APK 版本/证据等级", "待验收"),
        ("签名与回滚", "签名检查通过；回滚开关实测恢复 EP32 原车行为", "待验收"),
    ]:
        lines.append(f"| {item[0]} | {item[1]} | {item[2]} |")
    lines.append("")
    lines.append("## 5. 证据文件索引")
    lines.append("")
    lines.append("- 身份：`排查/接缝模型/verification/evidence/00-identity.json`")
    lines.append("- 逐域 L0：`排查/接缝模型/verification/evidence/<NN>-<域>.json`；全量候选清单 `排查/接缝模型/verification/evidence/full/`")
    lines.append("- L1 模型：`排查/接缝模型/seam/`（套件 `seam/tests/`，`python -B -m unittest discover -s 排查/接缝模型/seam/tests -t 排查/接缝模型`）")
    lines.append("- 决策记录：`specs/ep32-multiwindow-migration/domains/01-11`")
    lines.append("")
    lines.append(f"（L1 套件原始输出：`{l1['output']}`）")

    REPORT.write_text("\n".join(lines), encoding="utf-8")
    print(f"报告: {REPORT}")

    ok = l0_ok and l1_ok and all_complete
    print(f"结果: {'通过（L2/L3 待验收）' if ok else '存在失败项'}")
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
