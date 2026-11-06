#!/usr/bin/env python3
"""六个当前日志宿主的受控恢复；Python 3.11+，仅标准库。

必须显式指定 --decoded <隔离副本>；拒绝真实 target、受保护目录及链接。
默认 --check 只读核对六个完整文件与当前快照列举的全部保存方法。
--apply 仅在全部整文件 SHA 等于方法快照 SHA 时成功：幂等确认，零写入。
--restore 从 patches/logging-hosts 独占创建缺失宿主；相同文件跳过，异版拒绝。
不接受未经证明的 baseline，不迁移到原厂/其他版本，不恢复生成日志类或构建 APK。
执行前停止副本的其他写入者；全量预检不是跨文件事务或并发安全保证。
摘要仅检查完整性，不认证来源；脚本、方法快照和源码清单需共同审查保存。
"""

import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import sys

from snapshot_log_methods import SCOPE, parse_methods


PROJECT = Path(__file__).resolve().parent.parent
ARCHIVE = PROJECT / "patches/logging-hosts"
SNAPSHOT = PROJECT / "metadata/logging-method-snapshot.json"
MANIFEST = ARCHIVE / "manifest.json"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def no_links(path):
    for part in (path, *path.parents):
        require(not part.is_symlink() and not getattr(part, "is_junction", lambda: False)(),
                f"拒绝符号链接或目录联接：{part}")
        if part.exists():
            require(part.resolve() == part, f"拒绝重定向路径：{part}")


def stable_read(path):
    no_links(path)
    before = path.stat()
    require(path.is_file() and before.st_nlink == 1, f"只接受普通非硬链接文件：{path}")
    data = path.read_bytes()
    after = path.stat()
    require((before.st_size, before.st_mtime_ns, before.st_ino) ==
            (after.st_size, after.st_mtime_ns, after.st_ino), f"读取期间文件变化：{path}")
    return data


def unique_object(pairs):
    result = {}
    for key, value in pairs:
        require(key not in result, f"JSON 重复键：{key}")
        result[key] = value
    return result


def load_json(data):
    return json.loads(data.decode("utf-8"), object_pairs_hook=unique_object)


def digest(value):
    require(isinstance(value, str) and re.fullmatch(r"[0-9a-f]{64}", value), "无效 SHA256")
    return value


def expected_read(path, expected, size=None):
    data = stable_read(path)
    require(sha256(data) == digest(expected), f"整文件 SHA256 不一致：{path}")
    require(size is None or len(data) == size, f"文件长度不一致：{path}")
    return data


def child(root, relative):
    # 仅接受既有脚本中明确列出的六个宿主，清单不能扩大写入范围。
    require(relative in SCOPE, f"路径不属于六个授权宿主：{relative}")
    path = root.joinpath(*relative.split("/"))
    no_links(path)
    require(path.resolve().is_relative_to(root), f"拒绝越界：{path}")
    return path


def indexed(items):
    require(isinstance(items, list) and len(items) == len(SCOPE), "必须恰有六个宿主")
    result = {}
    for item in items:
        name = item["path"]
        require(name in SCOPE and name not in result, "宿主路径无效或重复")
        result[name] = item
    require(set(result) == set(SCOPE), "宿主清单不完整")
    return result


