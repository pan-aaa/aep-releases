"""Read-only source checks and a local receipt for the accepted lamp research."""
from pathlib import Path
from datetime import datetime
import ast
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
REPO = ROOT.parent


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


assert not (HERE / "FREEZE.json").exists(), "Do not write frozen evidence"
syntax = sorted(HERE.glob("*.py")) + [ROOT / "scripts/offline_turn_export.py"]
for path in syntax:
    ast.parse(path.read_text(encoding="utf-8-sig"), filename=str(path))

receipt = read(HERE / "production-verification.json")
for key in ("featureGeneration", "combinedVerification"):
    reference = receipt[key]
    assert sha(ROOT / reference["report"]) == reference["sha256"], key
combined = read(ROOT / receipt["combinedVerification"]["report"])
assert all(sha(ROOT / path) == expected for path, expected in combined["inputs"].items())

research = REPO / "specs/enhancement-roadmap/parallel-20261107/broadcast-ui/model-adas-light-feasibility-20261108"
manifest_path = research / "OUTPUT-MANIFEST.json"
assert sha(manifest_path) == "71f255c570ae4e490630f5518825ecac16f21a3b1c8e6f1a6c2e32442f1f179b"
manifest = read(manifest_path)
assert len(manifest["files"]) == 78
for item in manifest["files"]:
    path = (research / item["file"]).resolve()
    assert path.is_relative_to(research.resolve())
    assert path.stat().st_size == item["bytes"] and sha(path) == item["sha256"], item["file"]

old_freeze = ROOT / "patches/mainline-media-next-20261108/FREEZE.json"
assert sha(old_freeze) == "5cc401348415b4ffab523f158480625d3c7bc3d2b94370e70d2d94e644d23274"
value = {
    "status": "passed",
    "at": datetime.now().astimezone().isoformat(),
    "syntaxFiles": [p.relative_to(ROOT).as_posix() for p in syntax],
    "checkedReportHashes": {key: receipt[key] for key in ("featureGeneration", "combinedVerification")},
    "combinedCheckedInputsStillMatch": True,
    "lampResearch": {"manifest": manifest_path.relative_to(REPO).as_posix(), "sha256": sha(manifest_path), "filesVerified": 78},
    "v210FreezePreserved": {"path": old_freeze.relative_to(ROOT).as_posix(), "sha256": sha(old_freeze)},
    "boundary": "Source and sealed delivery checks only; no build, tests, vehicle action or runtime claim.",
}
(HERE / "delivery-audit.json").write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print(json.dumps({"status": value["status"], "syntaxFiles": len(syntax), "lampFilesVerified": 78}))
