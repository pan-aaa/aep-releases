import argparse
from datetime import datetime
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time
import zipfile


ROOT = Path(__file__).resolve().parents[3]
WORK = ROOT / ".work/music-card-1210/route-a-package-r1"
OUTPUT = ROOT / "out/1.0.0/sr-route-a-test"
SKILL = Path("C:/Users/W/.agents/skills/app-enhance")
PYTHON = Path("C:/Users/W/scoop/apps/python/3.11.9/python.exe")
JAVA = Path("C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin/java.exe")
JAVAC = JAVA.with_name("javac.exe")
BUILD_TOOLS = Path("C:/Users/W/AppData/Local/Android/Sdk/build-tools/36.1.0")
ANDROID = Path("C:/Users/W/AppData/Local/Android/Sdk/platforms/android-36/android.jar")
APKTOOL = ROOT / ".tools/apktool_2.12.1.jar"
ORIGINAL = ROOT / "input/com.hozonauto.multiwindow-3.08.26.1810.f333e2a.P-30826.apk"
TARGET = ROOT / "target/decoded"
BASE_METADATA = ROOT / "metadata/aep.json"
AUTHOR_ROOT = Path("E:/muwindown/HozonMultiWindow-app-enhance/.local/aep")
AUTHOR_KEY = AUTHOR_ROOT / "author-private.pem"
AUTHOR_PROFILE = AUTHOR_ROOT / "author-profile.json"
SIGNING_KEY = ROOT / ".local/app-enhance-signing.keystore"
PLATFORM_CONFIG = SKILL / "assets/platform-config.json"
RUNTIME_ENTRY = "Lcom/hozonauto/commonbase/base/BaseApplication;->attachBaseContext(Landroid/content/Context;)V"
BUILD_SCRIPT = SKILL / "scripts/build_aep.py"


def digest(path):
    with Path(path).open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest().upper()


def tree(path):
    return {p.relative_to(path).as_posix(): digest(p) for p in sorted(path.rglob("*")) if p.is_file()}


def write_json(path, value):
    Path(path).write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def runtime_files():
    config = json.loads(PLATFORM_CONFIG.read_text(encoding="utf-8"))
    platform_public = PLATFORM_CONFIG.parent / config["publicKeyFile"]
    runtime_root = SKILL / "assets/runtime"
    return platform_public, runtime_root


