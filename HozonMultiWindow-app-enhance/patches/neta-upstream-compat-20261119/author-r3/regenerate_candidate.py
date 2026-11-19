#!/usr/bin/env python3
"""Compile every non-logger Java source in isolation; --install writes only its generated classes.

Uses metadata/local-tools.json and the pinned tool hashes from regenerate_logging.
It never updates release-plan.json or approves its own output for a release.
"""
import argparse
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import zipfile

sys.dont_write_bytecode = True
sys.path.insert(0, 'E:\\muwindown\\HozonMultiWindow-app-enhance\\scripts')
from regenerate_logging import TOOL_HASHES, DEX_SYSTEM_ANNOTATIONS, dex_types, smali
from release_contract import ROOT, require, sha, located, read_json
from smali_static_checks import definition, check


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--install", action="store_true")
    parser.add_argument("--config", default="metadata/feature-generation.json")
    args = parser.parse_args()
    require(not sys.flags.optimize, "Do not run with -O")
    tools = read_json(ROOT / "metadata/local-tools.json")
    require(Path(sys.executable).resolve() == Path(tools["python"]).resolve(), "Use the fixed Python")
    cfg_path = located(args.config)
    cfg = read_json(cfg_path)
    require(cfg["schemaVersion"] == 1 and cfg["dexPartition"] == "smali_classes3" and cfg["minApi"] == 28,
            "Unsupported feature generation contract")
    jdk = Path(tools["jdk"])
    toolpaths = {name: jdk / ("bin/" + name + ".exe") for name in ("java", "javac", "javap")}
    toolpaths.update({"modules": jdk / "lib/modules", "release": jdk / "release", "ct.sym": jdk / "lib/ct.sym",
                      "android": Path(tools["androidJar"]),
                      "d8": Path(tools["sdk"]) / "build-tools" / tools["buildTools"] / "lib/d8.jar",
                      "apktool": located(tools["apktoolJar"])})
    for key, path in toolpaths.items():
        require(sha(path) == TOOL_HASHES[key], "Unapproved tool hash: " + str(path))
    src_root = Path('E:\\muwindown\\HozonMultiWindow-app-enhance\\patches\\neta-upstream-compat-20261119\\author-r3\\candidate\\target\\java')
    excluded = {"com/hozonauto/multiwindow/roadtest/RoadTestLog.java", "com/hozonauto/multiwindow/roadtest/SrLogStore.java"}
    sources = sorted(p for p in src_root.rglob("*.java") if p.relative_to(src_root).as_posix() not in excluded)
    require(sources, "No feature Java sources")
    prefixes = cfg["packagePrefixes"]
    require(prefixes and all(p.startswith("com/hozonauto/") and p.endswith("/") for p in prefixes), "Invalid package scope")
    require(all(any(p.relative_to(src_root).as_posix().startswith(prefix) for prefix in prefixes) for p in sources),
            "Java outside reviewed feature package scope")
    watched = {cfg_path: sha(cfg_path), ROOT / "metadata/local-tools.json": sha(ROOT / "metadata/local-tools.json")}
    for path in sources:
        watched[path] = sha(path)
    # Generated features may share a package with OEM hosts. Preserve only the
    # exact reviewed host inventory; a generated class family is never a host.
    preserved_hosts = cfg.get("preservedHostClasses", [])
    preserved_paths, preserved_owners = set(), set()
    source_owners = {"L" + p.relative_to(src_root).as_posix()[:-5] for p in sources}
    for item in preserved_hosts:
        path = located(item["path"])
        require(path.is_relative_to(ROOT / "target/decoded" / cfg["dexPartition"]), "Preserved host in wrong partition")
        owner = definition(path.read_bytes())["owner"]
        require(owner == item["class"] and any(owner.startswith("L" + p) for p in prefixes), "Preserved host owner/scope differs")
        require(not any(owner == p + ";" or owner.startswith(p + "$") for p in source_owners), "Generated class family cannot be preserved as OEM")
        require(item["path"] not in preserved_paths and owner not in preserved_owners, "Duplicate preserved host")
        require(sha(path) == item["sha256"], "Preserved host hash differs: " + item["path"])
        preserved_paths.add(item["path"])
        preserved_owners.add(owner)
        watched[path] = item["sha256"]
    work = Path(tempfile.mkdtemp(prefix="candidate-generation-", dir=Path('E:\\muwindown\\HozonMultiWindow-app-enhance\\patches\\neta-upstream-compat-20261119\\author-r3')))
    for name in ("classes", "src", "stub-src", "stub-classes", "empty-sourcepath", "dex", "driver", "smali", "logs", "tmp", "java-home", "cache", "home"):
        (work / name).mkdir()
    env = os.environ.copy()
    for key in ("JAVA_TOOL_OPTIONS", "_JAVA_OPTIONS", "JDK_JAVA_OPTIONS", "CLASSPATH"):
        env.pop(key, None)
    env.update({"TMP": str(work / "tmp"), "TEMP": str(work / "tmp"), "TMPDIR": str(work / "tmp"),
                "JAVA_TOOL_OPTIONS": "-Djava.io.tmpdir=" + str(work / "tmp") + " -Duser.home=" + str(work / "java-home") + " -XX:-UsePerfData",
                "PYTHONDONTWRITEBYTECODE": "1"})
    report = {"schema": "feature-generation-report-v1", "status": "failed", "work": work.relative_to(ROOT).as_posix(),
              "configuration": {"path": args.config, "sha256": sha(cfg_path)},
              "tools": {key: {"path": str(path), "sha256": sha(path)} for key, path in toolpaths.items()},
              "generatorScripts": {"scripts/" + name: sha(ROOT / "scripts" / name) for name in
                                   ("regenerate_features.py", "regenerate_logging.py", "smali_static_checks.py", "release_contract.py", "snapshot_log_methods.py")},
              "sources": [{"path": p.relative_to(ROOT).as_posix(), "sha256": sha(p)} for p in sources],
              "compileOnlyStubs": [], "hostContracts": [], "commands": [], "generated": [], "inputsUnchanged": False,
              "stubInDex": None, "installed": False, "preservedHostClasses": preserved_hosts,
              "boundary": "Static compilation/closure only; reflection contracts require host review and device behavior remains unverified."}
    def run(label, command):
        command = [str(x) for x in command]
        result = subprocess.run(command, cwd=work, env=env, capture_output=True)
        (work / "logs" / (label + ".stdout.txt")).write_bytes(result.stdout)
        (work / "logs" / (label + ".stderr.txt")).write_bytes(result.stderr)
        report["commands"].append({"label": label, "argv": command, "exitCode": result.returncode})
        require(result.returncode == 0, label + " failed; inspect " + str(work / "logs"))
        return result.stdout.decode("utf-8", errors="replace")
    javac = [toolpaths["javac"], "-encoding", "UTF-8", "--release", "8", "-proc:none", "-sourcepath", work / "empty-sourcepath"]
    java = [toolpaths["java"]]
    try:
        run("java-version", [toolpaths["java"], "-version"])
        run("javac-version", [toolpaths["javac"], "-version"])
        run("d8-version", [*java, "-cp", toolpaths["d8"], "com.android.tools.r8.D8", "--version"])
        # Stubs are explicit reviewed files; their members must exist in pinned host smali.
        stub_sources, contracts = [], {}
        for contract in cfg["compileOnlyStubs"]:
            stub = located(contract["path"])
            host = located(contract["hostPath"])
            require(sha(stub) == contract["sha256"] and sha(host) == contract["hostSha256"], "Stub/host hash mismatch")
            parsed = definition(host.read_bytes())
            require(parsed["owner"] == contract["class"], "Stub host owner mismatch")
            require(all(m in parsed["methods"] for m in contract["methods"]) and all(f in parsed["fields"] for f in contract["fields"]), "Stub ABI missing in host")
            contracts[parsed["owner"]] = parsed
            for p in (stub, host):
                watched[p] = sha(p)
            report["compileOnlyStubs"].append({"path": contract["path"], "sha256": contract["sha256"]})
            report["hostContracts"].append({"path": contract["hostPath"], "sha256": contract["hostSha256"], "class": parsed["owner"], "methods": contract["methods"], "fields": contract["fields"]})
            copied = work / "stub-src" / stub.name
            require(not copied.exists(), "Duplicate stub basename")
            shutil.copyfile(stub, copied)
            stub_sources.append(copied)
        if stub_sources:
            run("compile-stubs", [*javac, "-cp", toolpaths["android"], "-d", work / "stub-classes", *stub_sources])
        copied_sources = []
        for path in sources:
            copied = work / "src" / path.relative_to(src_root)
            copied.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(path, copied)
            copied_sources.append(copied)
        run("compile-features", [*javac, "-cp", os.pathsep.join(map(str, [toolpaths["android"], work / "stub-classes"])), "-d", work / "classes", *copied_sources])
        class_files = sorted((work / "classes").rglob("*.class"))
        class_names = {"L" + p.relative_to(work / "classes").as_posix()[:-6] + ";" for p in class_files}
        require(class_files and all(any(c.startswith("L" + prefix) for prefix in prefixes) for c in class_names), "Unexpected compiled class")
        report["classInputs"] = [{"path": p.relative_to(work).as_posix(), "sha256": sha(p)} for p in class_files]
        run("javap-features", [toolpaths["javap"], "-p", "-s", *[p.relative_to(work) for p in class_files]])
        run("d8", [*java, "-cp", toolpaths["d8"], "com.android.tools.r8.D8", "--min-api", str(cfg["minApi"]), "--lib", toolpaths["android"], "--classpath", work / "stub-classes", "--output", work / "dex", *[p.relative_to(work) for p in class_files]])
        driver = located(tools["toolRoot"] + "/scripts/RuntimeDex.java")
        watched[driver] = sha(driver)
        report["driver"] = {"path": driver.relative_to(ROOT).as_posix(), "sha256": sha(driver), "api": 28, "opcodes": "Opcodes(28,-1)", "baksmaliOptions": "defaults"}
        run("compile-driver", [*javac, "-cp", toolpaths["apktool"], "-d", work / "driver", driver])
        defined, referenced, parsed, output_files = set(), set(), {}, {}
        dexes = sorted((work / "dex").glob("*.dex"))
        require(dexes, "D8 produced no dex")
        report["dex"] = []
        for dex in dexes:
            owners, references = dex_types(dex)
            require(not defined & owners, "Duplicate DEX classes")
            defined.update(owners)
            referenced.update(references)
            output = work / "smali" / dex.stem
            run("disassemble-" + dex.stem, [*java, "-cp", os.pathsep.join(map(str, [toolpaths["apktool"], work / "driver"])), "RuntimeDex", dex, output])
            for path in sorted(output.rglob("*.smali")):
                item = definition(path.read_bytes())
                require(item["owner"] not in parsed, "Duplicate disassembled owner")
                parsed[item["owner"]] = item
                output_files[item["owner"]] = path
            report["dex"].append({"path": dex.relative_to(ROOT).as_posix(), "sha256": sha(dex), "classes": sorted(owners)})
        require(set(parsed) == defined and class_names <= defined, "javac/D8/disassembly class closure mismatch")
        require(all(any(c.startswith("L" + prefix) for prefix in prefixes) for c in defined), "D8 output outside feature scope")
        stub_classes = {"L" + p.relative_to(work / "stub-classes").as_posix()[:-6] + ";" for p in (work / "stub-classes").rglob("*.class")}
        require(not defined & stub_classes, "Compile-only stub leaked into DEX")
        report["stubInDex"] = False
        with zipfile.ZipFile(toolpaths["android"]) as archive:
            platform = {"L" + n[:-6] + ";" for n in archive.namelist() if n.endswith(".class")}
        unresolved = referenced - defined - platform - DEX_SYSTEM_ANNOTATIONS - contracts.keys()
        report["closure"] = {"referencedClasses": sorted(referenced), "unresolvedClasses": sorted(unresolved),
                             "hostAbiReferences": sorted(referenced & contracts.keys()),
                             "generatedAbi": {owner: {"methods": sorted(item["methods"]), "fields": sorted(item["fields"])} for owner, item in sorted(parsed.items())}}
        require(not unresolved, "Unresolved non-platform classes: " + str(sorted(unresolved)))
        report["staticChecks"] = check({**contracts, **parsed}, {owner: None for owner in parsed})
        require(not report["staticChecks"]["errors"], "Generated smali static check failed")
        report["dexClasses"] = sorted(defined)
        for owner, path in sorted(output_files.items()):
            destination = "target/decoded/" + cfg["dexPartition"] + "/" + owner[1:-1] + ".smali"
            report["generated"].append({"class": owner, "path": destination, "generatedPath": path.relative_to(ROOT).as_posix(), "sha256": sha(path)})
        require(all(sha(path) == expected for path, expected in watched.items()), "Inputs changed during generation")
        report["inputsUnchanged"] = True
        if args.install:
            destination_root = ROOT / "target/decoded" / cfg["dexPartition"]
            expected = {i["path"] for i in report["generated"]}
            existing = {p.relative_to(ROOT).as_posix() for prefix in prefixes for p in (destination_root / prefix).rglob("*.smali")}
            require(not expected & preserved_paths and not defined & preserved_owners, "Generated output collides with pinned OEM host")
            require(preserved_paths <= existing, "Pinned OEM host is missing")
            require(not existing - expected - preserved_paths, "Stale generated classes present; review/removal required: " + str(sorted(existing - expected - preserved_paths)))
            # Generation is not release authorization: installation never edits release-plan.
            for item in report["generated"]:
                destination = located(item["path"])
                destination.parent.mkdir(parents=True, exist_ok=True)
                temporary = destination.with_suffix(".smali.new")
                require(not temporary.exists(), "Install staging file already exists")
                with temporary.open("xb") as stream:
                    stream.write(located(item["generatedPath"]).read_bytes())
                os.replace(temporary, destination)
            report["installed"] = True
        report["status"] = "passed"
    except Exception as error:
        report["error"] = str(error)
        raise
    finally:
        report_path = work / "report.json"
        report_path.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(json.dumps({"report": report_path.relative_to(ROOT).as_posix(), "sha256": sha(report_path), "status": report["status"], "installed": report["installed"]}, ensure_ascii=False), flush=True)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError, KeyError) as error:
        print("Stopped: " + str(error), file=sys.stderr)
        sys.exit(2)
