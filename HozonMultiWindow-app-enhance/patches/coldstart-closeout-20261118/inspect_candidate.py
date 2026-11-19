"""Static byte/diff inventory only. Does not import or execute production code."""
from __future__ import annotations

from datetime import datetime
from pathlib import Path
import difflib
import hashlib
import json


TASK = Path(__file__).resolve().parent
ROOT = TASK.parent.parent
SOURCE = "target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java"
PINS = [
    SOURCE,
    "target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDiscovery.java",
    "target/java/com/hozonauto/netahome/dockcard/media/sources/SourceAvailability.java",
    "target/java/com/hozonauto/netahome/dockcard/media/sources/SourceCatalog.java",
    "target/java/com/hozonauto/netahome/dockcard/media/sources/SourceRuntime.java",
    "target/java/com/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower.java",
    "target/java/com/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner.java",
    "target/java/com/hozonauto/netahome/dockcard/media/sources/BrowserSession.java",
    "target/java/com/hozonauto/netahome/dockcard/media/sources/SelectionGuard.java",
    "target/java/com/hozonauto/netahome/dockcard/media/sources/SourcePicker.java",
    "target/java/com/hozonauto/netahome/dockcard/media/ExternalLyrics.java",
    "target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali",
    "target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali",
    "target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder$2.smali",
    "target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3.smali",
    "target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper.smali",
    "docs/media-v225-local-release.md",
    "docs/media-static-recovery-20261118.md",
    "docs/media-static-recovery-round2-20261118.md",
    "docs/music-external-membership.md",
    "docs/music-public-priority-policy.md",
]


def record(path: Path) -> dict:
    data = path.read_bytes()
    return {"path": path.relative_to(ROOT).as_posix(), "bytes": len(data),
            "sha256": hashlib.sha256(data).hexdigest()}


def write_json(name: str, value: dict) -> None:
    (TASK / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


before = (TASK / "before/SourceDirectory.java").read_bytes()
after = (TASK / "candidate/SourceDirectory.java").read_bytes()
old = b"            if(found==null) continue;"
nl = b"\r\n" if b"\r\n" in before else b"\n"
new = (b"            // A failed restore does not revoke the user's saved membership intent."
       + nl + b"            if(found==null) { retained.put(row); continue; }")
if before.count(old) != 1:
    raise SystemExit("Static scope failure: exact source branch count is not one")
if after != before.replace(old, new):
    raise SystemExit("Static scope failure: candidate differs outside the one approved replacement")
if (ROOT / SOURCE).read_bytes() != before:
    raise SystemExit("SourceDirectory production input changed since candidate capture")

diff = "".join(difflib.unified_diff(before.decode("utf-8").splitlines(keepends=True),
                                    after.decode("utf-8").splitlines(keepends=True),
                                    fromfile="a/" + SOURCE, tofile="b/" + SOURCE))
(TASK / "candidate.diff").write_bytes(diff.encode("utf-8"))
inputs = [record(ROOT / item) for item in PINS]
stamp = datetime.now().astimezone().isoformat(timespec="seconds")
write_json("INPUTS.json", {
    "at": stamp,
    "declaredByRoot": {"branch": "main", "commit": "0bcf341563d84ad79a576a89b377c23f198d4e15"},
    "gitQueried": False,
    "inputKind": "Current local static files only; no vehicle raw logs or preferences read by this worker",
    "inputs": inputs,
    "payloads": [record(TASK / item) for item in [
        "before/SourceDirectory.java", "candidate/SourceDirectory.java", "candidate.diff",
        "REPORT.md", "inspect_candidate.py"]],
})
changed_lines = [line for line in diff.splitlines() if line.startswith(("+", "-"))
                 and not line.startswith(("+++", "---"))]
write_json("VERIFY.json", {
    "at": stamp,
    "exitCode": 0,
    "checks": {
        "productionSourceEqualsCapturedBefore": True,
        "exactOneNullBranchReplacement": True,
        "candidateEqualsApprovedByteReplacement": True,
        "onlyOneCandidateJavaFile": sorted(p.name for p in (TASK / "candidate").iterdir()) == ["SourceDirectory.java"],
        "originalNewlineStylePreserved": (b"\r\n" in before) == (b"\r\n" in after),
        "declaredInputsRehashed": len(inputs),
        "inputPinsStableDuringInspection": all(record(ROOT / item["path"]) == item for item in inputs),
    },
    "changedLines": changed_lines,
    "candidate": record(TASK / "candidate/SourceDirectory.java"),
    "diff": record(TASK / "candidate.diff"),
    "notExecuted": ["Production Java", "Java compiler", "Feature generator", "Smali assembler",
                    "APK/AEP build", "Unit tests", "Synthetic events", "Device operations", "Network", "Git"],
    "runtimeVerified": False,
    "claimBoundary": "Static bytes and source control flow only. This is not proof of compilation, runtime repair or vehicle incident cause.",
})
verification = json.loads((TASK / "VERIFY.json").read_text(encoding="utf-8"))
if not all(value is True or isinstance(value, int) and value > 0 for value in verification["checks"].values()):
    raise SystemExit("Static inspection failed")
print(json.dumps({"exitCode": 0, "checks": verification["checks"],
                  "candidateSha256": verification["candidate"]["sha256"],
                  "diffSha256": verification["diff"]["sha256"], "runtimeVerified": False}, ensure_ascii=False))
