#!/usr/bin/env python3
"""只读提取当前 decoded 的日志宿主完整方法；不实现 apply。

运行：python -B scripts/snapshot_log_methods.py
校验：python -B scripts/snapshot_log_methods.py --check
默认只创建 metadata/logging-method-snapshot.json，已存在则拒绝覆盖；--refresh 明确刷新证据快照。
不读取 input、reference、历史 APK 或 RoadTestLog Java。
"""

import argparse
import hashlib
import json
from pathlib import Path
import re
import sys


PROJECT = Path(__file__).resolve().parent.parent
ROOT = PROJECT / "target/decoded"
OUTPUT = PROJECT / "metadata/logging-method-snapshot.json"
STRUCT = "Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;"
ENV = "Lcom/hozonauto/sr/unity/data/EnvironmentData;"
UNITY = "Lcom/hozonauto/sr/util/SrUnityHelper;"
LOGGERS = (
    "Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->",
    "Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->",
)
# 明确要求的方法必须存在；再补入这六个宿主内所有直接日志接线方法。
SCOPE = {
    "smali_classes3/com/hozonauto/sr/unity/data/EnvironmentData.smali": (
        "debugSRD()V",
        "getStringByLogType(ZF)Ljava/lang/String;",
        "sLogArrayLimit(Ljava/lang/Object;Ljava/lang/StringBuilder;)I",
        "sLogCell(Ljava/lang/Object;IZ)Ljava/lang/String;",
        "sLogZero(Ljava/lang/Object;I)Z",
        "sEmitLogRows(Ljava/lang/String;)V",
        "sPrintLogRows(ZZLjava/lang/String;[Ljava/lang/Object;)V",
        "sCleanupSR()V",
        "sResolveLogPath()Ljava/lang/String;",
        "printDynamicObjs(ZZ)V",
        "printLanes(ZZ)V",
        "printLog(ZZ)V",
        "printSRLineObjs(ZZ)V",
        "printStaticObjs(ZZ)V",
        "logSRFull()V",
        "sAppendSR(Ljava/lang/String;)V",
        "sSrFrameTick()V",
        "ssLogGeom()V",
        "makeDecisionPts()V",
        "ssLogDecisionPts(Ljava/lang/String;)V",
        f"setEnvironmentData({STRUCT})V",
    ),
    "smali_classes2/com/hozonauto/adas/DrivingStatusHelper.smali": (
        "updatePilotState(I)V", "updateNnpState(I)V",
    ),
    "smali_classes2/com/hozonauto/adas/view/AdasNnpView.smali": (
        "setCurrentStatus(II)V",
    ),
    "smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestReceiver.smali": (
        "onReceive(Landroid/content/Context;Landroid/content/Intent;)V",
    ),
    "smali_classes3/com/hozonauto/sr/util/SrUnityHelper.smali": (
        "sendNnpStateOverride(Ljava/lang/String;)V",
        "sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V",
        "sObserveSR(Ljava/lang/String;Ljava/lang/String;)V",
        "sObserveSRGate(ZI)V",
        f"sObserveSRCallback({STRUCT})V",
        "canSendData2Unity()Z",
        "handleUnityReceiveMessage(Ljava/lang/String;)V",
        "init()V",
        "onDestroy()V",
        f"sendSRData({STRUCT})V",
        "setCurrSrStatus(Z)V",
        "setUnityPaused(Z)V",
    ),
    "smali_classes3/com/hozonauto/sr/util/SrUnityHelper$2.smali": (
        f"getData({STRUCT})V", f"lambda$getData$0({STRUCT})V",
    ),
}


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def parse_methods(data):
    """保留 UTF-8 原始换行、注释和方法声明至 .end method 的全部文本。"""
    text = data.decode("utf-8")
    owners = re.findall(r"^\ufeff?\.class\s+[^\r\n]*?(L[^\s;]+;)\s*$", text, re.M)
    if len(owners) != 1:
        raise ValueError("类声明缺失或歧义")
    methods = {}
    active = None
    body = []
    start = 0
    for number, line in enumerate(text.splitlines(keepends=True), 1):
        stripped = line.strip()
        if re.match(r"^\.method\s+", stripped):
            if active is not None:
                raise ValueError("方法嵌套或缺少 .end method")
            declaration = stripped.split("#", 1)[0].strip()
            active = declaration.split()[-1]
            if not re.fullmatch(r"[^\s()]+\([^\s()]*\)[^\s()]+", active) or active in methods:
                raise ValueError("方法签名无效或重复")
            start, body = number, [line]
        elif re.fullmatch(r"\.end\s+method(?:\s*#.*)?", stripped):
            if active is None:
                raise ValueError("游离 .end method")
            body.append(line)
            content = "".join(body)
            methods[active] = {
                "signature": active,
                "declaration": declaration,
                "start_line": start,
                "end_line": number,
                "text": content,
                "sha256": sha256(content.encode("utf-8")),
            }
            active = None
        elif active is not None:
            body.append(line)
    if active is not None:
        raise ValueError("方法未完整结束")
    return owners[0], methods


