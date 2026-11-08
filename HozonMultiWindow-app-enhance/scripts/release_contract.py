"""Shared, fail-closed release-plan checks. This module never updates an allowlist."""
import ast
import hashlib
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.dont_write_bytecode = True
from snapshot_log_methods import parse_methods


def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def sha(path):
    return digest(path.read_bytes())


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"))


def located(value, root=ROOT):
    require(isinstance(value, str) and value and "\\" not in value and ":" not in value,
            "Expected a project-relative POSIX path: " + str(value))
    require(all(p not in ("", ".", "..") for p in value.split("/")), "Unsafe path: " + value)
    path = root / value
    require(path.resolve().is_relative_to(root.resolve()), "Path escapes root: " + value)
    for part in (path, *path.parents):
        require(not part.is_symlink() and not getattr(part, "is_junction", lambda: False)(),
                "Linked path refused: " + str(part))
        if part == root:
            break
    return path


def file_map(record):
    result = {k.replace("\\", "/"): v for k, v in record["inputFilesSha256"].items()}
    require(len(result) == len(record["inputFilesSha256"]), "Ambiguous input paths")
    return result


def current_inputs():
    decoded = ROOT / "target/decoded"
    return {p.relative_to(decoded).as_posix(): sha(p) for p in sorted(decoded.rglob("*"))
            if p.is_file() and not any(x in {"build", "dist", "__pycache__"}
                                      for x in p.relative_to(decoded).parts)}


def outside_methods(data):
    text = data.decode("utf-8")
    text = re.sub(r"(?ms)^\.method\s.*?^\.end method[^\n]*(?:\n|$)", "", text)
    return "\n".join(line.strip() for line in text.splitlines()
                     if line.strip() and not line.lstrip().startswith("#"))


def method_delta(before, after):
    old_owner, old = parse_methods(before)
    owner, new = parse_methods(after)
    require(old_owner == owner, "Host owner changed")
    changed = []
    for signature in sorted(old.keys() | new.keys()):
        left = old.get(signature, {}).get("sha256")
        right = new.get(signature, {}).get("sha256")
        if left != right:
            changed.append({"signature": signature, "beforeSha256": left, "afterSha256": right})
    return changed


def load_plan(value="metadata/release-plan.json", ready=True):
    path = located(value)
    plan = read_json(path)
    require(plan["schemaVersion"] == 1, "Unsupported release plan")
    if ready:
        require(plan["reviewed"] is True, "release-plan.json must be reviewed by coordinator")
    previous_path = located(plan["previousRecord"]["path"])
    require(sha(previous_path) == plan["previousRecord"]["sha256"], "Previous record hash changed")
    previous = read_json(previous_path)
    require(previous["id"] == plan["previousRecord"]["buildId"], "Previous build ID changed")
    require(plan["target"] == previous["target"] == "ep32-2.0.0", "Target continuity failed")
    require(plan["activationMode"] == "vin", "Activation mode continuity failed")
    return path, plan, previous


def verify_versions(plan, meta):
    require(meta["offlineAepLabel"]["productVersion"] == plan["productVersion"], "Product version differs")
    require(meta["description"].splitlines()[0] == plan["productVersion"], "Description product version differs")
    require("【增强修订】" + plan["enhancementRevision"] in meta["description"], "Enhancement revision differs")


