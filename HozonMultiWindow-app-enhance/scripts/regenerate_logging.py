#!/usr/bin/env python3
"""隔离重生成日志类并审查闭包；只写全新 .work/logging-generation-*，不安装或出包。"""

import argparse
import difflib
import hashlib
import json
import os
from pathlib import Path
import re
import struct
import subprocess
import sys
import tempfile
import zipfile

sys.dont_write_bytecode = True
from snapshot_log_methods import parse_methods
from source_layout import java_sources, java_relative, layout_record
from feature_profiles import load_contract

PROJECT = Path(__file__).resolve().parent.parent
PACKAGE = "com/hozonauto/multiwindow/roadtest/"
PREFIX = "L" + PACKAGE
SOURCE_PATHS = {f"src/common/java/{PACKAGE}{name}.java" for name in ("RoadTestLog", "SrLogStore")}
OLD_NAMES = ("RoadTestLog", "RoadTestLog$1", "RoadTestLog$StateObservation", "SrLogStore", "SrLogStore$1")
OLD_PATHS = {f"target/decoded/smali_classes2/{PACKAGE}{name}.smali" for name in OLD_NAMES}
LOCAL_TOOLS = json.loads((PROJECT / "metadata/local-tools.json").read_text(encoding="utf-8"))
JDK = Path(LOCAL_TOOLS["jdk"])
ANDROID = Path(LOCAL_TOOLS["androidJar"])
D8 = Path(LOCAL_TOOLS["sdk"]) / "build-tools" / LOCAL_TOOLS["buildTools"] / "lib/d8.jar"
APKTOOL = PROJECT / LOCAL_TOOLS["apktoolJar"]
DEX_SYSTEM_ANNOTATIONS = {"Ldalvik/annotation/" + name + ";" for name in
                          ("EnclosingClass", "EnclosingMethod", "InnerClass", "MemberClasses", "Signature", "Throws")}
TOOL_HASHES = {
    "java": "6c249239de543fa6bf52f2236b776cc6b978234c743ad179318a7e7bf7fb635f",
    "javac": "7ce946e4d52b12bcbe952e1e16622254b6df19ecbe80dd23cf13282e90dddcdb",
    "javap": "4a6e478c2ea9da6af7293e9946368d4b6e146706e997b2905aba79386286929a",
    "modules": "d098b732649b2e85573855770d1d0071a3e5e2b1c9b5c07394c994d6571935ec",
    "release": "a1affe8c2e9bd28aea7b2b44152ad1ddd934567842c5ae7f0d5aa5613b5ab0ab",
    "ct.sym": "11e76f825fba2f6df0b1e0f854d8ff5c386ec0bb7783e8adb105b6cf00e1bc72",
    "android": "2981111371989ae7141868d6162070c89f0f1d505f66ac9dc7fdfd4d8c744264",
    "d8": "e0c2803fbf9a1258051c3202daad46a2e00f33a0eb91258ac9fd373df0a832ce",
    "apktool": "66cf4524a4a45a7f56567d08b2c9b6ec237bcdd78cee69fd4a59c8a0243aeafa",
}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def execution_protection(gate):
    """Concurrency evidence, separate from reproducible ROOT-local generator inputs."""
    return {"schemaVersion": 1, "protected": dict(gate["protected"]) if gate else {},
            "verifiedUnchanged": False}


def verify_execution_protection(record):
    require(record["schemaVersion"] == 1, "Unknown execution protection schema")
    for path, expected in record["protected"].items():
        require(sha(plain(Path(path)).read_bytes()) == expected,
                f"生成期间隔离保护输入变化：{path}")
    record["verifiedUnchanged"] = True


def plain(path):
    for part in (path, *path.parents):
        require(not part.is_symlink() and not getattr(part, "is_junction", lambda: False)(),
                f"拒绝链接：{part}")
    require(path.resolve() == path, f"拒绝重定向路径：{path}")
    return path


