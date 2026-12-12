"""Preserve successful javac/D8; adapt the proven stripped library API, no CLI guessing."""
import importlib.util
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
prior = ROOT / ".work/implementation-20261208-r1-recovery"
batch = ROOT / ".work/implementation-20261208-r1-baksmali"
spec = importlib.util.spec_from_file_location("offline", ROOT / "scripts/implementation_offline.py")
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)

if __name__ == "__main__":
    if len(sys.argv) != 2 or sys.argv[1] not in ["prepare", "run"]:
        raise RuntimeError("use prepare or run")
    if sys.argv[1] == "run":
        sys.exit(module.run(batch))
    if batch.exists():
        raise RuntimeError("batch collision")
    old = json.loads((prior / "freeze.json").read_text(encoding="utf-8"))
    exits = json.loads((prior / "native-exits.json").read_text())
    if exits[0]["name"] != "d8" or exits[0]["childExit"] != 0 or exits[1]["childExit"] != 1:
        raise RuntimeError("unexpected previous state")
    batch.mkdir()
    for name in ["adapter", "generated", "tmp"]:
        (batch / name).mkdir()
    java = Path("C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin/java.exe").resolve()
    javac = java.with_name("javac.exe")
    jar = ROOT / ".tools/apktool_2.12.1.jar"
    source = ROOT / "scripts/OfflineDex.java"
    dex = prior / "dex/classes.dex"
    old["batch"] = old["workDir"] = old["output"] = str(batch)
    old["lock"] = str(batch / "compile.lock")
    old["environment"] = {key: str(batch / "tmp") for key in ["TEMP", "TMP", "TMPDIR"]}
    old["inputs"][str(dex)] = module.digest(dex)
    old["inputs"][str(source)] = module.digest(source)
    old["tools"][str(Path(__file__).resolve())] = module.digest(__file__)
    old["commands"] = [
        {"name": "adapter-javac", "argv": [str(javac), "--release", "8", "-classpath", str(jar),
            "-d", str(batch / "adapter"), str(source)]},
        {"name": "baksmali-api", "argv": [str(java), "-cp", str(batch / "adapter") + ";" + str(jar),
            "OfflineDex", str(dex), str(batch / "generated")]},
    ]
    old["recovery"] = {"prior": str(prior), "cause": "bundled baksmali Main lacks public static main; javap confirmed API",
                       "javacD8Reused": True, "hostAssembly": "deferred to full isolated apktool compile"}
    module.save(batch / "freeze.json", old)
    print("prepared", batch / "freeze.json")
