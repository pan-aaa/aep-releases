"""Local unsigned compiler, with a separate immutable recipe for every dependency boundary.

prepare-java -> run; prepare-dex -> run; prepare-apk -> run.
Every run requires --work-dir pointing at the previously prepared recipe. No unit tests,
credentials, signing, AEP, release directories, or device operations are implemented.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1]
JAVA = Path("C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin/java.exe").resolve()
JAVAC = JAVA.with_name("javac.exe")
SDK = Path("C:/Users/W/AppData/Local/Android/Sdk")
ANDROID = SDK / "platforms/android-36/android.jar"
D8 = SDK / "build-tools/36.1.0/lib/d8.jar"
JAR = ROOT / ".tools/apktool_2.12.1.jar"
SPEC = ROOT / "specs/l-feature-adaptation/spec.md"
SPEC_HASH = "556BD79AE7114056325B1CA1DB2DC6DAEDC996D661FDB8DD20981221179368FC"


def sha(path):
    with Path(path).open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest().upper()


def save(path, data):
    Path(path).write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def tree(path):
    return {str(p.relative_to(path)): sha(p) for p in sorted(path.rglob("*")) if p.is_file()}


def prepare(batch, kind, prior):
    if sha(SPEC) != SPEC_HASH:
        raise RuntimeError("spec differs from accepted pin")
    if batch.exists():
        raise RuntimeError("batch/output collision")
    batch.mkdir(parents=True)
    (batch / "tmp").mkdir()
    commands, inputs = [], [SPEC]
    if kind == "java":
        (batch / "classes").mkdir()
        sources = sorted((ROOT / "src/java").rglob("*.java"))
        inputs += sources
        commands = [{"name": "javac", "argv": [str(JAVAC), "--release", "8", "-encoding", "UTF-8",
            "-Xlint:all", "-classpath", str(ANDROID), "-d", str(batch / "classes")] + [str(p) for p in sources]}]
    elif kind == "dex":
        if prior is None:
            raise RuntimeError("--prior java batch required")
        receipt = json.loads((prior / "result.json").read_text())
        if receipt["driverExit"] != 0 or receipt["kind"] != "java":
            raise RuntimeError("java batch not successful")
        classes = sorted((prior / "classes").rglob("*.class"))
        if tree(prior / "classes") != receipt["outputs"]:
            raise RuntimeError("compiled class pin mismatch")
        if not classes:
            raise RuntimeError("empty generated classes")
        for path, expected in receipt["inputs"].items():
            if sha(path) != expected:
                raise RuntimeError("source changed after javac: " + path)
        inputs += classes + [ROOT / "scripts/OfflineDex.java"]
        for folder in ["dex", "adapter", "generated"]:
            (batch / folder).mkdir()
        commands = [
            {"name": "d8", "argv": [str(JAVA), "-cp", str(D8), "com.android.tools.r8.D8", "--min-api", "28",
                "--lib", str(ANDROID), "--output", str(batch / "dex")] + [str(p) for p in classes]},
            {"name": "adapter-javac", "argv": [str(JAVAC), "--release", "8", "-classpath", str(JAR),
                "-d", str(batch / "adapter"), str(ROOT / "scripts/OfflineDex.java")]},
            {"name": "baksmali-api", "argv": [str(JAVA), "-cp", str(batch / "adapter") + ";" + str(JAR),
                "OfflineDex", str(batch / "dex/classes.dex"), str(batch / "generated")]},
        ]
    elif kind == "apk":
        # The product maintenance tree stays untouched by apktool's build/cache writes.
        target = ROOT / "target/decoded"
        target_tree = tree(target)
        save(batch / "target-tree.json", target_tree)
        shutil.copytree(target, batch / "decoded")
        if tree(batch / "decoded") != target_tree:
            raise RuntimeError("staging copy differs from frozen target")
        inputs += [batch / "decoded" / path for path in target_tree]
        inputs += [ROOT / ".work/framework/1.apk"]
        commands = [{"name": "apktool-unsigned", "argv": [str(JAVA), "-jar", str(JAR), "b",
            str(batch / "decoded"), "-p", str(ROOT / ".work/framework"), "-o", str(batch / "unsigned.apk"), "-j", "2"]}]
    freeze = {"kind": kind, "root": str(ROOT), "batch": str(batch), "cwd": str(ROOT),
        "prior": str(prior) if prior else None, "commands": commands,
        "tools": {str(p): sha(p) for p in [Path(sys.executable).resolve(), JAVA, JAVAC, ANDROID, D8, JAR, Path(__file__).resolve()]},
        "inputs": {str(p): sha(p) for p in inputs},
        "environment": {key: str(batch / "tmp") for key in ["TEMP", "TMP", "TMPDIR"]},
        "lock": str(batch / "compile.lock"), "signed": False, "metadata": None, "unitTests": False}
    save(batch / "freeze.json", freeze)
    print("prepared", kind, batch / "freeze.json", flush=True)


def run(batch):
    freeze = json.loads((batch / "freeze.json").read_text(encoding="utf-8"))
    if freeze["root"] != str(ROOT) or freeze["batch"] != str(batch):
        raise RuntimeError("freeze boundary mismatch")
    for category in ["tools", "inputs"]:
        for path, expected in freeze[category].items():
            if sha(path) != expected:
                raise RuntimeError("pin mismatch: " + path)
    env = os.environ.copy()
    env.update(freeze["environment"])
    for key, value in freeze["environment"].items():
        folder = Path(value)
        if not folder.is_dir():
            raise RuntimeError("missing " + key)
        probe = folder / ("writable-" + str(os.getpid()))
        probe.write_bytes(b"probe")
        if probe.read_bytes() != b"probe":
            raise RuntimeError("temp not writable")
        probe.unlink()
    lock = Path(freeze["lock"])
    handle = os.open(lock, os.O_EXCL | os.O_CREAT | os.O_WRONLY)
    result = {"kind": freeze["kind"], "driverExit": 1, "commands": [], "inputs": freeze["inputs"], "lockReleased": False}
    try:
        os.write(handle, str(os.getpid()).encode("ascii"))
        for command in freeze["commands"]:
            name, argv = command["name"], command["argv"]
            probe = subprocess.run([sys.executable, "-c", "import sys,json;print(json.dumps(sys.argv[1:]))"] + argv,
                cwd=freeze["cwd"], env=env, capture_output=True)
            (batch / (name + ".probe.raw.log")).write_bytes(probe.stdout + probe.stderr)
            if probe.returncode != 0 or json.loads(probe.stdout) != argv:
                raise RuntimeError("native argv probe mismatch")
            started = time.time()
            with (batch / (name + ".stdout.raw.log")).open("wb") as stdout, (batch / (name + ".stderr.raw.log")).open("wb") as stderr:
                child = subprocess.run(argv, cwd=freeze["cwd"], env=env, stdout=stdout, stderr=stderr)
            result["commands"].append({"name": name, "argv": argv, "probeExit": probe.returncode,
                "childExit": child.returncode, "seconds": time.time() - started})
            save(batch / "result.json", result)
            print(name, "nativeExit=" + str(child.returncode), flush=True)
            if child.returncode != 0:
                result["driverExit"] = child.returncode
                return child.returncode
        if freeze["kind"] == "java":
            result["outputs"] = tree(batch / "classes")
        elif freeze["kind"] == "dex":
            generated = batch / "generated/com/hozonauto/multiwindow/fresh"
            actual = sorted(p.name for p in generated.glob("*.smali"))
            class_names = sorted(Path(path).stem + ".smali" for path in freeze["inputs"] if path.endswith(".class"))
            if actual != class_names:
                raise RuntimeError("all compiled classes must be disassembled exactly once")
            destination = ROOT / "target/decoded/smali_classes4/com/hozonauto/multiwindow/fresh"
            previous = ROOT / ".work/implementation-20261208-r1-baksmali/generated-files.json"
            old = json.loads(previous.read_text(encoding="utf-8"))
            existing = {str(p.relative_to(ROOT)): sha(p) for p in destination.glob("*.smali")}
            if existing != old:
                raise RuntimeError("generated target changed outside this writer")
            for path in old:
                if Path(path).name not in actual:
                    raise RuntimeError("obsolete generated class requires explicit removal review")
            for file in generated.glob("*.smali"):
                shutil.copy2(file, destination / file.name)
            result["outputs"] = {str(p.relative_to(ROOT)): sha(p) for p in destination.glob("*.smali")}
            save(batch / "generated-files.json", result["outputs"])
        else:
            result["outputs"] = {"unsigned.apk": sha(batch / "unsigned.apk")}
        result["driverExit"] = 0
        return 0
    finally:
        os.close(handle)
        lock.unlink()
        result["lockReleased"] = True
        result["childrenRunning"] = False
        save(batch / "result.json", result)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("mode", choices=["prepare-java", "prepare-dex", "prepare-apk", "run"])
    parser.add_argument("--work-dir", required=True)
    parser.add_argument("--prior")
    args = parser.parse_args()
    batch = Path(args.work_dir).resolve()
    if not batch.is_relative_to(ROOT / ".work"):
        raise RuntimeError("work-dir outside new-root ASCII staging")
    if args.mode == "run":
        sys.exit(run(batch))
    prepare(batch, args.mode.removeprefix("prepare-"), Path(args.prior).resolve() if args.prior else None)