def check_changes(plan, previous, current=None):
    old = file_map(previous)
    current = current_inputs() if current is None else current
    allowed = {item["path"]: item for item in plan["allowedChanges"]}
    require(len(allowed) == len(plan["allowedChanges"]), "Duplicate allowed path")
    actual = {p for p in old.keys() | current.keys() if old.get(p) != current.get(p)}
    require(actual == allowed.keys(), "Exact change allowlist mismatch: " + json.dumps({
        "unexpected": sorted(actual - allowed.keys()), "stale": sorted(allowed.keys() - actual)}))
    for relative, item in allowed.items():
        path = located(relative, ROOT / "target/decoded")
        require(item["beforeSha256"] == old.get(relative), "Untrusted before hash: " + relative)
        require(item["afterSha256"] == current.get(relative), "Unreviewed after hash: " + relative)
        require(item["afterSha256"] is not None, "File deletion requires a separate reviewed workflow")
        if path.suffix == ".smali" and item["beforeSha256"] is not None:
            before_path = located(item["beforeFile"])
            before, after = before_path.read_bytes(), path.read_bytes()
            require(digest(before) == item["beforeSha256"], "Host preimage is not previous release input")
            require(method_delta(before, after) == item["methods"], "Exact method overlay differs: " + relative)
            require(digest(outside_methods(before).encode()) == item["outsideMethodsBeforeSha256"],
                    "Before host fields/annotations hash differs: " + relative)
            require(digest(outside_methods(after).encode()) == item["outsideMethodsAfterSha256"],
                    "After host fields/annotations hash differs: " + relative)
    return sorted(actual)


def check_historical_hosts(plan):
    manifest_path = ROOT / "patches/logging-hosts/manifest.json"
    hosts = read_json(manifest_path)
    require(len(hosts["files"]) == 6, "Expected six historical hosts")
    protected = {str(manifest_path): sha(manifest_path)}
    changes = {i["path"]: i for i in plan["allowedChanges"]}
    overlays = []
    for item in hosts["files"]:
        snapshot = located(item["path"], ROOT / "patches/logging-hosts")
        current = located(item["path"], ROOT / "target/decoded")
        require(sha(snapshot) == item["sha256"], "Historical host snapshot changed")
        protected[str(snapshot)] = sha(snapshot)
        if sha(current) != item["sha256"]:
            overlay = changes.get(item["path"])
            require(overlay is not None and overlay["beforeSha256"] == item["sha256"],
                    "Historical host differs without explicit overlay: " + item["path"])
            require(method_delta(snapshot.read_bytes(), current.read_bytes()) == overlay["methods"],
                    "Historical method overlay differs")
            overlays.append(item["path"])
        protected[str(current)] = sha(current)
    snapshot = located(hosts["snapshot"]["path"])
    require(sha(snapshot) == hosts["snapshot"]["sha256"], "Historical method snapshot changed")
    # Replay the original snapshot check against preserved hosts, not overlaid target.
    import snapshot_log_methods
    original_root = snapshot_log_methods.ROOT
    try:
        snapshot_log_methods.ROOT = ROOT / "patches/logging-hosts"
        require(snapshot_log_methods.capture() == read_json(snapshot),
                "Historical snapshot methods/generator/selection no longer match")
    finally:
        snapshot_log_methods.ROOT = original_root
    protected[str(snapshot)] = sha(snapshot)
    return protected, overlays


