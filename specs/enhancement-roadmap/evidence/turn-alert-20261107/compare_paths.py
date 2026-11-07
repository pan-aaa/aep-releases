"""Read-only APK comparison for the turn/side-view/alert investigation.

Run with the project's fixed Python. Writes fresh disassembly only under .work
and comparison evidence beside this script; never invokes device or app code.
"""
import difflib
import hashlib
import json
import os
import sys
import zipfile
from datetime import datetime
from pathlib import Path
from types import SimpleNamespace


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3] / "HozonMultiWindow-app-enhance"
CONFIG = json.loads((ROOT / "metadata/local-tools.json").read_text(encoding="utf-8"))
assert not sys.flags.optimize
assert Path(sys.executable).resolve() == Path(CONFIG["python"]).resolve()
sys.dont_write_bytecode = True
sys.path[:0] = [str(ROOT / "scripts"), str(ROOT / CONFIG["toolRoot"] / "scripts")]
from aep_runtime import DexTools, canonical_smali
from release_contract import canonical_class, load_normalizer
from snapshot_log_methods import parse_methods

BASELINE = json.loads((ROOT / "metadata/build-baseline.json").read_text(encoding="utf-8"))
NORMALIZE = load_normalizer(BASELINE, canonical_smali)
STAMP = datetime.now().astimezone().strftime("%Y%m%dT%H%M%S%f")
WORK = ROOT / ".work" / ("turn-alert-" + STAMP)
WORK.mkdir()
# The bundled Java helper contains UTF-8 source. Match the release entry's
# encoding instead of relying on the Windows console code page.
os.environ["JAVA_TOOL_OPTIONS"] = os.environ.get("JAVA_TOOL_OPTIONS", "") + " -Dfile.encoding=UTF-8"
TOOLS = DexTools(SimpleNamespace(
    java=Path(CONFIG["jdk"]) / "bin/java.exe",
    javac=Path(CONFIG["jdk"]) / "bin/javac.exe",
    apktool_jar=ROOT / CONFIG["apktoolJar"],
), WORK)
APKS = {
    "oem": (ROOT / "input/original.apk", "28f517575a421f21753a8f26acd103cbffd86be9dc2fa1b2b9d038aa8e3e3811"),
    "v203": (ROOT / "out/multiwindow-05.33.33-20261106-185723972.apk", "2122a71fc593939a59c12016e7bae66917c91b78cb3f138f1796a81f77f65aac"),
    "v206": (ROOT / "out/multiwindow-05.33.33-20261107-132746239.apk", "e453b1e25f8ea1695b6e6111a958185be16dfa7787bb2f7ad2c7921ab1af89a0"),
    "v207": (Path("E:/muwindown-builds/native-lyrics-historical-20261107/out/multiwindow-05.33.33-20261107-165913849.apk"), "55029b943dfa4938ac5ea701f2b29a5d10d71116b74055c0f148df09097a8dab"),
}
SCOPE = {
    "classes2": [
        "com/hozonauto/libs/carmanager/CarServiceHelper",
        "com/hozonauto/libs/carmanager/CarServiceHelper$1",
        "com/hozonauto/libs/carmanager/CarServiceHelper$2",
        "com/hozonauto/libs/carmanager/CarServiceHelper$3",
        "com/hozonauto/libs/carmanager/CarServiceHelper$4",
        "com/hozonauto/commonbase/carservice/connect/CarServiceConnection",
        "com/hozonauto/commonbase/carservice/connect/CarServiceConnection$1",
        "com/hozonauto/multiwindow/MainActivity",
        "com/hozonauto/multiwindow/MainActivity$6",
        "com/hozonauto/multiwindow/MainActivity$10",
        "com/hozonauto/multiwindow/manager/WidgetButtonManager",
        "com/hozonauto/multiwindow/map/nav/fault/FullScreenManager",
        "com/hozonauto/multiwindow/map/nav/fault/FullScreenManager$2",
        "com/hozonauto/multiwindow/map/nav/fault/FullScreenManager$6",
        "com/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager",
        "com/hozonauto/multiwindow/map/nav/view/CardScrollLayout",
        "com/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout",
        "com/hozonauto/bridge/bean/manager/MultiWindowDataManager",
        "com/hozonauto/bridge/bean/manager/MultiWindowDataManager$2",
    ],
    "classes3": [
        "com/hozonauto/sr/util/SrUnityHelper",
        "com/hozonauto/sr/util/SrUnityHelper$1",
        "com/hozonauto/sr/util/SrCardSwitcher",
        "com/hozonauto/sr/util/LooperUnityThread",
        "com/hozonauto/sr/util/LooperUnityThread$1",
        "com/hozonauto/sr/view/LeftCardWarnViewHelper",
        "com/hozonauto/sr/view/UnityViewHelper",
    ],
}
sha = lambda data: hashlib.sha256(data).hexdigest()
report = {"at": datetime.now().astimezone().isoformat(), "work": str(WORK),
          "scope": SCOPE, "tools": TOOLS.report(), "apks": {}, "classes": [],
          "boundary": "Static method comparison only; no device access, unit tests, ART execution or consumer/render verification."}