def prepare():
    if (WORK / "package-freeze.json").exists() or (WORK / "decoded").exists():
        raise RuntimeError("route-A package staging already exists; retain and use a new attempt")
    if OUTPUT.exists():
        raise RuntimeError("route-A output collision")
    required = [PYTHON, JAVA, JAVAC, APKTOOL, ORIGINAL, BASE_METADATA, AUTHOR_KEY,
                AUTHOR_PROFILE, SIGNING_KEY, PLATFORM_CONFIG, BUILD_SCRIPT,
                SKILL / "scripts/install_runtime.py", SKILL / "scripts/sign_apk.py",
                SKILL / "scripts/check_apk.py", SKILL / "scripts/aep.py",
                BUILD_TOOLS / "aapt.exe", BUILD_TOOLS / "apksigner.bat",
                BUILD_TOOLS / "zipalign.exe", ANDROID, WORK.parent / "route-a-r1/route_a_contract.py",
                WORK.parent / "route-a-r1/java-r3/result.json",
                WORK.parent / "route-a-r1/dex-r2/result.json"]
    missing = [str(path) for path in required if not path.is_file()]
    if missing:
        raise RuntimeError("missing frozen input: " + ", ".join(missing))
    if not TARGET.is_dir() or not (TARGET / "apktool.yml").is_file():
        raise RuntimeError("current decoded target is incomplete")
    platform_public, runtime_root = runtime_files()
    if not platform_public.is_file():
        raise RuntimeError("platform public key is missing")
    lock_path = WORK / "aep-build.lock"
    if lock_path.exists():
        raise RuntimeError("package lock path already exists before this attempt")

    source_tree = tree(TARGET)
    excluded = {}
    for relative_root in (Path("smali_classes4/androidx"), Path("smali_classes4/com/google")):
        absolute_root = TARGET / relative_root
        if not absolute_root.is_dir():
            raise RuntimeError("expected old dependency namespace is missing: " + str(relative_root))
        for path in sorted(absolute_root.rglob("*")):
            if path.is_file():
                excluded[path.relative_to(TARGET).as_posix()] = digest(path)

    def ignore(directory, names):
        relative = Path(directory).relative_to(TARGET)
        ignored = set()
        if relative == Path("smali_classes4"):
            ignored.add("androidx")
        if relative == Path("smali_classes4/com"):
            ignored.add("google")
        return ignored

    staged = WORK / "decoded"
    shutil.copytree(TARGET, staged, ignore=ignore)
    staged_tree = tree(staged)
    expected_tree = dict(source_tree)
    for relative in excluded:
        expected_tree.pop(relative)
    if staged_tree != expected_tree:
        raise RuntimeError("staging differs from frozen target beyond reviewed namespace exclusions")

    framework_source = ROOT / ".work/framework"
    if not (framework_source / "1.apk").is_file():
        raise RuntimeError("frozen apktool framework/1.apk missing")
    shutil.copytree(framework_source, WORK / "framework")
    temp = WORK / "tmp"
    temp.mkdir()
    for variable in ("TEMP", "TMP", "TMPDIR"):
        probe = temp / (variable.lower() + ".probe")
        probe.write_bytes(b"route-a-temp")
        if probe.read_bytes() != b"route-a-temp":
            raise RuntimeError("temporary path readback failed: " + variable)
        probe.unlink()

    metadata = json.loads(BASE_METADATA.read_text(encoding="utf-8"))
    metadata["activationMode"] = "none"
    metadata["description"] = "Route A trial: uses the existing OEM media chain only; no Media3 or Guava control path. For this parked-vehicle test build, not a production acceptance claim."
    metadata["offlineAepLabel"]["productVersion"] = "Route-A-r1-test"
    metadata_path = WORK / "route-a-metadata.json"
    write_json(metadata_path, metadata)

    now = datetime.now().astimezone()
    build_time = now.strftime("%Y-%m-%d %H:%M:%S")
    build_id = "s-hunter-route-a-r1-" + now.strftime("%Y%m%d-%H%M%S")
    if (OUTPUT / (build_id + ".apk")).exists():
        raise RuntimeError("build ID collision")
    argv = [str(PYTHON), str(BUILD_SCRIPT),
            "--decoded", str(staged),
            "--original-apk", str(ORIGINAL),
            "--metadata", str(metadata_path),
            "--build-id", build_id,
            "--target", "s-hunter-fresh-r1",
            "--activation-mode", "none",
            "--runtime-entry", RUNTIME_ENTRY,
            "--smali-dir", "smali_classes2",
            "--abi", "arm64-v8a",
            "--apktool-jar", str(APKTOOL),
            "--output-dir", str(OUTPUT),
            "--work-dir", str(WORK),
            "--author-key", str(AUTHOR_KEY),
            "--author-profile", str(AUTHOR_PROFILE),
            "--platform-config", str(PLATFORM_CONFIG),
            "--enhancement-id", "com.hozonauto.multiwindow.s-shootingbrake",
            "--java", str(JAVA),
            "--javac", str(JAVAC),
            "--apksigner", str(BUILD_TOOLS / "apksigner.bat"),
            "--aapt", str(BUILD_TOOLS / "aapt.exe"),
            "--zipalign", str(BUILD_TOOLS / "zipalign.exe"),
            "--build-time", build_time]
    pinned_paths = [PYTHON, JAVA, JAVAC, BUILD_TOOLS / "aapt.exe", BUILD_TOOLS / "apksigner.bat",
                    BUILD_TOOLS / "zipalign.exe", ANDROID, APKTOOL, BUILD_SCRIPT,
                    SKILL / "scripts/install_runtime.py", SKILL / "scripts/sign_apk.py",
                    SKILL / "scripts/check_apk.py", SKILL / "scripts/aep.py",
                    SKILL / "scripts/aep_runtime.py", PLATFORM_CONFIG, platform_public,
                    ORIGINAL, BASE_METADATA, metadata_path, ROOT / ".work/framework/1.apk",
                    WORK / "framework/1.apk", WORK.parent / "route-a-r1/route_a_contract.py",
                    WORK.parent / "route-a-r1/java-r3/result.json",
                    WORK.parent / "route-a-r1/dex-r2/result.json"]
    pins = {str(path): digest(path) for path in pinned_paths}
    for path in sorted((runtime_root / "lib").rglob("*")):
        if path.is_file():
            pins[str(path)] = digest(path)
    runtime_smali = runtime_root / "smali/com/netamade/aep/RuntimeInjector.smali"
    if not runtime_smali.is_file():
        raise RuntimeError("runtime smali source missing")
    pins[str(runtime_smali)] = digest(runtime_smali)
    signer_identity = {
        "authorKeyPath": str(AUTHOR_KEY),
        "authorKeyPresent": AUTHOR_KEY.is_file(),
        "authorProfilePath": str(AUTHOR_PROFILE),
        "authorProfileSha256": digest(AUTHOR_PROFILE),
        "signingKeystorePath": str(SIGNING_KEY),
        "signingKeystorePresent": SIGNING_KEY.is_file(),
        "privateKeyContentRecorded": False,
        "keystoreContentRecorded": False,
    }
    freeze = {
        "kind": "route-a-apk-aep-test",
        "root": str(ROOT),
        "workDir": str(WORK),
        "outputDir": str(OUTPUT),
        "stagedDecoded": str(staged),
        "createdAtLocal": now.isoformat(),
        "buildId": build_id,
        "buildTime": build_time,
        "target": "s-hunter-fresh-r1",
        "activationMode": "none",
        "runtimeEntry": RUNTIME_ENTRY,
        "runtimeSmaliDir": "smali_classes2",
        "abi": "arm64-v8a",
        "sourceTargetTreeSha256": hashlib.sha256(json.dumps(source_tree, sort_keys=True).encode("utf-8")).hexdigest().upper(),
        "stagedDecodedTreeSha256": hashlib.sha256(json.dumps(staged_tree, sort_keys=True).encode("utf-8")).hexdigest().upper(),
        "sourceFileCount": len(source_tree),
        "stagedFileCount": len(staged_tree),
        "excludedOldDependencyFiles": excluded,
        "excludedFileCount": len(excluded),
        "sourceTargetTreeFile": str(WORK / "source-target-tree.json"),
        "stagedDecodedTreeFile": str(WORK / "staged-decoded-tree.json"),
        "pinnedFiles": pins,
        "confidentialSigningInputs": signer_identity,
        "environment": {key: str(temp) for key in ("TEMP", "TMP", "TMPDIR")},
        "lockPath": str(lock_path),
        "argv": argv,
        "argvCount": len(argv),
        "priorRouteA": {
            "javaDriverExit": 0,
            "dexDriverExit": 0,
            "javaClasses": 57,
            "dexGeneratedFiles": 57,
            "generatedTargetReadbackMatched": True,
            "musicSourcesContainNoMedia3OrGuavaImports": True,
        },
        "productTargetModified": False,
        "outputDirectoryCreated": False,
        "deviceOperations": False,
        "published": False,
    }
    write_json(WORK / "source-target-tree.json", source_tree)
    write_json(WORK / "staged-decoded-tree.json", staged_tree)
    write_json(WORK / "route-a-excluded-dependency-files.json", excluded)
    write_json(WORK / "package-freeze.json", freeze)
    print(json.dumps({"prepared": True, "buildId": build_id, "buildTime": build_time,
                      "argvCount": len(argv), "sourceFiles": len(source_tree),
                      "stagedFiles": len(staged_tree), "excludedDependencyFiles": len(excluded),
                      "freeze": str(WORK / "package-freeze.json"),
                      "freezeSha256": digest(WORK / "package-freeze.json")}, ensure_ascii=False, indent=2))