def dex_types(path):
    """从本次 DEX 的 type_ids 与 class_defs 独立枚举，避免只相信反汇编返回值。"""
    data = path.read_bytes()
    require(data[:4] == b"dex\n", "不是普通 DEX")
    string_count, string_offset, type_count, type_offset = struct.unpack_from("<4I", data, 56)
    strings = []
    for index in range(string_count):
        offset = struct.unpack_from("<I", data, string_offset + index * 4)[0]
        while data[offset] & 0x80:
            offset += 1
        offset += 1
        strings.append(data[offset:data.index(b"\0", offset)].decode("utf-8", errors="replace"))
    types = [strings[struct.unpack_from("<I", data, type_offset + index * 4)[0]]
             for index in range(type_count)]
    count, offset = struct.unpack_from("<2I", data, 96)
    classes = {types[struct.unpack_from("<I", data, offset + index * 32)[0]] for index in range(count)}
    references = set(re.findall(r"L[^;]+;", "\n".join(types)))
    return classes, references


def smali(data):
    owner, methods = parse_methods(data)
    text = data.decode("utf-8")
    fields = set(re.findall(r"^\.field[^\r\n]*?([^\s:]+:[^\s=]+)(?:[ \t]*=[^\r\n]*)?[ \t\r]*$", text, re.M))
    refs, member_refs = set(), set()
    for line in text.splitlines():
        code = re.sub(r'"(?:\\.|[^"\\])*"', '""', line).split("#", 1)[0]
        refs.update(re.findall(r"L[\w/$-]+;", code))
        member_refs.update(re.findall(r"(L[\w/$-]+;)->([^\s,]+)", code))
    return {"owner": owner, "methods": methods, "fields": fields,
            "references": refs, "member_references": member_refs}


