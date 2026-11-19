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
V1 = ROOT / "patches/coldstart-closeout-20261118"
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
    "docs/music-source-support.md",
    "patches/coldstart-member-review-20261118/standards/REPORT.md",
]


def record(path: Path) -> dict:
    data = path.read_bytes()
    return {"path": path.relative_to(ROOT).as_posix(), "bytes": len(data),
            "sha256": hashlib.sha256(data).hexdigest()}


def write_json(name: str, value: dict) -> None:
    (TASK / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def replacements(before: bytes) -> list[tuple[bytes, bytes]]:
    nl = b"\r\n" if b"\r\n" in before else b"\n"
    registration = b'            if(e==null) e=SourceCatalog.register(pkg,found.label,row.optString("service",""),row.optString("signer",""));'
    return [
        (b"            if(found==null) continue;",
         b"            // A failed restore does not revoke the user's saved membership intent."
         + nl + b"            if(found==null) { retained.put(row); continue; }"),
        (registration,
         registration + nl
         + b'            if(!row.optString("signer","").equals(e.signerSha256)) { retained.put(row); continue; }'),
        (b'                if(entry.packageName.equals(row.optString("package"))) { if(join && !present) {next.put(row);present=true;} }',
         b'                if(entry.packageName.equals(row.optString("package"))) { if(join && !present && entry.signerSha256.equals(row.optString("signer",""))) {next.put(row);present=true;} }'),
        (b"            if(join && !present && SourceAvailability.inspect(c,entry).installed) {",
         b"            if(join && !present) {" + nl
         + b"                if(!SourceAvailability.inspect(c,entry).installed) return;"),
    ]


before = (TASK / "before/SourceDirectory.java").read_bytes()
after = (TASK / "candidate/SourceDirectory.java").read_bytes()
expected = before
for index, (old, new) in enumerate(replacements(before), 1):
    if expected.count(old) != 1:
        raise SystemExit(f"Static scope failure: exact replacement {index} count is not one")
    expected = expected.replace(old, new)
if after != expected:
    raise SystemExit("Static scope failure: candidate differs outside the four approved replacements")
if (ROOT / SOURCE).read_bytes() != before:
    raise SystemExit("SourceDirectory production input changed since candidate capture")
prefix = b"    static LinkedHashSet<String> members(Context c) {"
between = b"    private static LinkedHashSet<String> actual(Object helper)"
member = b"    static void membership(Object helper,SourceCatalog.Entry entry,boolean join) {"
suffix = b"    public static void merge(Object helper) {"
if before.split(prefix)[0] != after.split(prefix)[0]:
    raise SystemExit("Static method scope failure before members")
if before.split(between)[1].split(member)[0] != after.split(between)[1].split(member)[0]:
    raise SystemExit("Static method scope failure between approved methods")
if before.split(suffix)[1] != after.split(suffix)[1]:
    raise SystemExit("Static method scope failure after membership")

diff = "".join(difflib.unified_diff(before.decode("utf-8").splitlines(keepends=True),
                                    after.decode("utf-8").splitlines(keepends=True),
                                    fromfile="a/" + SOURCE, tofile="b/" + SOURCE))
if (TASK / "candidate.diff").read_bytes() != diff.encode("utf-8"):
    raise SystemExit("Static diff does not exactly describe captured before and candidate")
v1_expected = json.loads((TASK / "V1_SNAPSHOT.json").read_text(encoding="utf-8"))["files"]
v1_paths = sorted(p for p in V1.rglob("*") if p.is_file())
v1_actual = [record(p) for p in v1_paths]
if v1_actual != v1_expected:
    raise SystemExit("Rejected v1 directory changed since r2 snapshot")
inputs = [record(ROOT / item) for item in PINS]
stamp = datetime.now().astimezone().isoformat(timespec="seconds")
write_json("INPUTS.json", {
    "at": stamp,
    "declaredByRoot": {"branch": "main", "commit": "0bcf341563d84ad79a576a89b377c23f198d4e15"},
    "gitQueried": False,
    "inputKind": "Current local static files only; no vehicle raw logs or preferences read by this worker",
    "inputs": inputs,
    "rejectedV1ReadOnlyPins": v1_actual,
    "payloads": [record(TASK / item) for item in [
        "before/SourceDirectory.java", "candidate/SourceDirectory.java", "candidate.diff",
        "REPORT.md", "inspect_candidate.py", "V1_SNAPSHOT.json"]],
})
changed_lines = [line for line in diff.splitlines() if line.startswith(("+", "-"))
                 and not line.startswith(("+++", "---"))]
checks = {
    "productionSourceEqualsCapturedBefore": True,
    "approvedExactReplacements": 4,
    "candidateEqualsApprovedByteReplacements": True,
    "onlyMembersAndMembershipChanged": True,
    "onlyOneCandidateJavaFile": sorted(p.name for p in (TASK / "candidate").iterdir()) == ["SourceDirectory.java"],
    "originalNewlineStylePreserved": (b"\r\n" in before) == (b"\r\n" in after),
    "noUtf8BomIntroduced": not after.startswith(b"\xef\xbb\xbf"),
    "declaredInputsRehashed": len(inputs),
    "inputPinsStableDuringInspection": all(record(ROOT / item["path"]) == item for item in inputs),
    "rejectedV1FilesUnchanged": len(v1_actual),
}
if not all(value is True or isinstance(value, int) and value > 0 for value in checks.values()):
    raise SystemExit("Static inspection failed")
write_json("VERIFY.json", {
    "at": stamp, "exitCode": 0, "checks": checks, "changedLines": changed_lines,
    "candidate": record(TASK / "candidate/SourceDirectory.java"),
    "diff": record(TASK / "candidate.diff"),
    "notExecuted": ["Production Java", "Java compiler", "Feature generator", "Smali assembler",
                    "APK/AEP build", "Unit tests", "Synthetic events", "Device operations", "Network", "Git"],
    "runtimeVerified": False,
    "claimBoundary": "Static bytes and source control flow only. This is not proof of compilation, runtime repair or vehicle incident cause.",
})
print(json.dumps({"exitCode": 0, "checks": checks,
                  "candidateSha256": record(TASK / "candidate/SourceDirectory.java")["sha256"],
                  "diffSha256": record(TASK / "candidate.diff")["sha256"],
                  "runtimeVerified": False}, ensure_ascii=False))