roots = {}
for name, (apk, expected) in APKS.items():
    digest = sha(apk.read_bytes())
    assert digest == expected, (name, digest)
    destination = WORK / name
    destination.mkdir()
    record = {"path": str(apk), "sha256": digest, "size": apk.stat().st_size, "dex": []}
    with zipfile.ZipFile(apk) as archive:
        for dex in SCOPE:
            data = archive.read(dex + ".dex")
            path = destination / (dex + ".dex")
            path.write_bytes(data)
            count = TOOLS.disassemble(path, destination / dex)
            record["dex"].append({"name": dex + ".dex", "sha256": sha(data), "classes": count})
    roots[name] = destination
    report["apks"][name] = record
    print("disassembled", name, flush=True)
roots["target"] = ROOT / "target/decoded"
roots["old_ref"] = ROOT / ".work/ref-decoded"
diffs = []
method_total = 0
for dex, owners in SCOPE.items():
    for owner in owners:
        item = {"owner": "L" + owner + ";", "dex": dex, "versions": {}, "comparisons": {}}
        values = {}
        raw_methods = {}
        for version, root in roots.items():
            folder = ("smali_" + dex) if version in ("target", "old_ref") else dex
            path = root / folder / (owner + ".smali")
            data = path.read_bytes()
            values[version] = canonical_class(data, NORMALIZE, canonical_smali)
            _, methods = parse_methods(data)
            raw_methods[version] = methods
            item["versions"][version] = {"path": str(path), "sha256": sha(data), "methodCount": len(methods)}
        method_total += len(raw_methods["target"])
        for before, after in (("oem", "old_ref"), ("oem", "v203"), ("v203", "v206"), ("v206", "v207"), ("v206", "target")):
            a, b = values[before], values[after]
            changed = [signature for signature in sorted(a[2].keys() | b[2].keys()) if a[2].get(signature) != b[2].get(signature)]
            item["comparisons"][before + "_to_" + after] = {"equal": a == b, "outsideMethodsEqual": a[1] == b[1], "changedMethods": changed}
            for signature in changed:
                old = raw_methods[before].get(signature, {}).get("text", "")
                new = raw_methods[after].get(signature, {}).get("text", "")
                diffs.extend(difflib.unified_diff(old.splitlines(keepends=True), new.splitlines(keepends=True),
                    fromfile=before + "/" + owner + "->" + signature, tofile=after + "/" + owner + "->" + signature))
        report["classes"].append(item)
report["classCount"] = len(report["classes"])
report["targetMethodCount"] = method_total
report["summary"] = {}
for pair in report["classes"][0]["comparisons"]:
    report["summary"][pair] = {
        "changedClasses": [i["owner"] for i in report["classes"] if not i["comparisons"][pair]["equal"]],
        "changedMethods": sum(len(i["comparisons"][pair]["changedMethods"]) for i in report["classes"]),
    }
(HERE / "method-differences.diff").write_text("".join(diffs), encoding="utf-8", newline="")
report["diffSha256"] = sha((HERE / "method-differences.diff").read_bytes())
report["scriptSha256"] = sha(Path(__file__).read_bytes())
(HERE / "comparison.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print(json.dumps({"classes": report["classCount"], "targetMethods": method_total, "summary": report["summary"]}, ensure_ascii=False), flush=True)
