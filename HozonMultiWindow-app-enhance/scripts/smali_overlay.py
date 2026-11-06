#!/usr/bin/env python3
"""方法级保存工具；不定位历史基线，不调用构建、设备或 Git 命令。

Python 3.11+，仅标准库。所有路径相对于显式指定的 decoded 根目录。

用法：
  python scripts/smali_overlay.py capture --root target/decoded --plan scripts/log-plan.json --out scripts/log-overlay.json
  python scripts/smali_overlay.py capture --root target/decoded --base-root <可信修改前目录> --plan scripts/log-plan.json --out scripts/log-overlay.json
  python scripts/smali_overlay.py verify --root target/decoded --bundle scripts/log-overlay.json
  python scripts/smali_overlay.py check --root <待恢复目录> --bundle scripts/log-overlay.json
  python scripts/smali_overlay.py apply --root <待恢复目录> --bundle scripts/log-overlay.json --write

plan 格式（SHA 必须由协调者在所有写入者停止后独立确认）：
  {"dependencies_reviewed": true,
   "files": [{"path": "smali_classes2/pkg/Host.smali",
              "sha256": "<当前整文件SHA256>",
              "base_sha256": "<可信修改前整文件SHA256；无基线则省略>",
              "methods": ["onCreate()V", "newHelper()V"]},
             {"path": "smali_classes2/pkg/NewHelper.smali",
              "sha256": "<当前SHA256>", "new": true}],
   "dependencies": [{"path": "smali_classes2/pkg/ExistingHelper.smali",
                     "sha256": "<不变依赖SHA256>"}]}

宿主的所有非方法文本（类声明、字段及注解）作为骨架保存；只有指定的完整方法
保存正文，其余方法只保存摘要。新增类必须显式 new:true 并完整保存，含内部类时
逐一列出。新增方法必须显式列入 methods。依赖闭包由协调者审查并声明；工具只
记录类引用，不推断反射、JNI、资源或 Java->smali 生成关系。

无 base-root 时只能生成 apply_ready=false 的快照，不把当前版本当成旧基线。
提供基线时必须精确匹配 base_sha256，且恢复模拟必须逐字节等于当前文件。
apply/check 拒绝快照、版本不符及已应用文件；verify 只核对保存后的当前状态。
整文件 SHA 包括换行及 BOM；文件变化、缺失依赖或解析歧义均失败。
apply 原有文件逐个原子替换，新增类独占创建；不是跨文件事务，失败可能部分完成。
仅允许协调者在无并发写入的隔离副本执行；不提供自动回滚或跨进程锁。
摘要用于完整性而非签名认证。保存清单及工具仍需人工纳入版本控制。
"""

import argparse
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import re
import sys
import tempfile


class Refuse(ValueError):
    pass


