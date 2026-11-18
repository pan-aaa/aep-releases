"""Record and recheck static audit inputs; never runs app code or a build."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parent.parent
REPO = PROJECT.parent
BASELINE = "6d196e80d714affd10e558d8325ba451e59f86a5"
MEDIA = "target/java/com/hozonauto/netahome/dockcard/media/"
SMALI = "target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/"
FILES = [
    MEDIA + "SmallLyricView.java",
    MEDIA + "LyricHost.java",
    MEDIA + "sources/SourceCard.java",
    MEDIA + "McLyricEngine.java",
    MEDIA + "LyricFrame.java",
    MEDIA + "ExternalLyrics.java",
    MEDIA + "HistoricalLyricProvider.java",
    MEDIA + "sources/SourceRuntime.java",
    MEDIA + "sources/SelectionGuard.java",
    MEDIA + "LyricHealth.java",
    SMALI + "DockCardMediaHolder.smali",
    SMALI + "DockCardMediaHolder$1.smali",
    SMALI + "DockCardMediaHolder$2.smali",
    SMALI + "DockCardMediaHolder$3.smali",
    SMALI + "DockCardMediaHolder$4.smali",
    SMALI + "MediaManager.smali",
    SMALI + "MediaStatusManager.smali",
    SMALI + "MediaStatusManager$5.smali",
]


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def git(*args: str) -> bytes:
    return subprocess.run(["git", *args], cwd=REPO, check=True, capture_output=True).stdout


def write_json(name: str, value: object) -> None:
    (HERE / name).write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def collect() -> dict:
    entries = []
    for relative in FILES:
        source = PROJECT / relative
        actual = source.read_bytes()
        repository_path = source.relative_to(REPO).as_posix()
        original = git("show", f"{BASELINE}:{repository_path}")
        entries.append({
            "path": repository_path,
            "bytes": len(actual),
            "sha256": sha(actual),
            "baseline_sha256": sha(original),
            "matches_baseline": actual == original,
        })
    return {
        "date": "2026-11-18",
        "baseline_commit": BASELINE,
        "head": git("rev-parse", "HEAD").decode("ascii").strip(),
        "file_count": len(entries),
        "files": entries,
    }


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--capture", action="store_true")
    args = parser.parse_args()
    current = collect()
    if args.capture:
        if (HERE / "INPUT-SHA256.json").exists():
            raise SystemExit("Input receipt already exists; capture does not overwrite it.")
        write_json("INPUT-SHA256.json", current)
    captured = json.loads((HERE / "INPUT-SHA256.json").read_text(encoding="utf-8"))
    changed = [item["path"] for item in current["files"]
               if item != next((old for old in captured["files"] if old["path"] == item["path"]), None)]
    baseline_mismatch = [item["path"] for item in current["files"] if not item["matches_baseline"]]
    exact_files = [item["path"] for item in current["files"]] == [item["path"] for item in captured["files"]]
    result = {
        "kind": "static_input_receipt_only",
        "baseline_commit": BASELINE,
        "head": current["head"],
        "file_count": current["file_count"],
        "head_matches_baseline": current["head"] == BASELINE,
        "exact_file_set": exact_files,
        "changed_since_capture": changed,
        "baseline_mismatches": baseline_mismatch,
        "input_manifest_sha256": sha((HERE / "INPUT-SHA256.json").read_bytes()),
        "report_sha256": sha((HERE / "REPORT.md").read_bytes()),
        "capture_script_sha256": sha(Path(__file__).read_bytes()),
        "unit_tests_run": False,
        "app_code_executed": False,
        "compile_or_build_run": False,
        "device_or_network_operations": False,
    }
    result["accepted"] = (not changed and not baseline_mismatch and exact_files
                          and result["head_matches_baseline"])
    write_json("VERIFY.json", result)
    print(json.dumps(result, ensure_ascii=False))
    if not result["accepted"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
