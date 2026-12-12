"""Resolve the single maintained Java tree. Read-only; no generation or release approval."""
import argparse
import hashlib
import json
from pathlib import Path
import re
from feature_profiles import load_contract, select_sources, strict_json, report_binding

ROOT = Path(__file__).resolve().parent.parent
LAYOUT_PATH = "metadata/source-layout.json"
MODULES = ("common", "music", "sr", "collection")
LOGGER_FILES = {"com/hozonauto/multiwindow/roadtest/" + name + ".java"
                for name in ("RoadTestLog", "SrLogStore")}


def _require(value, message):
    if not value:
        raise ValueError(message)


def _plain(path, root):
    _require(path.resolve().is_relative_to(root.resolve()), "Source path escapes root: " + str(path))
    for part in (path, *path.parents):
        _require(not part.is_symlink() and not getattr(part, "is_junction", lambda: False)(),
                 "Linked source path refused: " + str(part))
        if part == root:
            break
    return path


def layout(root=ROOT):
    path = _plain(root / LAYOUT_PATH, root)
    value = strict_json(path.read_bytes())
    _require(value["schemaVersion"] == 1, "Unsupported source layout")
    expected = [{"id": name, "javaRoot": "src/" + name + "/java",
                 "generation": "logging" if name == "common" else "feature"} for name in MODULES]
    _require(value["modules"] == expected, "Unreviewed module roots/generation groups")
    return value


def java_relative(path, root=ROOT):
    """Package-relative path, independent of its physical module directory."""
    _plain(path, root)
    parts = path.relative_to(root).parts
    _require(len(parts) >= 5 and parts[0] == "src" and parts[1] in MODULES
             and parts[2] == "java" and path.suffix == ".java", "Invalid maintained Java path: " + str(path))
    return Path(*parts[3:])


def java_sources(group="all", root=ROOT, feature_profile=None, *, reviewed_full_successor_sources=None):
    _require(group in {"all", "feature", "logging"}, "Unknown Java generation group")
    _require(feature_profile is None or group == "feature",
             "Unknown profile or profile used outside the feature generator")
    config = layout(root)
    _require(not list((root / "target/java").rglob("*.java")),
             "Legacy target/java sources remain; do not keep two source trees")
    found, seen = set(), set()
    for module in config["modules"]:
        source_root = _plain(root / module["javaRoot"], root)
        _require(source_root.is_dir(), "Missing module root: " + module["javaRoot"])
        for path in source_root.rglob("*.java"):
            relative = java_relative(path, root).as_posix()
            package = re.search(r"(?m)^\s*package\s+([A-Za-z_$][\w$]*(?:\.[A-Za-z_$][\w$]*)*)\s*;",
                                path.read_text(encoding="utf-8"))
            _require(package and relative == package[1].replace(".", "/") + "/" + path.name,
                     "Java package/path differs: " + str(path))
            _require(relative not in seen, "Duplicate Java owner: " + relative)
            _require((relative in LOGGER_FILES) == (module["generation"] == "logging"),
                     "Logger/feature generation scope differs: " + relative)
            seen.add(relative)
            found.add(path)
    for path in (root / "src").rglob("*"):
        _plain(path, root)
    _require(found == set((root / "src").rglob("*.java")), "Java outside declared module roots")
    _require(LOGGER_FILES <= seen, "Required logging sources missing")
    # Full ownership/package validation above always precedes finite selection.
    successor_sources = {} if reviewed_full_successor_sources is None else reviewed_full_successor_sources
    detached = set()
    if successor_sources:
        exact = {"src/collection/java/com/hozonauto/multiwindow/sr/LaneRibbonShadow.java":
                 "80ceb233d74343e0a1cdbd29964b4fd8d7f81b25b10844c28aa385899223dfcc"}
        _require(type(successor_sources) is dict and successor_sources == exact
                 and group == "feature" and feature_profile in (None, "full"),
                 "Unreviewed full successor source selection")
        detached = {root / relative for relative in successor_sources}
        _require(detached <= found, "Reviewed full successor source missing")
        for path in detached:
            _require(hashlib.sha256(_plain(path, root).read_bytes()).hexdigest()
                     == successor_sources[path.relative_to(root).as_posix()],
                     "Reviewed full successor source bytes differ")
    selected = select_sources(found - detached, root, group, feature_profile, load_contract(root))
    selected.extend(detached)
    # Preserve the original target/java package order passed to javac.
    return sorted(selected, key=lambda p: java_relative(p, root))


def profile_record(root=ROOT, feature_profile=None, sources=None):
    contract = load_contract(root)
    # Callers may reuse already resolved feature sources to avoid a second walk.
    if sources is None:
        sources = java_sources("feature", root, feature_profile=feature_profile)
    record = report_binding(root, feature_profile, sources, contract)
    record["sourceLayoutResolver"] = {
        "path": "scripts/source_layout.py",
        "sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
    return record


def layout_record(root=ROOT):
    layout(root)
    return {"path": LAYOUT_PATH, "sha256": hashlib.sha256((root / LAYOUT_PATH).read_bytes()).hexdigest()}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Read source discovery and package contracts only")
    parser.parse_args()
    sources = java_sources()
    print(json.dumps({"status": "passed", "layout": layout_record(),
                      "sources": [{"path": p.relative_to(ROOT).as_posix(),
                                   "packagePath": java_relative(p).as_posix(),
                                   "sha256": hashlib.sha256(p.read_bytes()).hexdigest()} for p in sources],
                      "featureCount": len(java_sources("feature")),
                      "loggingCount": len(java_sources("logging")),
                      "boundary": "Source discovery only; no compilation or runtime verification"}, indent=2))