def require(ok, message):
    if not ok:
        raise Refuse(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def digest(value):
    require(isinstance(value, str) and re.fullmatch(r"[0-9a-f]{64}", value),
            "SHA256 必须是 64 位小写十六进制")
    return value


def located(root, value):
    require(isinstance(value, str) and value and "\\" not in value and ":" not in value,
            "必须使用相对 POSIX 路径")
    relative = PurePosixPath(value)
    require(not relative.is_absolute() and all(p not in ("..", ".") for p in value.split("/"))
            and all(value.split("/")), "拒绝不安全或非规范路径")
    require(relative.parts[0] == "smali" or re.fullmatch(r"smali_classes[0-9]+", relative.parts[0]),
            "只允许 decoded 根目录下的 smali 分区")
    require(value.endswith(".smali"), "只允许 .smali 文件")
    result = root.joinpath(*relative.parts)
    require(result.resolve().is_relative_to(root), "拒绝越界或符号链接路径")
    cursor = result
    while cursor != root:
        require(not cursor.is_symlink(), "拒绝符号链接")
        cursor = cursor.parent
    return result


def stable_read(path):
    before = path.stat()
    data = path.read_bytes()
    after = path.stat()
    require((before.st_size, before.st_mtime_ns, before.st_ino) ==
            (after.st_size, after.st_mtime_ns, after.st_ino), f"读取中发生变化：{path}")
    return data


def read_expected(path, expected):
    data = stable_read(path)
    require(sha(data) == digest(expected), f"摘要不匹配或存在并发修改：{path}")
    return data


def parse(data):
    text = data.decode("utf-8")
    parts, methods, outside = [], {}, []
    active = None
    body = []
    for line in text.splitlines(keepends=True):
        stripped = line.strip()
        if re.match(r"^\.method\s+", stripped):
            require(active is None, "拒绝嵌套方法")
            if outside:
                parts.append("".join(outside))
                outside = []
            declaration = stripped.split("#", 1)[0].strip()
            active = declaration.split()[-1]
            require("(" in active and ")" in active and active not in methods, "方法签名缺失或重复")
            body = [line]
        elif re.fullmatch(r"\.end\s+method(?:\s*#.*)?", stripped):
            require(active is not None, "发现游离 .end method")
            body.append(line)
            methods[active] = "".join(body)
            parts.append({"method": active})
            active = None
        elif active is not None:
            body.append(line)
        else:
            outside.append(line)
    require(active is None, "方法未完整结束")
    if outside:
        parts.append("".join(outside))
    skeleton = "".join(p for p in parts if isinstance(p, str))
    declarations = re.findall(r"^\ufeff?\.class\s+[^\r\n]*?(L[^\s;]+;)\s*$", skeleton, re.M)
    require(len(declarations) == 1, "类声明缺失或歧义")
    return parts, methods, declarations[0]


def pack_host(data, selected):
    parts, methods, owner = parse(data)
    require(isinstance(selected, list) and selected and len(set(selected)) == len(selected),
            "宿主 methods 必须是非空且无重复的完整签名列表")
    require(set(selected) <= methods.keys(), "选中方法不在当前类内")
    return {"class": owner, "parts": parts,
            "methods": {name: {"sha256": sha(body.encode("utf-8")),
                               **({"text": body} if name in selected else {})}
                        for name, body in methods.items()}}


def restore_host(item, old):
    _, old_methods, old_class = parse(old)
    require(old_class == item["class"], "基线类描述符不符")
    require(old_methods.keys() <= item["methods"].keys(), "不支持删除方法")
    bodies = {}
    for name, method in item["methods"].items():
        if "text" in method:
            body = method["text"]
        else:
            require(name in old_methods, f"缺少未保存方法：{name}")
            body = old_methods[name]
        require(sha(body.encode("utf-8")) == digest(method["sha256"]),
                f"未选方法变化或方法损坏：{name}")
        bodies[name] = body
    data = "".join(part if isinstance(part, str) else bodies[part["method"]]
                   for part in item["parts"]).encode("utf-8")
    require(sha(data) == digest(item["sha256"]), "重建结果不等于保存的完整文件；可能遗漏方法")
    return data


def json_read(path):
    return json.loads(stable_read(path).decode("utf-8-sig"))


def canonical(value):
    return json.dumps(value, ensure_ascii=False, sort_keys=True, separators=(",", ":")).encode("utf-8")


def capture(args):
    root = Path(args.root).resolve(strict=True)
    base = Path(args.base_root).resolve(strict=True) if args.base_root else None
    require(base is None or (not base.is_relative_to(root) and not root.is_relative_to(base)),
            "基线和当前根必须是互不包含的独立目录")
    plan_path = Path(args.plan).resolve(strict=True)
    plan_bytes = stable_read(plan_path)
    plan = json.loads(plan_bytes.decode("utf-8-sig"))
    require(plan.get("dependencies_reviewed") is True, "协调者必须显式确认依赖审查")
    require(plan.get("files"), "files 不得为空")
    payload = {"schema": 1, "apply_ready": base is not None,
               "plan_sha256": sha(plan_bytes), "files": [], "dependencies": []}
    seen, watched, base_watched = set(), [], []
    for spec in plan["files"]:
        name = spec["path"]
        require(name not in seen, "文件路径重复")
        seen.add(name)
        path = located(root, name)
        data = read_expected(path, spec["sha256"])
        watched.append((path, sha(data)))
        _, methods, owner = parse(data)
        is_new = spec.get("new", False)
        require(type(is_new) is bool, "new 必须是布尔值")
        item = {"path": name, "sha256": sha(data), "class": owner, "new": is_new}
        if is_new:
            require("base_sha256" not in spec and "methods" not in spec,
                    "新增类不接受基线摘要或部分方法选择")
            item["text"] = data.decode("utf-8")
            item["base_sha256"] = None
            if base:
                baseline_path = located(base, name)
                require(not baseline_path.exists(), f"新增类已存在于基线：{name}")
                base_watched.append((baseline_path, None))
        else:
            item.update(pack_host(data, spec["methods"]))
            item["base_sha256"] = digest(spec["base_sha256"]) if "base_sha256" in spec else None
            if base:
                require(item["base_sha256"] is not None, f"缺少可信基线 SHA：{name}")
                baseline_path = located(base, name)
                old = read_expected(baseline_path, item["base_sha256"])
                base_watched.append((baseline_path, item["base_sha256"]))
                require(restore_host(item, old) == data, "重建模拟不一致")
        saved_text = item.get("text", "") or "".join(
            part if isinstance(part, str) else item["methods"][part["method"]].get("text", "")
            for part in item.get("parts", []))
        item["class_references"] = sorted(set(re.findall(r"L[\w/$-]+;", saved_text)) - {owner})
        payload["files"].append(item)
    for dependency in plan.get("dependencies", []):
        name = dependency["path"]
        require(name not in seen, "依赖与文件路径重复")
        seen.add(name)
        path = located(root, name)
        data = read_expected(path, dependency["sha256"])
        watched.append((path, sha(data)))
        if base:
            baseline_path = located(base, name)
            read_expected(baseline_path, sha(data))
            base_watched.append((baseline_path, sha(data)))
        payload["dependencies"].append({"path": name, "sha256": sha(data)})
    owners = [item["class"] for item in payload["files"]]
    require(len(owners) == len(set(owners)), "保存列表存在重复类描述符")
    for path, expected in watched + base_watched:
        if expected is None:
            require(not path.exists(), f"基线新增路径发生变化：{path}")
        else:
            read_expected(path, expected)
    require(stable_read(plan_path) == plan_bytes, "保存期间 plan 发生变化")
    output = Path(args.out).resolve()
    require(not output.is_relative_to(root) and (base is None or not output.is_relative_to(base)),
            "清单不能写入当前 decoded 或基线目录")
    require(output.parent.is_dir(), "输出父目录必须事先存在")
    envelope = {"payload_sha256": sha(canonical(payload)), "payload": payload}
    with output.open("x", encoding="utf-8", newline="\n") as stream:
        json.dump(envelope, stream, ensure_ascii=False, indent=2)
        stream.write("\n")
    print(f"已保存 {output}；apply_ready={payload['apply_ready']}；清单SHA256={sha(output.read_bytes())}")


def load_bundle(path):
    envelope = json_read(path)
    payload = envelope["payload"]
    require(sha(canonical(payload)) == digest(envelope["payload_sha256"]), "清单完整性校验失败")
    require(payload["schema"] == 1 and type(payload["apply_ready"]) is bool, "不支持的清单版本")
    require(payload["files"], "清单不得为空")
    names = [item["path"] for item in payload["files"] + payload["dependencies"]]
    require(len(names) == len(set(names)), "清单路径重复")
    return payload


def inspect(args):
    root = Path(args.root).resolve(strict=True)
    payload = load_bundle(Path(args.bundle))
    for item in payload["dependencies"]:
        read_expected(located(root, item["path"]), item["sha256"])
    if args.command == "verify":
        for item in payload["files"]:
            read_expected(located(root, item["path"]), item["sha256"])
        print("当前保存状态及显式依赖 SHA 全部匹配；这不证明依赖闭包或业务有效")
        return
    require(payload["apply_ready"], "仅快照：没有可信修改前基线，禁止应用")
    pending = []
    for item in payload["files"]:
        path = located(root, item["path"])
        if item["new"]:
            require(item["base_sha256"] is None and not path.exists(), f"新增类目标已存在：{path}")
            data = item["text"].encode("utf-8")
        else:
            old = read_expected(path, item["base_sha256"])
            data = restore_host(item, old)
        require(sha(data) == digest(item["sha256"]), "恢复内容摘要错误")
        _, _, owner = parse(data)
        require(owner == item["class"], "恢复类描述符不符")
        pending.append((path, item, data))
    print(f"基线和重建结果校验通过：{len(pending)} 个文件")
    if args.command == "check":
        return
    require(args.write, "apply 必须显式传 --write；预检请使用 check")
    # 写前再次检查所有文件；仍需外部协调保证整个写入期间无其他写入者。
    for path, item, _ in pending:
        if item["new"]:
            require(not path.exists(), f"新增路径已被占用：{path}")
        else:
            read_expected(path, item["base_sha256"])
    for item in payload["dependencies"]:
        read_expected(located(root, item["path"]), item["sha256"])
    for path, item, data in pending:
        path.parent.mkdir(parents=True, exist_ok=True)
        if item["new"]:
            with path.open("xb") as stream:
                stream.write(data)
        else:
            read_expected(path, item["base_sha256"])
            fd, temp_name = tempfile.mkstemp(prefix=".overlay-", dir=path.parent)
            try:
                with os.fdopen(fd, "wb") as stream:
                    stream.write(data)
                    stream.flush()
                    os.fsync(stream.fileno())
                os.chmod(temp_name, path.stat().st_mode)
                read_expected(path, item["base_sha256"])
                os.replace(temp_name, path)
            finally:
                if os.path.exists(temp_name):
                    os.unlink(temp_name)
        print(f"已应用 {item['path']} SHA256={sha(data)}")
    for path, item, _ in pending:
        read_expected(path, item["sha256"])
    print("应用后整文件 SHA 全部匹配；未执行汇编、构建或运行验证")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)
    save = commands.add_parser("capture", help="保存方法级清单；无基线只能保存快照")
    save.add_argument("--root", required=True)
    save.add_argument("--base-root")
    save.add_argument("--plan", required=True)
    save.add_argument("--out", required=True)
    for name in ("verify", "check", "apply"):
        command = commands.add_parser(name)
        command.add_argument("--root", required=True)
        command.add_argument("--bundle", required=True)
        if name == "apply":
            command.add_argument("--write", action="store_true")
    args = parser.parse_args()
    try:
        if args.command == "capture":
            capture(args)
        else:
            inspect(args)
    except (Refuse, OSError, UnicodeError, ValueError, KeyError, TypeError) as error:
        print(f"拒绝执行：{error}；若 apply 已开始写入，可能部分完成，请保留现场。", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
