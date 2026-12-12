"""Resume only the affected stages after the proven Java-8 synthetic access-class omission."""
import copy
import importlib.util
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
original = ROOT / ".work/implementation-20261208-r1"
recovery = ROOT / ".work/implementation-20261208-r1-recovery"
driver = ROOT / "scripts/implementation_offline.py"
spec = importlib.util.spec_from_file_location("offline", driver)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)

if __name__ == "__main__":
    if len(sys.argv) != 2 or sys.argv[1] not in ["prepare", "run"]:
        raise RuntimeError("use prepare or run")
    if sys.argv[1] == "run":
        sys.exit(module.run(recovery))
    if recovery.exists():
        raise RuntimeError("recovery collision")
    freeze = json.loads((original / "freeze.json").read_text(encoding="utf-8"))
    inventory = json.loads((original / "class-inventory.json").read_text(encoding="utf-8"))
    missing = set(inventory["actual"]) - set(inventory["d8Planned"])
    unexpected = set(inventory["d8Planned"]) - set(inventory["actual"])
    expected = str(original / "classes/com/hozonauto/multiwindow/fresh/MusicDiscovery$1.class")
    if missing != {expected} or unexpected:
        raise RuntimeError("failure differs from the diagnosed synthetic access-class omission")
    for path, digest in freeze["inputs"].items():
        if module.digest(path) != digest:
            raise RuntimeError("input changed since successful javac: " + path)
    if json.loads((original / "native-exits.json").read_text())[0]["childExit"] != 0:
        raise RuntimeError("prior javac was not successful")
    recovery.mkdir()
    for name in ["dex", "generated", "host-dex", "tmp"]:
        (recovery / name).mkdir()
    new = copy.deepcopy(freeze)
    new["batch"] = new["workDir"] = new["output"] = str(recovery)
    new["lock"] = str(recovery / "compile.lock")
    new["environment"] = {key: str(recovery / "tmp") for key in ["TEMP", "TMP", "TMPDIR"]}
    new["tools"][str(driver)] = module.digest(driver)
    new["tools"][str(Path(__file__).resolve())] = module.digest(__file__)
    new["inputs"].update({path: module.digest(path) for path in inventory["actual"]})
    new["inputs"][str(original / "host/DrivingStatusHelper.smali")] = module.digest(original / "host/DrivingStatusHelper.smali")
    new["commands"] = new["commands"][1:]
    new["commands"][0]["argv"] = new["commands"][0]["argv"][:10] + sorted(inventory["actual"])
    for command in new["commands"]:
        for index, arg in enumerate(command["argv"]):
            for name in ["dex", "generated", "host-dex"]:
                old = str(original / name)
                if arg == old or arg.startswith(old + "\\"):
                    command["argv"][index] = str(recovery / name) + arg[len(old):]
                    break
    new["recovery"] = {"prior": str(original), "reason": "javac Java-8 synthetic private-access class omitted from explicit D8 list",
                       "javacReused": True, "missingClass": expected, "assertionPreserved": True}
    module.save(recovery / "freeze.json", new)
    module.save(recovery / "root-cause.json", new["recovery"])
    print("prepared", recovery / "freeze.json")
