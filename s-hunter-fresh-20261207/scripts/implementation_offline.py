"""Frozen, unsigned offline compilation. No signing, packaging identity, AEP, or devices.

prepare freezes exact argv/tool/input hashes; run executes that recipe after probes.
This is a compiler/static audit driver, not a unit-test runner.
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
import zipfile

ROOT = Path(__file__).resolve().parents[1]
SPEC_HASH = "556BD79AE7114056325B1CA1DB2DC6DAEDC996D661FDB8DD20981221179368FC"
APK = ROOT / "input/com.hozonauto.multiwindow-3.08.26.1810.f333e2a.P-30826.apk"
HELPER = Path("smali/com/hozonauto/adas/DrivingStatusHelper.smali")
LAYOUT = Path("res/layout/activity_main.xml")


def digest(path):
    with Path(path).open("rb") as source:
        return hashlib.file_digest(source, "sha256").hexdigest().upper()


def save(path, data):
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def patch_host(batch):
    """Exact method-context patch; never imports a historical host file."""
    for rel in [HELPER, LAYOUT]:
        original = ROOT / "reference/decoded" / rel
        target = ROOT / "target/decoded" / rel
        if target.read_bytes() != original.read_bytes():
            raise RuntimeError("target is not the accepted OEM baseline: " + str(rel))
        before = batch / "before" / rel
        before.parent.mkdir(parents=True, exist_ok=True)
        before.write_bytes(target.read_bytes())
    target = ROOT / "target/decoded" / HELPER
    data = target.read_bytes()
    old = b".method public updateNnpState(I)V\r\n    .locals 2\r\n"
    new = old + (b"\r\n    # Fresh display naming: raw input, before OEM normalization.\r\n"
                 b"    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->onNnpRaw(I)V\r\n")
    if data.count(old) != 1:
        raise RuntimeError("updateNnpState context count differs")
    target.write_bytes(data.replace(old, new, 1))
    data = target.read_bytes()
    old = b".method public updatePilotState(I)V\r\n    .locals 2\r\n"
    new = old + (b"\r\n    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->observePilotState(I)V\r\n")
    if data.count(old) != 1:
        raise RuntimeError("updatePilotState context count differs")
    target.write_bytes(data.replace(old, new, 1))
    target = ROOT / "target/decoded" / LAYOUT
    data = target.read_bytes()
    anchor = b'                    <com.hozonauto.widget.btn.ContainerButton android:gravity="center" android:layout_gravity="center|bottom"'
    if data.count(anchor) != 1:
        raise RuntimeError("fault card insertion context count differs")
    button = ('                    <view class="com.hozonauto.multiwindow.fresh.SrNaming$NamingButton" '
              'android:layout_gravity="top|end" android:layout_width="144.0dip" android:layout_height="56.0dip" '
              'android:layout_marginTop="32.0dip" android:layout_marginEnd="32.0dip" '
              'android:text="LCC" android:textSize="20.0sp" android:gravity="center" '
              'android:background="@drawable/neutral_color_background_surface_tertiary" '
              'android:textColor="@color/neutral_color_text_primary" '
              'android:clickable="true" android:focusable="true" />\r\n').encode("utf-8")
    target.write_bytes(data.replace(anchor, button + anchor, 1))


def prepare(batch):
    if batch.exists():
        raise RuntimeError("batch already exists; use a new batch, preserve old evidence")
    batch.mkdir(parents=True)
    if digest(ROOT / "specs/l-feature-adaptation/spec.md") != SPEC_HASH:
        raise RuntimeError("spec hash mismatch")
    patch_host(batch)
    java = Path("C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin/java.exe").resolve()
    javac = java.with_name("javac.exe")
    sdk = Path("C:/Users/W/AppData/Local/Android/Sdk")
    android = (sdk / "platforms/android-36/android.jar").resolve()
    d8 = (sdk / "build-tools/36.1.0/lib/d8.jar").resolve()
    apktool = ROOT / ".tools/apktool_2.12.1.jar"
    framework = ROOT / ".work/framework/1.apk"
    for name in ["classes", "dex", "generated", "host", "host-dex", "tmp"]:
        (batch / name).mkdir()
    # Only the changed OEM host is needed for the first targeted assembler pass.
    shutil.copy2(ROOT / "target/decoded" / HELPER, batch / "host/DrivingStatusHelper.smali")
    sources = sorted((ROOT / "src/java").rglob("*.java"))
    class_names = ["Diagnostic", "Diagnostic$Module", "Diagnostic$Feature", "Diagnostic$Event",
                   "Diagnostic$Result", "Diagnostic$Reason", "Diagnostic$Source", "SrNaming",
                   "SrNaming$Branch", "SrNaming$NamingButton", "SrNaming$1",
                   "MusicDiscovery", "MusicDiscovery$1", "MusicDiscovery$Availability", "MusicDiscovery$Snapshot"]
    classes = [batch / "classes/com/hozonauto/multiwindow/fresh" / (name + ".class") for name in class_names]
    commands = [
        {"name": "javac", "argv": [str(javac), "--release", "8", "-encoding", "UTF-8", "-Xlint:all",
            "-classpath", str(android), "-d", str(batch / "classes")] + [str(p) for p in sources]},
        {"name": "d8", "argv": [str(java), "-cp", str(d8), "com.android.tools.r8.D8", "--min-api", "28",
            "--lib", str(android), "--output", str(batch / "dex")] + [str(p) for p in classes]},
        {"name": "baksmali", "argv": [str(java), "-cp", str(apktool), "com.android.tools.smali.baksmali.Main",
            "d", "--api", "28", "-o", str(batch / "generated"), str(batch / "dex/classes.dex")]},
        {"name": "host-assemble", "argv": [str(java), "-cp", str(apktool), "com.android.tools.smali.smali.Main",
            "a", "--api", "28", "-o", str(batch / "host-dex/classes.dex"), str(batch / "host")]},
    ]
    inputs = [APK, ROOT / "specs/l-feature-adaptation/spec.md", framework,
              ROOT / "target/decoded" / HELPER, ROOT / "target/decoded" / LAYOUT] + sources
    tools = [Path(sys.executable).resolve(), java, javac, android, d8, apktool, Path(__file__).resolve()]
    freeze = {"batch": str(batch), "workRoot": str(ROOT), "cwd": str(ROOT),
              "purpose": "unsigned local compilation only; not an AEP or release",
              "tools": {str(p): digest(p) for p in tools},
              "inputs": {str(p): digest(p) for p in inputs}, "commands": commands,
              "environment": {key: str(batch / "tmp") for key in ["TEMP", "TMP", "TMPDIR"]},
              "workDir": str(batch), "lock": str(batch / "compile.lock"),
              "output": str(batch), "metadata": None, "signing": False, "unitTests": False}
    save(batch / "freeze.json", freeze)
    print("prepared", batch / "freeze.json")


def run(batch):
    freeze = json.loads((batch / "freeze.json").read_text(encoding="utf-8"))
    if freeze["workRoot"] != str(ROOT) or freeze["batch"] != str(batch):
        raise RuntimeError("freeze root mismatch")
    for category in ["tools", "inputs"]:
        for path, expected in freeze[category].items():
            if digest(path) != expected:
                raise RuntimeError("pin mismatch: " + path)
    env = os.environ.copy()
    env.update(freeze["environment"])
    for key in ["TEMP", "TMP", "TMPDIR"]:
        folder = Path(env[key])
        if not folder.is_dir():
            raise RuntimeError("missing temp: " + key)
        probe = folder / ("write-probe-" + str(os.getpid()))
        probe.write_bytes(b"writable")
        if probe.read_bytes() != b"writable":
            raise RuntimeError("temp readback mismatch")
        probe.unlink()
    # This driver's work-dir is the batch; the actual exclusive lock is batch/compile.lock.
    lock = Path(freeze["lock"])
    fd = os.open(lock, os.O_CREAT | os.O_EXCL | os.O_WRONLY)
    records = []
    try:
        os.write(fd, str(os.getpid()).encode("ascii"))
        for command in freeze["commands"]:
            name, argv = command["name"], command["argv"]
            # Native argv echo, not PowerShell string composition. All paths are single argv items.
            probe_argv = [sys.executable, "-c", "import sys,json;print(json.dumps(sys.argv[1:]))"] + argv
            probe = subprocess.run(probe_argv, cwd=freeze["cwd"], env=env, capture_output=True)
            (batch / (name + ".probe.raw.log")).write_bytes(probe.stdout + probe.stderr)
            if probe.returncode != 0 or json.loads(probe.stdout) != argv:
                raise RuntimeError("argv probe mismatch: " + name)
            started = time.time()
            with (batch / (name + ".stdout.raw.log")).open("wb") as out, (batch / (name + ".stderr.raw.log")).open("wb") as err:
                child = subprocess.run(argv, cwd=freeze["cwd"], env=env, stdout=out, stderr=err)
            record = {"name": name, "argv": argv, "probeExit": probe.returncode,
                      "childExit": child.returncode, "seconds": time.time() - started}
            records.append(record)
            save(batch / "native-exits.json", records)
            print(name, "childExit=", child.returncode, flush=True)
            if child.returncode != 0:
                return child.returncode
            if name == "javac":
                actual = sorted(str(p) for p in (batch / "classes").rglob("*.class"))
                planned = sorted(freeze["commands"][1]["argv"][10:])
                save(batch / "class-inventory.json", {"actual": actual, "d8Planned": planned})
                if actual != planned:
                    raise RuntimeError("D8 must consume every generated class, including inner classes")
        generated = batch / "generated/com/hozonauto/multiwindow/fresh"
        destination = ROOT / "target/decoded/smali_classes4/com/hozonauto/multiwindow/fresh"
        if destination.exists():
            raise RuntimeError("generated destination collision")
        destination.mkdir(parents=True)
        for file in generated.glob("*.smali"):
            shutil.copy2(file, destination / file.name)
        save(batch / "generated-files.json", {str(p.relative_to(ROOT)): digest(p) for p in destination.glob("*.smali")})
        return 0
    finally:
        os.close(fd)
        lock.unlink()
        save(batch / "driver-state.json", {"pid": os.getpid(), "lockReleased": True, "childrenRunning": False})


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("mode", choices=["prepare", "run"])
    parser.add_argument("--work-dir", required=True)
    args = parser.parse_args()
    batch = Path(args.work_dir).resolve()
    if not batch.is_relative_to(ROOT / ".work"):
        raise RuntimeError("work-dir outside authorized new-root staging")
    if args.mode == "prepare":
        prepare(batch)
    else:
        sys.exit(run(batch))