def selection_reasons(owner, signature, text, required):
    reasons = []
    if signature in required:
        reasons.append("显式指定的日志 helper、宿主插入方法或回调转发桥")
    if any(reference in text for reference in LOGGERS):
        reasons.append("直接调用 RoadTestLog 或 SrLogStore")
    name = signature.split("(", 1)[0]
    if owner == ENV and (name.startswith("print") or name.startswith("sLog")):
        reasons.append("EnvironmentData 的 print* 或 sLog* 日志方法")
    if owner == UNITY and name.startswith("sObserveSR"):
        reasons.append("SrUnityHelper 的 sObserveSR* 观测 helper")
    if re.search(re.escape(UNITY) + r"->sObserveSR[^\s(]*\(", text):
        reasons.append("调用 sObserveSR* 的宿主接线")
    if re.search(re.escape(ENV) + r"->(?:ssLogGeom|sSrFrameTick|logSRFull|sAppendSR|print\w*)\(", text):
        reasons.append("调用 EnvironmentData 日志入口的宿主接线")
    return reasons


def capture():
    files = []
    watched = []
    for relative, required in SCOPE.items():
        path = ROOT / relative
        data = path.read_bytes()
        owner, methods = parse_methods(data)
        expected_owner = "L" + relative.split("/", 1)[1][:-6] + ";"
        if owner != expected_owner:
            raise ValueError(f"类路径与声明不符：{relative}")
        missing = sorted(set(required) - methods.keys())
        if missing:
            raise ValueError(f"必需方法缺失：{relative}：{missing}")
        selected = []
        omitted = []
        for signature, method in methods.items():
            reasons = selection_reasons(owner, signature, method["text"], required)
            if reasons:
                selected.append({**method, "selection_reasons": reasons})
            else:
                omitted.append(signature)
        files.append({
            "path": relative,
            "class": owner,
            "sha256": sha256(data),
            "size_bytes": len(data),
            "methods": selected,
            "omitted_method_signatures": omitted,
        })
        watched.append((path, data))
    # 六个宿主在保存期间必须保持一致；不读取协调者正在编辑的日志实现。
    for path, data in watched:
        if path.read_bytes() != data:
            raise ValueError(f"宿主在提取期间发生变化，拒绝保存：{path}")
    saved_owners = {item["class"] for item in files}
    references = sorted({
        reference
        for item in files
        for method in item["methods"]
        for reference in re.findall(r"L[\w/$-]+;", method["text"])
        if reference not in saved_owners
    })
    return {
        "schema": "logging-method-snapshot-v1",
        "kind": "current-decoded-method-snapshot",
        "source_root": "target/decoded",
        "generator": "scripts/snapshot_log_methods.py",
        "generator_sha256": sha256(Path(__file__).read_bytes()),
        "apply_ready": False,
        "trusted_preimage_available": False,
        "original_factory_baseline": False,
        "notice": "仅保存当前已修改 decoded 的日志宿主完整方法及整文件 SHA256；不是原厂基线，不是可盲 apply 的补丁，未实现 apply，也未证明可自动重建完整宿主或 APK。",
        "hash_definition": "文件 SHA256 覆盖当前文件原始全部字节（含换行/BOM）；方法 SHA256 覆盖 text 的 UTF-8 字节，保留原始换行。摘要仅供完整性核对，不是可信来源认证。",
        "selection_policy": "六个明确宿主的必需完整签名，加这些宿主内直接日志调用、EnvironmentData print*/sLog*、makeDecisionPts/ssLogDecisionPts、sObserveNnpOverride、sObserveSR* helper 及接线；不以方法名相似替代缺失的必需签名。无可信修改前版本，不能证明哪些方法是新增。",
        "file_count": len(files),
        "method_count": sum(len(item["methods"]) for item in files),
        "scope_gaps": [
            "未保存宿主的字段、类注解、非方法骨架和未选方法正文；整文件 SHA 不能代替整文件内容，不能仅凭此快照完整重建宿主。",
            "未读取或保存 RoadTestLog Java/smali、SrLogStore 及其内部类实现；协调者后续实现变化不在这些宿主 SHA 的覆盖范围。",
            "EnvironmentData$2 等异步任务、其他内部类/转发类及模型、资源、JNI、构建链和外部依赖未保存；不声明依赖闭包已完整。",
            "未读取 input、reference 或历史 APK；没有可信 preimage，不能证明日志增量边界，也不能生成或自动应用原厂补丁。",
            "未进行 smali 汇编、APK 构建或设备运行验证；本快照仅用于追溯和人工审查后的方法迁移。",
        ],
        "referenced_classes_not_snapshotted": references,
        "files": files,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--check", action="store_true", help="只读核对 JSON 与当前宿主完整方法、整文件 SHA 及脚本 SHA")
    mode.add_argument("--refresh", action="store_true", help="明确刷新当前方法证据快照；不修改 decoded，不生成 apply 补丁")
    args = parser.parse_args()
    try:
        payload = capture()
        if args.check:
            saved = json.loads(OUTPUT.read_bytes().decode("utf-8"))
            if saved != payload:
                raise ValueError("快照与当前宿主或生成脚本不一致；未覆盖旧快照")
            print(f"校验通过：{payload['file_count']} 个宿主，{payload['method_count']} 个完整方法；所有整文件 SHA256 一致")
        else:
            if not OUTPUT.parent.is_dir():
                raise ValueError("metadata 父目录必须已存在")
            content = json.dumps(payload, ensure_ascii=False, indent=2) + "\n"
            with OUTPUT.open("w" if args.refresh else "x", encoding="utf-8", newline="\n") as stream:
                stream.write(content)
            print(f"已保存 {OUTPUT}：{payload['file_count']} 个宿主，{payload['method_count']} 个完整方法；apply_ready=false")
        return 0
    except (OSError, UnicodeError, ValueError) as error:
        print(f"拒绝执行：{error}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