def check_feature_generation(plan):
    record = plan["featureGeneration"]
    path = located(record["report"])
    require(sha(path) == record["sha256"], "Feature generation report changed/unreviewed")
    report = read_json(path)
    require(report["schema"] == "feature-generation-report-v1" and report["status"] == "passed", "Feature generation failed")
    require(report["inputsUnchanged"] and not report["stubInDex"], "Feature generation inputs/stubs invalid")
    require(all(c["exitCode"] == 0 for c in report["commands"]), "Feature generation command failed")
    require(not report["closure"]["unresolvedClasses"] and not report["staticChecks"]["errors"], "Feature closure/static check failed")
    for item in report["sources"] + report["compileOnlyStubs"] + report["hostContracts"]:
        require(sha(located(item["path"])) == item["sha256"], "Generation input changed: " + item["path"])
    excluded = {"target/java/com/hozonauto/multiwindow/roadtest/RoadTestLog.java",
                "target/java/com/hozonauto/multiwindow/roadtest/SrLogStore.java"}
    expected_sources = {p.relative_to(ROOT).as_posix() for p in (ROOT / "target/java").rglob("*.java")
                        if p.relative_to(ROOT).as_posix() not in excluded}
    require(expected_sources == {i["path"] for i in report["sources"]}, "New Java source absent from generation")
    for item in report["generated"]:
        target = located(item["path"])
        generated = located(item["generatedPath"])
        require(sha(target) == sha(generated) == item["sha256"], "Generated smali differs: " + item["path"])
        require(target.parts[len(ROOT.parts) + 2] == "smali_classes3", "Unexpected feature DEX partition")
    require(set(report["dexClasses"]) == {i["class"] for i in report["generated"]}, "Feature class closure differs")
    require(sha(located(report["configuration"]["path"])) == report["configuration"]["sha256"], "Feature configuration changed")
    cfg = read_json(located(report["configuration"]["path"]))
    preserved = cfg.get("preservedHostClasses", [])
    require(preserved == report.get("preservedHostClasses", []), "Preserved host configuration differs")
    # Bind to the supplied plan, including when the caller selected a nondefault
    # release plan. Never reload the default plan to establish this baseline.
    previous_path = located(plan["previousRecord"]["path"])
    require(sha(previous_path) == plan["previousRecord"]["sha256"], "Preserved host baseline record changed")
    previous = read_json(previous_path)
    require(previous["id"] == plan["previousRecord"]["buildId"], "Preserved host baseline ID differs")
    old = file_map(previous)
    overlays = {item["path"]: item for item in plan["allowedChanges"]}
    host_paths, host_owners = set(), set()
    source_owners = {"L" + item["path"][len("target/java/"):-5] for item in report["sources"]}
    for item in preserved:
        path = located(item["path"])
        require(path.is_relative_to(ROOT / "target/decoded" / cfg["dexPartition"]), "Preserved host partition differs")
        owner, _ = parse_methods(path.read_bytes())
        require(owner == item["class"] and any(owner.startswith("L" + p) for p in cfg["packagePrefixes"]), "Preserved host owner/scope differs")
        require(not any(owner == p + ";" or owner.startswith(p + "$") for p in source_owners), "Generated class family cannot be preserved")
        require(item["path"] not in host_paths and owner not in host_owners, "Duplicate preserved host")
        require(sha(path) == item["sha256"], "Preserved host bytes changed")
        relative = path.relative_to(ROOT / "target/decoded").as_posix()
        require(relative in old, "Preserved host absent from previous release")
        if old[relative] != item["sha256"]:
            overlay = overlays.get(relative)
            require(overlay is not None and overlay["beforeSha256"] == old[relative]
                    and overlay["afterSha256"] == item["sha256"], "Preserved host has unreviewed overlay")
        host_paths.add(item["path"]); host_owners.add(owner)
    generated_paths = {item["path"] for item in report["generated"]}
    require(not generated_paths & host_paths and not set(report["dexClasses"]) & host_owners, "Generated/host collision")
    destination = ROOT / "target/decoded" / cfg["dexPartition"]
    existing = {p.relative_to(ROOT).as_posix() for prefix in cfg["packagePrefixes"] for p in (destination / prefix).rglob("*.smali")}
    require(existing == generated_paths | host_paths, "Feature package inventory differs")
    require(sha(located(report["driver"]["path"])) == report["driver"]["sha256"], "Disassembly driver changed")
    for item in report["tools"].values():
        require(sha(Path(item["path"])) == item["sha256"], "Generation tool changed")
    for script, expected in report["generatorScripts"].items():
        require(sha(located(script)) == expected, "Generation script changed; regenerate: " + script)
    return report


def load_normalizer(baseline, canonical_smali):
    node = next(n for n in ast.parse(baseline["normalizedSource"]).body
                if isinstance(n, ast.FunctionDef) and n.name == "normalized")
    namespace = {"re": re, "canonical_smali": canonical_smali}
    exec(compile(ast.Module(body=[node], type_ignores=[]), "historical-normalizer", "exec"), namespace)
    return namespace["normalized"]