def run():
    freeze_path = WORK / "package-freeze.json"
    freeze = json.loads(freeze_path.read_text(encoding="utf-8"))
    if freeze["root"] != str(ROOT) or freeze["workDir"] != str(WORK):
        raise RuntimeError("route-A package root/workdir mismatch")
    if OUTPUT.exists():
        raise RuntimeError("output path appeared after freeze")
    if Path(freeze["lockPath"]).exists():
        raise RuntimeError("build lock exists before execution")
    for path, expected in freeze["pinnedFiles"].items():
        if digest(path) != expected:
            raise RuntimeError("frozen input/tool mismatch: " + path)
    staged = Path(freeze["stagedDecoded"])
    actual_tree = tree(staged)
    if actual_tree != json.loads(Path(freeze["stagedDecodedTreeFile"]).read_text(encoding="utf-8")):
        raise RuntimeError("staged decoded tree changed after freeze")
    for relative, expected in freeze["excludedOldDependencyFiles"].items():
        source_path = TARGET / Path(relative)
        if digest(source_path) != expected:
            raise RuntimeError("reviewed exclusion source changed: " + relative)
        if (staged / Path(relative)).exists():
            raise RuntimeError("excluded dependency leaked into staged target: " + relative)
    if Path(freeze["confidentialSigningInputs"]["authorKeyPath"]).is_file() is not True:
        raise RuntimeError("author credential path is unavailable")
    if Path(freeze["confidentialSigningInputs"]["signingKeystorePath"]).is_file() is not True:
        raise RuntimeError("APK signing keystore path is unavailable")
    env = os.environ.copy()
    env.update(freeze["environment"])
    for name, value in freeze["environment"].items():
        folder = Path(value)
        if not folder.is_dir():
            raise RuntimeError("missing temporary folder: " + name)
        probe_file = folder / (name.lower() + ".run-probe")
        probe_file.write_bytes(b"route-a-build-probe")
        if probe_file.read_bytes() != b"route-a-build-probe":
            raise RuntimeError("temporary readback failed: " + name)
        probe_file.unlink()
    argv = freeze["argv"]
    echo = subprocess.run([str(PYTHON), "-c", "import json,sys;print(json.dumps(sys.argv[1:]))"] + argv,
                          cwd=ROOT, env=env, capture_output=True)
    (WORK / "builder-argv-probe.stdout.raw.log").write_bytes(echo.stdout)
    (WORK / "builder-argv-probe.stderr.raw.log").write_bytes(echo.stderr)
    try:
        observed = json.loads(echo.stdout.decode("utf-8"))
    except Exception:
        observed = None
    probe_record = {"probeExit": echo.returncode, "expectedArgv": argv,
                    "observedArgv": observed, "expectedCount": len(argv),
                    "observedCount": len(observed) if isinstance(observed, list) else None,
                    "exactMatch": echo.returncode == 0 and observed == argv}
    write_json(WORK / "builder-argv-probe.json", probe_record)
    if not probe_record["exactMatch"]:
        write_json(WORK / "builder-run-receipt.json", {"started": False, **probe_record})
        raise RuntimeError("builder argv probe mismatch; build not started")
    started = time.time()
    with (WORK / "package-builder.stdout.raw.log").open("wb") as stdout, \
            (WORK / "package-builder.stderr.raw.log").open("wb") as stderr:
        child = subprocess.run(argv, cwd=ROOT, env=env, stdout=stdout, stderr=stderr)
    receipt = {"started": True, "builderExit": child.returncode,
               "wrapperExit": child.returncode, "argvProbeExit": echo.returncode,
               "argvMatched": True, "seconds": time.time() - started,
               "buildId": freeze["buildId"], "outputDirectory": str(OUTPUT),
               "outputFiles": []}
    if OUTPUT.exists():
        receipt["outputFiles"] = [{"path": str(path), "size": path.stat().st_size,
                                   "sha256": digest(path)}
                                  for path in sorted(OUTPUT.iterdir()) if path.is_file()]
    write_json(WORK / "builder-run-receipt.json", receipt)
    print(json.dumps(receipt, ensure_ascii=False, indent=2))
    return child.returncode


parser = argparse.ArgumentParser()
parser.add_argument("mode", choices=["prepare", "run"])
arguments = parser.parse_args()
if arguments.mode == "prepare":
    prepare()
else:
    sys.exit(run())