def closure(collection, abi, platform):
    owners = set(collection)
    refs = set().union(*(item["references"] for item in collection.values()))
    local_refs = {ref for ref in refs if ref.startswith(PREFIX) and ref != PREFIX + "RoadTestReceiver;"}
    external = refs - owners - local_refs - {PREFIX + "RoadTestReceiver;"} - DEX_SYSTEM_ANNOTATIONS
    unresolved = []
    receiver_refs = set()
    for owner, item in collection.items():
        for target, member in sorted(item["member_references"]):
            definition = collection.get(target)
            if target == PREFIX + "RoadTestReceiver;":
                definition = abi
                receiver_refs.add(member)
            if definition is not None:
                declared = definition["methods"] if "(" in member else definition["fields"]
                if member not in declared:
                    unresolved.append({"from": owner, "target": target, "member": member})
    return {
        "edges": {owner: sorted(item["references"]) for owner, item in sorted(collection.items())},
        "missing_logger_classes": sorted(local_refs - owners),
        "unresolved_local_or_receiver_members": unresolved,
        "receiver_abi_references": sorted(receiver_refs),
        "dex_system_annotations": sorted(refs & DEX_SYSTEM_ANNOTATIONS),
        "platform_classes": sorted(external & platform),
        "unresolved_external_classes": sorted(external - platform),
        "boundary": "仅日志生成类及receiver直接ABI；不证明六宿主/OEM/资源/JNI的全工程闭包或运行正确性。",
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--profile", help="Finite full/sr/music selection; logger scope remains common")
    parser.add_argument("--jdk-home", type=Path, required=True, help="获准 Microsoft JDK17 完整路径")
    parser.add_argument("--android-jar", type=Path, required=True, help="获准 android-36.1/android.jar")
    parser.add_argument("--d8-jar", type=Path, required=True, help="获准 build-tools/36.1.0/lib/d8.jar")
    parser.add_argument("--apktool-jar", type=Path, required=True, help="工程官方 apktool 2.12.1 JAR")
    from isolation_entry import entry_preflight, entry_authority_arguments
    isolation_expected, remaining=entry_authority_arguments(sys.argv[1:])
    args=parser.parse_args(remaining)
    from scope_source import profile_selection
    profile_selection(PROJECT,args.profile,plan_path="metadata/release-plan.json",config_path="metadata/feature-generation.json")
    input_isolation=entry_preflight(PROJECT,"generation",**isolation_expected)
    require(sys.version_info >= (3, 11), "需要 Python 3.11+")
    require(Path(sys.executable).resolve() == Path(LOCAL_TOOLS["python"]).resolve(), "必须使用固定 Python 实际路径")
    for actual, approved in ((args.jdk_home, JDK), (args.android_jar, ANDROID),
                             (args.d8_jar, D8), (args.apktool_jar, APKTOOL)):
        require(actual.is_absolute() and actual == approved, f"工具路径不是获准路径：{actual}")
        plain(actual)
    work_parent = plain(PROJECT / ".work")
    require(work_parent.is_dir(), ".work 父目录必须已存在")
    tools = {name: JDK / f"bin/{name}.exe" for name in ("java", "javac", "javap")}
    tools.update({"modules": JDK / "lib/modules", "release": JDK / "release",
                  "ct.sym": JDK / "lib/ct.sym", "android": ANDROID, "d8": D8, "apktool": APKTOOL})
    tool_records = {}
    for name, path in tools.items():
        plain(path)
        digest = sha(path.read_bytes())
        require(digest == TOOL_HASHES[name], f"工具 SHA256 不符：{path}")
        tool_records[name] = {"path": str(path), "sha256": digest}

    watched = {}
    execution = execution_protection(input_isolation)

    def read(path, expected=None, size=None):
        plain(path)
        data = path.read_bytes()
        require(expected is None or sha(data) == expected, f"输入 SHA256 不符：{path}")
        require(size is None or len(data) == size, f"输入大小不符：{path}")
        watched[path] = data
        return data

    manifest_path = PROJECT / "metadata/logging-generation-dependencies.json"
    read(PROJECT / "metadata/local-tools.json")
    manifest = json.loads(read(manifest_path))
    require(manifest["schema"] == "logging-generation-dependencies-v1", "不支持的清单")
    require({item["path"] for item in manifest["sources"]} == SOURCE_PATHS, "Java输入范围变化")
    require({p.relative_to(PROJECT).as_posix() for p in java_sources("logging")} == SOURCE_PATHS,
            "维护目录与日志清单范围不同")
    source_layout = layout_record()
    profile_contract = load_contract(PROJECT)["bindings"]
    for binding in profile_contract.values():
        read(PROJECT / binding["path"], binding["sha256"])
    read(PROJECT / "metadata/feature-generation.json")
    read(PROJECT / source_layout["path"], source_layout["sha256"])
    generator_scripts = {"scripts/" + name: sha(read(PROJECT / "scripts" / name))
                         for name in ("regenerate_logging.py", "snapshot_log_methods.py", "source_layout.py", "feature_profiles.py", "scope_source.py")}
    require({item["path"] for item in manifest["generated_smali"]} == OLD_PATHS, "现有生成类读取范围变化")
    require(manifest["host_source_manifest"] == "patches/logging-hosts/manifest.json", "宿主清单路径变化")
    hosts = json.loads(read(PROJECT / manifest["host_source_manifest"]))
    host_collection = {}
    for item in hosts["files"]:
        relative = Path(item["path"])
        require(not relative.is_absolute() and ".." not in relative.parts and
                relative.parts[0] in {"smali_classes2", "smali_classes3"} and relative.suffix == ".smali",
                "宿主快照路径越界")
        data = read(PROJECT / "patches/logging-hosts" / relative, item["sha256"], item["size_bytes"])
        parsed = smali(data)
        require(parsed["owner"] == item["class"], "宿主类声明不符")
        host_collection[parsed["owner"]] = parsed
    require(len(host_collection) == 6, "应恰有六个宿主快照")
    read(PROJECT / hosts["snapshot"]["path"], hosts["snapshot"]["sha256"])
    source_data = {item["path"]: read(PROJECT / item["path"], item["sha256"], item["size_bytes"])
                   for item in manifest["sources"]}
    old_data = {item["path"]: read(PROJECT / item["path"], item["sha256"])
                for item in manifest["generated_smali"]}
    abi = host_collection[PREFIX + "RoadTestReceiver;"]
    contract = manifest["compile_only_receiver_contract"]
    require(contract["relative_java_path"] == PACKAGE + "RoadTestReceiver.java", "ABI桩路径变化")
    require(set(contract["fields"]) <= abi["fields"] and set(contract["methods"]) <= abi["methods"].keys(),
            "ABI清单与保存宿主不匹配")
    require(contract["source_host"] == "patches/logging-hosts/smali_classes2/" + PACKAGE + "RoadTestReceiver.smali",
            "ABI宿主路径变化")
    abi_text = watched[PROJECT / contract["source_host"]].decode("utf-8")
    require(all(re.search(r"^\.field public static " + re.escape(field) + r"\r?$", abi_text, re.M)
                for field in contract["fields"]), "ABI字段必须为public static")
    require(all(abi["methods"][method]["declaration"] == ".method public static " + method
                for method in contract["methods"]), "ABI方法必须为public static")

    work = Path(tempfile.mkdtemp(prefix="logging-generation-", dir=work_parent))
    print(f"隔离输出：{work}", flush=True)
    for name in ("stub-src", "stub-classes", "src", "classes", "empty-sourcepath", "dex", "driver", "smali", "logs", "tmp"):
        (work / name).mkdir()
    report = {"inputIsolation": input_isolation, "executionProtection": execution,
              "schema": "logging-generation-report-v1", "work": str(work), "tools": tool_records,
              "sourceLayout": source_layout, "profileContract": profile_contract, "generatorScripts": generator_scripts,
              "script_sha256": sha(Path(__file__).read_bytes()), "python": sys.version,
              "inputs": [{"path": str(path), "sha256": sha(data)} for path, data in watched.items()],
              "commands": [], "driver_patch": None, "status": "生成中"}
    env = os.environ.copy()
    for key in ("JAVA_TOOL_OPTIONS", "_JAVA_OPTIONS", "JDK_JAVA_OPTIONS", "CLASSPATH"):
        env.pop(key, None)
    env.update({"TMP": str(work / "tmp"), "TEMP": str(work / "tmp"), "TMPDIR": str(work / "tmp")})
    for name in ("java-home", "home", "cache"):
        (work / name).mkdir()
    for key in ("HOME", "USERPROFILE", "ANDROID_USER_HOME", "ANDROID_SDK_HOME"):
        env[key] = str(work / "home")
    for key in ("XDG_CACHE_HOME", "LOCALAPPDATA", "APPDATA", "PYTHONPYCACHEPREFIX"):
        env[key] = str(work / "cache")
    env["JAVA_TOOL_OPTIONS"] = "-Duser.home=" + str(work / "java-home") + " -Djava.io.tmpdir=" + str(work / "tmp") + " -XX:-UsePerfData"
    env["PYTHONDONTWRITEBYTECODE"] = "1"

    def write(path, content):
        require(path.is_relative_to(work), "输出越界")
        path.parent.mkdir(parents=True, exist_ok=True)
        with path.open("xb") as stream:
            stream.write(content.encode("utf-8") if isinstance(content, str) else content)

    def run(label, command, allow_failure=False):
        command = [str(part) for part in command]
        result = subprocess.run(command, cwd=work, env=env, capture_output=True)
        write(work / "logs" / (label + ".stdout.txt"), result.stdout)
        write(work / "logs" / (label + ".stderr.txt"), result.stderr)
        report["commands"].append({"label": label, "argv": command, "exit_code": result.returncode})
        require(allow_failure or result.returncode == 0, f"{label} 失败，请查看 {work / 'logs'}")
        return result

    javac = [tools["javac"], "-J-Djava.io.tmpdir=" + str(work / "tmp"), "-encoding", "UTF-8", "--release", "8", "-proc:none"]
    java = [tools["java"], "-Djava.io.tmpdir=" + str(work / "tmp")]
    try:
        run("java-version", [*java, "-version"])
        run("javac-version", [tools["javac"], "-version"])
        run("d8-version", [*java, "-cp", D8, "com.android.tools.r8.D8", "--version"])
        run("apktool-api", [tools["javap"], "-classpath", APKTOOL,
                            "com.android.tools.smali.dexlib2.DexFileFactory",
                            "com.android.tools.smali.baksmali.Baksmali"])
        stub = work / "stub-src" / contract["relative_java_path"]
        write(stub, contract["source_text"])
        run("compile-stub", [*javac, "-sourcepath", work / "empty-sourcepath", "-d", work / "stub-classes", stub])
        sources = []
        for path, data in source_data.items():
            copied = work / "src" / java_relative(PROJECT / path)
            write(copied, data)
            sources.append(copied)
        run("compile-loggers", [*javac, "-cp", os.pathsep.join(map(str, [ANDROID, work / "stub-classes"])),
                                "-sourcepath", work / "empty-sourcepath", "-d", work / "classes", *sources])
        classes = sorted((work / "classes").rglob("*.class"))
        class_names = ["L" + path.relative_to(work / "classes").as_posix()[:-6] + ";" for path in classes]
        require(classes and all(re.fullmatch(re.escape(PREFIX) + r"(?:RoadTestLog|SrLogStore)(?:\$[\w$]+)?;", name)
                                for name in class_names), "出现范围外应用class")
        stub_classes = sorted((work / "stub-classes").rglob("*.class"))
        require([path.relative_to(work / "stub-classes").as_posix() for path in stub_classes] ==
                [PACKAGE + "RoadTestReceiver.class"], "ABI桩产物集合异常")
        report["class_inputs"] = [{"path": str(path.relative_to(work)), "class": name, "sha256": sha(path.read_bytes())}
                                  for path, name in zip(classes, class_names)]
        run("javap-loggers", [tools["javap"], "-p", "-c", "-s", *classes])
        run("javap-stub", [tools["javap"], "-p", "-s", *stub_classes])
        run("d8", [*java, "-cp", D8, "com.android.tools.r8.D8", "--min-api", "28", "--lib", ANDROID,
                   "--classpath", work / "stub-classes", "--output", work / "dex", *classes])
        driver = manifest["disassembly_driver"]
        require(driver["filename"] == "Disassemble.java", "驱动文件名变化")
        original = work / "driver-source-original/Disassemble.java"
        write(original, driver["source_text"])
        result = run("compile-driver-original", [*javac, "-cp", APKTOOL, "-d", work / "driver", original], True)
        if result.returncode:
            errors = result.stderr.decode("utf-8", errors="replace")
            require(("unreported exception" in errors or "未报告的异常" in errors) and
                    "IOException" in errors and "public static void main(String[] args) {" in driver["source_text"],
                    "驱动失败不是已知throws缺失，停止而非猜测修改")
            corrected = driver["source_text"].replace("public static void main(String[] args) {",
                                                     "public static void main(String[] args) throws Exception {", 1)
            fixed = work / "driver-source-fixed/Disassemble.java"
            write(fixed, corrected)
            write(work / "driver-source.patch", "".join(difflib.unified_diff(
                driver["source_text"].splitlines(True), corrected.splitlines(True),
                fromfile="清单原始驱动", tofile="隔离修正驱动")))
            report["driver_patch"] = {"reason": errors, "original_sha256": sha(driver["source_text"].encode()),
                                      "corrected_sha256": sha(corrected.encode()), "scope": "仅隔离副本main增加throws Exception"}
            run("compile-driver-fixed", [*javac, "-cp", APKTOOL, "-d", work / "driver", fixed])
        dexes = sorted((work / "dex").glob("*.dex"))
        require(dexes, "D8未产出DEX")
        dex_classes, all_types, generated, new_data = set(), set(), {}, {}
        for dex in dexes:
            defined, types = dex_types(dex)
            require(not dex_classes & defined, "多DEX出现重复类")
            dex_classes.update(defined)
            all_types.update(types)
            output = work / "smali" / dex.stem
            output.mkdir()
            run("disassemble-" + dex.stem, [*java, "-cp", os.pathsep.join(map(str, [work / "driver", APKTOOL])),
                                           "Disassemble", dex, output])
            for path in sorted(output.rglob("*.smali")):
                data = path.read_bytes()
                item = smali(data)
                require(item["owner"] not in generated, "反汇编重复类")
                generated[item["owner"]] = item
                new_data[item["owner"]] = data
        require(set(generated) == dex_classes, "DEX类集合与实际反汇编文件不一致")
        require(PREFIX + "RoadTestReceiver;" not in dex_classes and
                all(name.startswith((PREFIX + "RoadTestLog", PREFIX + "SrLogStore")) for name in dex_classes),
                "DEX混入ABI桩或范围外类")
        with zipfile.ZipFile(ANDROID) as archive:
            platform = {"L" + name[:-6] + ";" for name in archive.namelist() if name.endswith(".class")}
        old = {}
        differences = []
        for path, data in old_data.items():
            parsed = smali(data)
            owner = parsed["owner"]
            old[owner] = parsed
            replacement = new_data.get(owner, b"")
            differences.append({"class": owner, "old_sha256": sha(data), "new_sha256": sha(replacement),
                                "byte_equal": data == replacement,
                                "added_methods": sorted(generated.get(owner, {}).get("methods", {}).keys() - parsed["methods"].keys()),
                                "removed_methods": sorted(parsed["methods"].keys() - generated.get(owner, {}).get("methods", {}).keys()),
                                "changed_methods": [name for name, method in parsed["methods"].items()
                                                    if name in generated.get(owner, {}).get("methods", {}) and
                                                    method["text"] != generated[owner]["methods"][name]["text"]]})
            write(work / "diff" / (Path(path).name + ".diff"), "".join(difflib.unified_diff(
                data.decode("utf-8").splitlines(True), replacement.decode("utf-8").splitlines(True),
                fromfile=path, tofile="全新生成/" + Path(path).name)))
        report.update({"dex_classes": sorted(dex_classes), "dex_type_references": sorted(all_types),
                       "javac_classes_removed_by_d8": sorted(set(class_names) - dex_classes),
                       "added_classes_vs_manifest": sorted(dex_classes - old.keys()),
                       "removed_classes_vs_manifest": sorted(old.keys() - dex_classes),
                       "old_closure": closure(old, abi, platform), "new_closure": closure(generated, abi, platform),
                       "differences": differences, "stub_in_dex": False,
                       "dex_system_annotations": sorted(all_types & DEX_SYSTEM_ANNOTATIONS),
                       "dex_unresolved_types": sorted(all_types - dex_classes - platform - DEX_SYSTEM_ANNOTATIONS - {PREFIX + "RoadTestReceiver;"}),
                       "new_logger_own_members": {owner: {"methods": sorted(item["methods"]), "fields": sorted(item["fields"])}
                                                  for owner, item in sorted(generated.items())}})
        host_logger_refs, host_logger_missing = [], []
        for owner, item in sorted(host_collection.items()):
            for target, member in sorted(item["member_references"]):
                if not target.startswith((PREFIX + "RoadTestLog", PREFIX + "SrLogStore")):
                    continue
                reference = {"from": owner, "target": target, "member": member}
                host_logger_refs.append(reference)
                definition = generated.get(target)
                if definition is None or member not in (definition["methods"] if "(" in member else definition["fields"]):
                    host_logger_missing.append(reference)
        report["host_to_logger_references"] = host_logger_refs
        report["unresolved_host_to_logger_members"] = host_logger_missing
        require(not host_logger_missing, "保存宿主引用的日志成员缺失")
        require(not report["new_closure"]["missing_logger_classes"] and
                not report["new_closure"]["unresolved_local_or_receiver_members"] and
                not report["new_closure"]["unresolved_external_classes"] and not report["dex_unresolved_types"],
                "新生成日志类引用闭包存在未解析项")
        for path, before in watched.items():
            require(path.read_bytes() == before, f"生成期间真实输入变化：{path}")
        verify_execution_protection(execution)
        report["inputs_unchanged"] = True
        report["status"] = "生成完成，类集合差异需人工审查；未集成、安装或出包"
    except Exception as error:
        report["status"] = "失败"
        report["error"] = str(error)
        raise
    finally:
        report["outputs"] = [{"path": str(path.relative_to(work)), "sha256": sha(path.read_bytes()), "size": path.stat().st_size}
                             for path in sorted(work.rglob("*")) if path.is_file()]
        write(work / "report.json", json.dumps(report, ensure_ascii=False, indent=2) + "\n")
    print(json.dumps({key: report[key] for key in ("status", "dex_classes", "added_classes_vs_manifest",
                                                  "removed_classes_vs_manifest", "differences", "driver_patch")},
                     ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError, KeyError) as error:
        print(f"停止：{error}", file=sys.stderr)
        sys.exit(2)