def canonical_class(data, normalized, canonical_smali):
    owner, methods = parse_methods(data)
    outside = canonical_smali(outside_methods(data))
    return owner, outside, {s: normalized(m["text"], s)[0] for s, m in methods.items()}


def verify_archive_changes(plan, previous_apk, final_apk):
    import zipfile
    # Every non-DEX, non-signature payload entry is covered, including all resources,
    # assets, Manifest and native libraries. ZIP compression/timestamps do not count.
    def entries(path):
        with zipfile.ZipFile(path) as archive:
            names = archive.namelist()
            require(len(names) == len(set(names)), "Duplicate ZIP entry")
            return {n: digest(archive.read(n)) for n in names if not n.endswith("/")
                    and not re.fullmatch(r"classes\d*\.dex", n)
                    and not re.fullmatch(r"META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))", n, re.I)}
    before, after = entries(previous_apk), entries(final_apk)
    actual = {n for n in before.keys() | after.keys() if before.get(n) != after.get(n)}
    allowed = {i["path"]: i for i in plan["allowedArchiveChanges"]}
    require(len(allowed) == len(plan["allowedArchiveChanges"]) and actual == allowed.keys(),
            "Final APK payload/resources differ outside exact archive allowlist: " + str(sorted(actual)))
    for name, item in allowed.items():
        require(before.get(name) == item["beforeSha256"] and after.get(name) == item["afterSha256"],
                "Unreviewed APK entry hash: " + name)
    return sorted(actual)


def describe_changes(plan, previous):
    """Observation only. Never set reviewed=true or write release-plan.json."""
    old, current = file_map(previous), current_inputs()
    changes = []
    for relative in sorted(old.keys() | current.keys()):
        if old.get(relative) == current.get(relative):
            continue
        item = {"path": relative, "beforeSha256": old.get(relative), "afterSha256": current.get(relative)}
        if relative.endswith(".smali") and old.get(relative):
            candidates = [ROOT / "patches/logging-hosts" / relative,
                          ROOT / "metadata/release-preimages" / previous["id"] / relative]
            before = next((p for p in candidates if p.is_file() and sha(p) == old[relative]), None)
            if before:
                after = ROOT / "target/decoded" / relative
                item.update({"beforeFile": before.relative_to(ROOT).as_posix(),
                             "methods": method_delta(before.read_bytes(), after.read_bytes()),
                             "outsideMethodsBeforeSha256": digest(outside_methods(before.read_bytes()).encode()),
                             "outsideMethodsAfterSha256": digest(outside_methods(after.read_bytes()).encode())})
            else:
                item["requiresTrustedPreimage"] = True
        changes.append(item)
    return {"notice": "Observed differences only; coordinator must review and explicitly authorize each entry.",
            "previousRelease": previous["id"], "observedChanges": changes}


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--plan", default="metadata/release-plan.json")
    parser.add_argument("--describe-changes", action="store_true")
    args = parser.parse_args()
    try:
        require(not sys.flags.optimize, "Do not run with -O")
        config = read_json(ROOT / "metadata/local-tools.json")
        require(Path(sys.executable).resolve() == Path(config["python"]).resolve(), "Use fixed Python")
        _, plan, previous = load_plan(args.plan, ready=not args.describe_changes)
        if args.describe_changes:
            print(json.dumps(describe_changes(plan, previous), ensure_ascii=False, indent=2))
        else:
            changed = check_changes(plan, previous)
            _, overlays = check_historical_hosts(plan)
            features = check_feature_generation(plan)
            print(json.dumps({"exactAllowedChanges": changed, "historicalHostOverlays": overlays,
                              "featureClasses": features["dexClasses"]}, ensure_ascii=False, indent=2))
    except (OSError, ValueError, KeyError) as error:
        print("Stopped: " + str(error), file=sys.stderr)
        sys.exit(2)
