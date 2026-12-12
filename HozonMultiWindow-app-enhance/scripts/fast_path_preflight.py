"""Read-only incremental stage eligibility check.

This tool never builds, signs, copies, installs, edits CURRENT/ledger, or
deletes cache data. It only classifies which stages can be reused from a
frozen manifest and which inputs need exact hashing before reuse.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import time
from datetime import datetime
from pathlib import Path
from typing import Any


STAGES = ("source", "generation", "assembly", "package", "aep", "verify", "collect")
REQUIRED_MANIFEST_KEYS = {
    "schemaVersion",
    "kind",
    "buildId",
    "profile",
    "projectRoot",
    "inputs",
    "tools",
    "inputSetSha256",
    "receipts",
}
OPTIONAL_MANIFEST_KEYS = {"changedPaths"}
REFERENCE_KEYS = {"path", "sha256", "bytes", "mtimeNs", "role", "required"}
RECEIPT_KEYS = {
    "schemaVersion",
    "buildId",
    "profile",
    "stage",
    "status",
    "inputManifestSha256",
    "toolPins",
    "argv",
    "cwd",
    "workDir",
    "outputRefs",
    "nativeExitCode",
    "wrapperExitCode",
    "startedAt",
    "completedAt",
    "diagnostics",
}
OUTPUT_REFERENCE_KEYS = {"path", "sha256", "bytes", "role"}


def is_sha256(value: Any) -> bool:
    return isinstance(value, str) and len(value) == 64 and all(
        character in "0123456789abcdefABCDEF" for character in value
    )


def fail(message: str) -> None:
    raise ValueError(message)


def read_json(path: Path) -> dict[str, Any]:
    try:
        value = json.loads(path.read_text(encoding="utf-8-sig"))
    except (OSError, json.JSONDecodeError) as error:
        fail(f"cannot read JSON: {path}: {error}")
    if not isinstance(value, dict):
        fail(f"JSON object required: {path}")
    return value


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def cached_sha256(path: Path, cache: dict[Path, str]) -> str:
    if path not in cache:
        cache[path] = sha256(path)
    return cache[path]


def absolute(value: str, base: Path) -> Path:
    path = Path(value)
    return path.resolve() if path.is_absolute() else (base / path).resolve()


def inside(path: Path, root: Path) -> bool:
    try:
        path.relative_to(root)
    except ValueError:
        return False
    return True


def file_id(path: Path) -> dict[str, int]:
    stat = path.stat()
    return {
        "bytes": stat.st_size,
        "mtimeNs": stat.st_mtime_ns,
        "fileId": getattr(stat, "st_ino", 0),
    }


def validate_ref(ref: Any, base: Path, project_root: Path, label: str) -> tuple[Path, dict[str, Any]]:
    if not isinstance(ref, dict):
        fail(f"{label}: reference object required")
    if set(ref) - REFERENCE_KEYS:
        fail(f"{label}: unexpected reference fields")
    if not isinstance(ref.get("path"), str):
        fail(f"{label}: path required")
    path = absolute(ref["path"], base)
    if not path.is_file():
        fail(f"{label}: missing file: {path}")
    if not inside(path, project_root) and ref.get("role") not in {"tool", "external-input"}:
        fail(f"{label}: path escapes project root without an external role: {path}")
    observed = file_id(path)
    if "bytes" in ref and ref["bytes"] != observed["bytes"]:
        fail(f"{label}: byte count drift: {path}")
    expected = ref.get("sha256")
    if not is_sha256(expected):
        fail(f"{label}: frozen sha256 required")
    if "mtimeNs" in ref and ref["mtimeNs"] != observed["mtimeNs"]:
        observed["statDrift"] = True
    return path, observed


def validate_output_refs(
    receipt: dict[str, Any],
    base: Path,
    project_root: Path,
    stage: str,
    digest_cache: dict[Path, str],
) -> None:
    output_refs = receipt.get("outputRefs")
    if not isinstance(output_refs, list) or not output_refs:
        fail(f"receipts.{stage}: outputRefs must be a non-empty list")
    for index, ref in enumerate(output_refs):
        label = f"receipts.{stage}.outputRefs[{index}]"
        if not isinstance(ref, dict) or set(ref) - OUTPUT_REFERENCE_KEYS:
            fail(f"{label}: invalid output reference")
        if not isinstance(ref.get("path"), str):
            fail(f"{label}: path required")
        path = absolute(ref["path"], base)
        if not path.is_file():
            fail(f"{label}: missing file: {path}")
        if not inside(path, project_root) and ref.get("role") != "external-output":
            fail(f"{label}: output escapes project root without external-output role: {path}")
        observed = file_id(path)
        if not isinstance(ref.get("bytes"), int) or ref["bytes"] != observed["bytes"]:
            fail(f"{label}: byte count drift: {path}")
        if not is_sha256(ref.get("sha256")):
            fail(f"{label}: frozen sha256 required")
        actual_sha256 = cached_sha256(path, digest_cache)
        if actual_sha256 != ref["sha256"].lower():
            fail(f"{label}: output hash drift: {path}")


def validate_receipt(
    receipt: Any,
    stage: str,
    manifest: dict[str, Any],
    input_set_sha256: str,
    expected_tool_pins: dict[str, str],
    base: Path,
    project_root: Path,
    digest_cache: dict[Path, str],
) -> dict[str, Any] | None:
    if not isinstance(receipt, dict) or receipt.get("status") != "passed":
        return None
    if set(receipt) - RECEIPT_KEYS:
        fail(f"receipts.{stage}: unexpected fields")
    missing = sorted(RECEIPT_KEYS - set(receipt))
    if missing:
        fail(f"receipts.{stage}: missing fields: {', '.join(missing)}")
    if receipt["schemaVersion"] != 1 or receipt["stage"] != stage:
        fail(f"receipts.{stage}: schemaVersion/stage mismatch")
    if receipt["buildId"] != manifest["buildId"] or receipt["profile"] != manifest["profile"]:
        return None
    if receipt["inputManifestSha256"] != input_set_sha256:
        return None
    if receipt["toolPins"] != expected_tool_pins:
        return None
    if not isinstance(receipt["argv"], list) or not receipt["argv"]:
        fail(f"receipts.{stage}: argv must be a non-empty list")
    for field in ("cwd", "workDir", "startedAt", "completedAt"):
        if not isinstance(receipt[field], str) or not receipt[field]:
            fail(f"receipts.{stage}: {field} required")
    if receipt["nativeExitCode"] != 0 or receipt["wrapperExitCode"] != 0:
        return None
    validate_output_refs(receipt, base, project_root, stage, digest_cache)
    return receipt


def changed_path_stage(path_text: str) -> tuple[str, str]:
    path = path_text.replace("\\", "/").lstrip("./")
    if path.startswith(("docs/", "README", "CHANGELOG")):
        return "collect", "documentation-only"
    if path.startswith(("src/", "metadata/profiles/", "metadata/feature-", "metadata/profile-source")):
        return "source", "authoritative-source-or-selection"
    if path.startswith(("target/decoded/res/", "target/decoded/lib/", "target/decoded/unknown/")):
        return "package", "resource-or-native-input"
    if path.startswith("target/decoded/"):
        return "assembly", "host-or-generated-assembly-input"
    if path.startswith(("metadata/aep.json", "metadata/author-profile", ".local/aep/author-profile")):
        return "aep", "AEP-identity-input"
    if path.startswith(("scripts/", ".tools/", "metadata/local-tools", "metadata/build-baseline")):
        return "source", "producer-or-tool-contract"
    if path.startswith(("out/", ".work/")):
        return "verify", "artifact-or-receipt-change"
    return "source", "unknown-change-conservative"


def stage_index(stage: str) -> int:
    return STAGES.index(stage)


def duration_ms(receipt: dict[str, Any]) -> int | None:
    try:
        started = datetime.fromisoformat(receipt["startedAt"])
        completed = datetime.fromisoformat(receipt["completedAt"])
    except (TypeError, ValueError):
        return None
    value = int((completed - started).total_seconds() * 1000)
    return value if value >= 0 else None


def main() -> int:
    started_monotonic = time.perf_counter()
    started_at = datetime.now().astimezone().isoformat(timespec="milliseconds")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manifest", type=Path, required=True)
    parser.add_argument("--report", type=Path)
    args = parser.parse_args()

    manifest_path = args.manifest.resolve()
    manifest = read_json(manifest_path)
    if set(manifest) - REQUIRED_MANIFEST_KEYS - OPTIONAL_MANIFEST_KEYS:
        fail(f"manifest has unexpected fields; allowed {sorted(REQUIRED_MANIFEST_KEYS | OPTIONAL_MANIFEST_KEYS)}")
    if not REQUIRED_MANIFEST_KEYS.issubset(manifest):
        fail(f"manifest fields missing; required {sorted(REQUIRED_MANIFEST_KEYS)}")
    if manifest["schemaVersion"] != 1 or manifest["kind"] != "enhancement-incremental-manifest":
        fail("unsupported manifest schema")
    if not isinstance(manifest["buildId"], str) or not manifest["buildId"]:
        fail("buildId required")
    if manifest["profile"] not in {"full", "sr", "music"}:
        fail("profile must be full, sr, or music")

    project_root = absolute(manifest["projectRoot"], manifest_path.parent)
    if not project_root.is_dir():
        fail(f"projectRoot missing: {project_root}")
    if not isinstance(manifest["inputs"], list) or not manifest["inputs"]:
        fail("inputs must be a non-empty list")
    if not isinstance(manifest["tools"], list) or not manifest["tools"]:
        fail("tools must be a non-empty list")
    if not isinstance(manifest["receipts"], dict):
        fail("receipts must be an object keyed by stage")
    input_set_payload = {
        "schemaVersion": manifest["schemaVersion"],
        "kind": manifest["kind"],
        "buildId": manifest["buildId"],
        "profile": manifest["profile"],
        "projectRoot": str(project_root),
        "inputs": manifest["inputs"],
        "tools": manifest["tools"],
    }
    input_set_sha256 = hashlib.sha256(
        json.dumps(input_set_payload, ensure_ascii=False, sort_keys=True, separators=(",", ":")).encode("utf-8")
    ).hexdigest()
    if not is_sha256(manifest["inputSetSha256"]) or manifest["inputSetSha256"].lower() != input_set_sha256:
        fail("inputSetSha256 does not match canonical frozen inputs/tools")
    refs: list[tuple[str, Path, dict[str, Any]]] = []
    for index, ref in enumerate(manifest["inputs"]):
        path, observed = validate_ref(ref, manifest_path.parent, project_root, f"inputs[{index}]")
        refs.append((f"inputs[{index}]", path, {**observed, "expectedSha256": ref["sha256"]}))
    for index, ref in enumerate(manifest["tools"]):
        path, observed = validate_ref(ref, manifest_path.parent, project_root, f"tools[{index}]")
        refs.append((f"tools[{index}]", path, {**observed, "expectedSha256": ref["sha256"]}))
    expected_tool_pins = {
        str(path): observed["expectedSha256"].lower()
        for label, path, observed in refs
        if label.startswith("tools[")
    }

    invalidated_from = len(STAGES)
    stat_candidates: list[str] = []
    stat_drift: list[str] = []
    hash_verified: list[str] = []
    hash_drift: list[str] = []
    digest_cache: dict[Path, str] = {}
    for label, path, observed in refs:
        expected = observed["expectedSha256"]
        stat_candidates.append(label)
        if observed.get("statDrift"):
            stat_drift.append(label)
        actual = cached_sha256(path, digest_cache)
        if actual != expected.lower():
            hash_drift.append(label)
            invalidated_from = min(invalidated_from, stage_index("source"))
        else:
            hash_verified.append(label)

    passed_receipts = []
    passed_receipt_data: dict[str, dict[str, Any]] = {}
    for stage in STAGES:
        receipt = validate_receipt(
            manifest["receipts"].get(stage), stage, manifest, input_set_sha256,
            expected_tool_pins, manifest_path.parent, project_root, digest_cache
        )
        if receipt is None:
            invalidated_from = min(invalidated_from, stage_index(stage))
            continue
        passed_receipts.append(stage)
        passed_receipt_data[stage] = receipt

    changed_paths = manifest.get("changedPaths", [])
    if not isinstance(changed_paths, list):
        fail("changedPaths must be a list")
    change_reasons: list[dict[str, str]] = []
    for changed_path in changed_paths:
        if not isinstance(changed_path, str) or not changed_path:
            fail("changedPaths must contain non-empty strings")
        stage, reason = changed_path_stage(changed_path)
        change_reasons.append({"path": changed_path, "invalidatedFrom": stage, "reason": reason})
        invalidated_from = min(invalidated_from, stage_index(stage))
    if hash_drift:
        invalidated_from = min(invalidated_from, stage_index("source"))

    if invalidated_from >= len(STAGES):
        invalidated_from = None
        reusable = passed_receipts
    else:
        reusable = [stage for stage in passed_receipts if stage_index(stage) < invalidated_from]

    cache_miss_reasons: dict[str, list[str]] = {}
    if invalidated_from is not None:
        first_invalidated = STAGES[invalidated_from]
        reasons: list[str] = []
        if hash_drift:
            reasons.append("frozen-input-hash-drift")
        if change_reasons:
            reasons.append("changedPaths")
        if first_invalidated not in passed_receipts:
            reasons.append("missing-or-invalid-receipt")
        cache_miss_reasons[first_invalidated] = reasons
    duration_by_stage = {
        stage: duration_ms(receipt)
        for stage, receipt in passed_receipt_data.items()
        if duration_ms(receipt) is not None
    }
    bytes_read = sum(path.stat().st_size for path in digest_cache)
    saved_ms = sum(duration_by_stage.get(stage, 0) or 0 for stage in reusable)

    report = {
        "schemaVersion": 1,
        "kind": "enhancement-incremental-preflight",
        "manifest": str(manifest_path),
        "buildId": manifest["buildId"],
        "profile": manifest["profile"],
        "readOnly": True,
        "eligibleStages": reusable,
        "candidateStages": passed_receipts,
        "invalidatedFrom": STAGES[invalidated_from] if invalidated_from is not None else None,
        "needsExactHash": [],
        "statCandidates": stat_candidates,
        "statDrift": sorted(set(stat_drift)),
        "hashVerified": hash_verified,
        "hashDrift": sorted(set(hash_drift)),
        "changeReasons": change_reasons,
        "fullTreeScan": False,
        "buildExecuted": False,
        "signExecuted": False,
        "collectionExecuted": False,
        "startedAt": started_at,
        "completedAt": datetime.now().astimezone().isoformat(timespec="milliseconds"),
        "preflightDurationMs": int((time.perf_counter() - started_monotonic) * 1000),
        "stageDurations": duration_by_stage,
        "cacheHits": reusable,
        "cacheMissReasons": cache_miss_reasons,
        "bytesReadByStage": {"preflight": bytes_read},
        "fullTreeScans": 0,
        "rebuildCount": 0,
        "reusedReceipts": reusable,
        "timeSavedEstimateMs": saved_ms,
        "recommendation": (
            "rebuild from source because a frozen reference changed"
            if hash_drift
            else "reuse only listed passed receipts, then run the first invalidated stage"
        ),
    }
    payload = json.dumps(report, ensure_ascii=False, indent=2) + "\n"
    if args.report:
        args.report.parent.mkdir(parents=True, exist_ok=True)
        args.report.write_text(payload, encoding="utf-8")
    print(payload, end="")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except ValueError as error:
        print(json.dumps({"kind": "enhancement-incremental-preflight", "status": "blocked", "error": str(error)}, ensure_ascii=False))
        raise SystemExit(2)