def load_sources():
    manifest_bytes = stable_read(MANIFEST)
    manifest = load_json(manifest_bytes)
    require(manifest["schema"] == "logging-host-source-snapshot-v1", "不支持的源码清单")
    require(manifest["kind"] == "current-enhanced-host-source-snapshot" and
            manifest["original_factory_baseline"] is False and
            manifest["trusted_preimage_available"] is False, "源码快照不得冒充基线")
    require(manifest["snapshot"]["path"] == "metadata/logging-method-snapshot.json", "方法快照路径不符")
    snapshot_bytes = expected_read(SNAPSHOT, manifest["snapshot"]["sha256"])
    snapshot = load_json(snapshot_bytes)
    require(snapshot["schema"] == "logging-method-snapshot-v1" and
            snapshot["kind"] == "current-decoded-method-snapshot" and
            snapshot["original_factory_baseline"] is False and
            snapshot["trusted_preimage_available"] is False, "方法快照类型不符")
    require(snapshot["generator"] == "scripts/snapshot_log_methods.py", "快照生成器路径不符")
    generator = PROJECT / "scripts/snapshot_log_methods.py"
    expected_read(generator, snapshot["generator_sha256"])
    hosts, saved = indexed(manifest["files"]), indexed(snapshot["files"])
    require(snapshot["file_count"] == len(SCOPE), "快照文件计数不符")
    pending = []
    count = 0
    for relative in SCOPE:
        item, evidence = hosts[relative], saved[relative]
        require(item["sha256"] == evidence["sha256"] and
                item["size_bytes"] == evidence["size_bytes"] and
                item["class"] == evidence["class"], f"两份清单不一致：{relative}")
        data = expected_read(child(ARCHIVE, relative), item["sha256"], item["size_bytes"])
        require(b"\x00" not in data, "源码快照不得包含二进制")
        owner, methods = parse_methods(data)
        require(owner == item["class"] == "L" + relative.split("/", 1)[1][:-6] + ";",
                f"类声明与路径不符：{relative}")
        selected = evidence["methods"]
        require(isinstance(selected, list) and selected, "保存方法不得为空")
        signatures = [method["signature"] for method in selected]
        require(len(signatures) == len(set(signatures)) and set(SCOPE[relative]) <= set(signatures),
                f"必需方法缺失或重复：{relative}")
        for method in selected:
            actual = methods[method["signature"]]
            require(sha256(method["text"].encode("utf-8")) == digest(method["sha256"]), "方法摘要损坏")
            require(all(actual[key] == method[key] for key in
                        ("text", "sha256", "declaration", "start_line", "end_line")),
                    f"完整方法证据不符：{relative} {method['signature']}")
        omitted = evidence["omitted_method_signatures"]
        require(len(omitted) == len(set(omitted)) and
                set(omitted) == methods.keys() - set(signatures), "未选方法清单不符")
        count += len(selected)
        pending.append((relative, item, data))
    require(count == snapshot["method_count"], "方法总数不符")
    # 预检结束再次确认所有输入；仍要求外部保证无并发写入者。
    require(stable_read(MANIFEST) == manifest_bytes and stable_read(SNAPSHOT) == snapshot_bytes,
            "预检期间清单变化")
    expected_read(generator, snapshot["generator_sha256"])
    for relative, item, _ in pending:
        expected_read(child(ARCHIVE, relative), item["sha256"], item["size_bytes"])
    return pending, count


def decoded_root(value):
    root = Path(os.path.abspath(value))
    no_links(root)
    require(root.is_dir(), "decoded 副本根目录必须已存在")
    root = root.resolve(strict=True)
    require(not PROJECT.is_relative_to(root), "副本不得是工程根或其祖先")
    if root.is_relative_to(PROJECT):
        require(root.is_relative_to(PROJECT / ".work") and root != PROJECT / ".work",
                "工程内仅允许 .work 下的独立副本，禁止真实 target 和其他受保护目录")
    return root


def inspect(root, sources, allow_missing):
    missing = []
    for relative, item, _ in sources:
        path = child(root, relative)
        if path.exists():
            expected_read(path, item["sha256"], item["size_bytes"])
        else:
            require(allow_missing, f"宿主缺失：{relative}；仅显式 --restore 可创建")
            missing.append(relative)
    return missing


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--decoded", required=True, help="显式指定用户拥有的独立 decoded 副本；无默认目标")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--check", action="store_true", help="默认行为：严格只读校验全部六个完整宿主")
    mode.add_argument("--apply", action="store_true", help="全部整文件 SHA 相同时作幂等确认；不改写任何字节")
    mode.add_argument("--restore", action="store_true", help="仅独占创建缺失宿主；拒绝已有异版，绝不覆盖")
    args = parser.parse_args()
    written = 0
    try:
        root = decoded_root(args.decoded)
        sources, count = load_sources()
        missing = inspect(root, sources, args.restore)
        if args.restore:
            # 必须先预检所有目标，再二次核对，避免已知后续冲突造成部分写入。
            require(inspect(root, sources, True) == missing, "预检期间目标变化")
            for relative, item, data in sources:
                if relative not in missing:
                    continue
                path = child(root, relative)
                path.parent.mkdir(parents=True, exist_ok=True)
                path = child(root, relative)
                with path.open("xb") as stream:
                    stream.write(data)
                    stream.flush()
                    os.fsync(stream.fileno())
                written += 1
                expected_read(path, item["sha256"], item["size_bytes"])
                print(f"已恢复缺失源码：{relative}")
            inspect(root, sources, False)
            print(f"恢复完成：新建 {written}，已有相同 {len(sources) - written}；{count} 个方法证据一致")
        else:
            inspect(root, sources, False)
            label = "幂等 apply 确认" if args.apply else "只读 check"
            print(f"{label}通过：{len(sources)} 个完整宿主、{count} 个方法；零写入")
        print("仅恢复已保存的当前增强宿主；不是原厂基线，不证明独立 APK 可构建或功能有效")
        return 0
    except (OSError, UnicodeError, ValueError, KeyError, TypeError) as error:
        print(f"拒绝执行：{error}；未覆盖已有文件。若已开始 restore，可能有部分新建文件，请保留现场。",
              file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
