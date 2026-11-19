"""Independent source-review parsing only; writes receipts in this directory."""
from pathlib import Path
import ast
import difflib
import hashlib
import json
import re

OUT = Path(__file__).resolve().parent
ROOT = OUT.parents[3]
AUTHOR = ROOT / "patches/oem-coldstart-compat-20261119/author-r2"
pins = {}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def pin(path, role, expected=None):
    path = path.resolve()
    data = path.read_bytes()
    digest = sha(data)
    if expected is not None:
        assert digest == expected, (str(path), digest, expected)
    relative = path.relative_to(ROOT).as_posix()
    entry = pins.setdefault(relative, dict(path=relative, bytes=len(data), sha256=digest, roles=[]))
    assert entry["sha256"] == digest
    if role not in entry["roles"]:
        entry["roles"].append(role)
    return data


def load(path, role, expected=None):
    return json.loads(pin(path, role, expected))


seal = load(AUTHOR / "SOURCE-SEAL.json", "source-seal",
            "58c7ae9d996578b23a0b1e55716093da0bcc0adb058a16c14b252da2453f9c96")
inputs = load(AUTHOR / "INPUTS.json", "sealed-inputs",
              "68c9b48c5c3df65abca6623b916bd444776280392a59435023a851f1e3b1c5f4")
assert seal["sources"] == 50 and seal["hostClasses"] == 3
for group in ("sourceInputs", "hostInputs", "watchedFiles", "baselineReceipts", "designInputs"):
    for row in inputs[group]:
        data = pin(ROOT / row["path"], group, row["sha256"])
        assert len(data) == row["bytes"]
assert len(inputs["sourceInputs"]) == 49 and len(inputs["hostInputs"]) == 3
excluded_loggers = {"target/java/com/hozonauto/multiwindow/roadtest/RoadTestLog.java",
                    "target/java/com/hozonauto/multiwindow/roadtest/SrLogStore.java"}
assert {p.relative_to(ROOT).as_posix() for p in (ROOT / "target/java").rglob("*.java")} - excluded_loggers == {
    row["path"] for row in inputs["sourceInputs"]}
for path in excluded_loggers:
    pin(ROOT / path, "generator-excluded-logging-source")
for group, count in (("sourceClosure", 50), ("hostClosure", 3)):
    assert len(seal[group]) == count
    for row in seal[group]:
        data = pin(ROOT / row["path"], group, row["sha256"])
        assert len(data) == row["bytes"]
assert {p.relative_to(ROOT).as_posix() for p in (AUTHOR / "candidate/target").rglob("*") if p.is_file()} == {
    row["path"] for group in ("sourceClosure", "hostClosure") for row in seal[group]}

baselines = {row["path"]: row for row in inputs["sourceInputs"] + inputs["hostInputs"]}
changes, parts = [], []
for row in seal["sourceClosure"] + seal["hostClosure"]:
    dst = ROOT / row["path"]
    rel = dst.relative_to(AUTHOR / "candidate").as_posix()
    baseline = baselines.get(rel)
    src = ROOT / rel
    if baseline is None:
        assert not src.exists()
        before = []
    else:
        before = src.read_text(encoding="utf-8").splitlines(True)
        if sha(dst.read_bytes()) == baseline["sha256"]:
            continue
    changes.append(dict(productionPath=rel,
                        baselineSha256=None if baseline is None else baseline["sha256"],
                        candidatePath=row["path"], candidateSha256=row["sha256"]))
    parts.extend(difflib.unified_diff(before, dst.read_text(encoding="utf-8").splitlines(True),
                                    fromfile=rel if baseline else "/dev/null", tofile=row["path"]))
assert changes == seal["changedFiles"]
assert len(changes) == 5
assert "".join(parts).encode("utf-8") == pin(AUTHOR / "CANDIDATE.diff", "reconstructed-full-diff", seal["diffSha256"])
assert seal["inputsSha256"] == sha((AUTHOR / "INPUTS.json").read_bytes())
pin(AUTHOR / "DESIGN.md", "sealed-design", seal["designSha256"])
pin(AUTHOR / "REVIEW-NOTES.md", "sealed-obligations", seal["reviewNotesSha256"])
pin(AUTHOR / "seal_candidate.py", "read-only-reviewed-sealer")

# Execute only extracted parser definitions; no module top level or command entry point.
namespace = {"hashlib": hashlib, "re": re}
for rel, names in (("scripts/snapshot_log_methods.py", {"sha256", "parse_methods"}),
                   ("scripts/smali_static_checks.py", {"definition"})):
    source = pin(ROOT / rel, "extracted-read-only-parser").decode("utf-8-sig")
    tree = ast.parse(source)
    chosen = [node for node in tree.body if isinstance(node, ast.FunctionDef) and node.name in names]
    assert {node.name for node in chosen} == names
    exec(compile(ast.Module(body=chosen, type_ignores=[]), "<extracted-source-review-parser>", "exec"), namespace)
definition = namespace["definition"]

host_methods = []
selected_methods = []
for change in changes:
    if not change["productionPath"].endswith(".smali"):
        continue
    before = definition((ROOT / change["productionPath"]).read_bytes())
    after = definition((ROOT / change["candidatePath"]).read_bytes())
    assert before["owner"] == after["owner"]
    assert before["fields"] == after["fields"]
    old, new = before["methods"], after["methods"]
    removed = sorted(set(old) - set(new))
    added = sorted(set(new) - set(old))
    changed = sorted(key for key in set(old) & set(new)
                     if old[key]["text"].replace("\r\n", "\n") != new[key]["text"].replace("\r\n", "\n"))
    assert not removed
    if change["productionPath"].endswith("MediaStatusManager.smali"):
        assert changed == sorted(["onMediaServiceConnected()V", "unBindMediaServer()V",
                                  "lambda$onMediaServiceConnected$2$MediaStatusManager()V"])
        assert len(added) == 5
    else:
        assert not added and len(changed) == (2 if "$3" in change["productionPath"] else 1)
    host_methods.append(dict(owner=after["owner"], originalMethods=len(old), candidateMethods=len(new),
                             added=added, changed=changed, removed=removed,
                             unchangedMethods=len(set(old) & set(new)) - len(changed),
                             methodTextComparison="Only CRLF/LF normalized; no instructions or declarations normalized",
                             fieldsUnchanged=True))
    selected_methods.extend((after["owner"], key, new[key]) for key in added + changed)

# Bounded syntax/operand inspection only; no assembly, generated-code validation or ART execution.
operand_counts = dict(methods=0, instructions=0, invokes=0, registerOperands=0)
operand_issues = []


def type_words(text):
    types = re.findall(r"\[*(?:L[^;]+;|[BCDFIJSZ])", text)
    assert "".join(types) == text, text
    return sum(2 if item in ("J", "D") else 1 for item in types)


for owner, signature, method in selected_methods:
    operand_counts["methods"] += 1
    parameters = type_words(signature.split("(", 1)[1].split(")", 1)[0])
    parameters += 0 if "static" in method["declaration"].split() else 1
    frame = re.search(r"(?m)^\s*\.locals\s+(\d+)", method["text"])
    assert frame, (owner, signature)
    local = int(frame[1])
    total = local + parameters

    def physical(value):
        return int(value[1:]) + (local if value[0] == "p" else 0)

    previous = None
    for raw in method["text"].splitlines()[1:-1]:
        line = re.sub(r'"(?:\\.|[^"\\])*"', '""', raw).split("#", 1)[0].strip()
        if not line or line.startswith((".", ":")):
            continue
        operand_counts["instructions"] += 1
        opcode = line.split()[0]
        operand_text = line.split("},", 1)[0] if opcode.startswith("invoke-") else line.split(";->", 1)[0]
        operand_text = operand_text.split(", L", 1)[0]
        registers = re.findall(r"\b[vp]\d+\b", operand_text)
        operand_counts["registerOperands"] += len(registers)
        if any(not 0 <= physical(register) < total for register in registers):
            operand_issues.append([owner, signature, line, "frame"])
        invocation = re.match(r"(invoke-[\w/-]+)\s+\{([^}]*)\},\s+(L[^;]+;|\[[^ ]+)->([^\s]+)", line)
        if invocation:
            operand_counts["invokes"] += 1
            kind, supplied, target, member = invocation.groups()
            assert "/range" not in kind  # Every added/changed host invocation uses 35c.
            actual = [physical(value.strip()) for value in supplied.split(",") if value.strip()]
            expected = type_words(member.split("(", 1)[1].split(")", 1)[0])
            expected += 0 if kind.startswith("invoke-static") else 1
            if len(actual) != expected or len(actual) > 5 or any(value > 15 for value in actual):
                operand_issues.append([owner, signature, line, "invoke-slots"])
        if opcode.startswith("move-result"):
            if previous is None or not previous.startswith("invoke-"):
                operand_issues.append([owner, signature, line, "move-result-adjacency"])
            else:
                result = previous.rsplit(")", 1)[-1]
                wanted = "move-result-wide" if result in ("J", "D") else "move-result-object" if result.startswith(("L", "[")) else "move-result"
                if result == "V" or opcode != wanted:
                    operand_issues.append([owner, signature, line, "move-result-kind"])
        field = re.search(r"(L[^;]+;)->([^\s:]+):(\S+)", line)
        if field and opcode.startswith(("iget", "sget", "iput", "sput")):
            if (field[3] == "Z") != ("-boolean" in opcode):
                operand_issues.append([owner, signature, line, "boolean-field-opcode"])
        previous = line
assert not operand_issues, operand_issues

reflection = load(AUTHOR / "REFLECTION-CONTRACTS.json", "reflection-contract-receipt",
                  "bce0a1e4eced996591f1228aa009b4a7ce8feb6732a0d847eec55e241e7a2c65")
for contract in reflection["contracts"]:
    data = pin(ROOT / contract["path"], "independent-reflection-definition", contract["sha256"])
    actual = definition(data)
    assert actual["owner"] == contract["owner"]
    for item in contract["methods"]:
        assert actual["methods"][item["descriptor"]]["declaration"] == item["declaration"]
    for item in contract["fields"]:
        assert actual["fields"][item["descriptor"]] == item["declaration"]
pin(AUTHOR / "verify_reflection.py", "read-only-reviewed-reflection-script")

binding = load(AUTHOR / "CONFIGURATION-BINDING.json", "configuration-binding",
               "d35abc17878dbebd4c434852b7aab405fedd58ce674194bb7369b4feaf82f652")
old_cfg = pin(ROOT / binding["productionConfiguration"]["path"], "configuration-before",
              binding["productionConfiguration"]["sha256"])
new_cfg = pin(ROOT / binding["candidateConfiguration"]["path"], "configuration-candidate",
              "3d1e5909d71cbdfb51290b0c6344aa26c7bd21f7ccf354b28dd784f489961dc3")
assert binding["sourceSealSha256"] == sha((AUTHOR / "SOURCE-SEAL.json").read_bytes())
old_json, new_json = json.loads(old_cfg), json.loads(new_cfg)
differences = []


def compare_json(before, after, path=""):
    assert type(before) is type(after), path
    if isinstance(before, dict):
        assert before.keys() == after.keys(), path
        for key in before:
            compare_json(before[key], after[key], path + ("." if path else "") + key)
    elif isinstance(before, list):
        assert len(before) == len(after), path
        for index, (left, right) in enumerate(zip(before, after)):
            compare_json(left, right, path + f"[{index}]")
    elif before != after:
        differences.append(dict(jsonPath=path, before=before, after=after))


compare_json(old_json, new_json)
assert len(differences) == 4
assert {row["jsonPath"] for row in differences} == {row["jsonPath"] for row in binding["changes"]}
hosts_by_path = {row["productionPath"]: row for row in changes if row["productionPath"].endswith(".smali")}
for row in binding["changes"]:
    host = hosts_by_path[row["path"]]
    assert row["before"] == host["baselineSha256"] and row["after"] == host["candidateSha256"]
    assert {key: row[key] for key in ("jsonPath", "before", "after")} in differences
replaced = old_cfg
for before in {row["before"] for row in differences}:
    subset = [row for row in differences if row["before"] == before]
    assert len({row["after"] for row in subset}) == 1
    assert replaced.count(('"' + before + '"').encode()) == len(subset)
    replaced = replaced.replace(('"' + before + '"').encode(), ('"' + subset[0]["after"] + '"').encode())
assert replaced == new_cfg
config_diff = "".join(difflib.unified_diff(old_cfg.decode().splitlines(True), new_cfg.decode().splitlines(True),
                                        fromfile=binding["productionConfiguration"]["path"],
                                        tofile=binding["candidateConfiguration"]["path"])).encode()
assert config_diff == pin(AUTHOR / "CONFIGURATION.diff", "reconstructed-config-diff", binding["diffSha256"])
pin(AUTHOR / "prepare_configuration.py", "read-only-reviewed-config-script")
for row in binding["preservedEarlierArtifacts"]:
    pin(ROOT / row["path"], "superseded-configuration-artifact", row["sha256"])
for row in old_json["compileOnlyStubs"]:
    pin(ROOT / row["path"], "unchanged-compile-only-stub", row["sha256"])

history_root = ROOT / "patches/oem-coldstart-compat-20261119/author/history/pre-global-split-20261120"
history = load(history_root / "HISTORY-SEAL.json", "preserved-unaccepted-history-seal",
               "b068bd0a98e70c84942df28ef882e261c965b699d0c39829912efc59c68f8cd6")
for row in history["files"]:
    data = pin(history_root / row["path"], "preserved-unaccepted-history", row["sha256"])
    assert len(data) == row["bytes"]
assert {p.relative_to(history_root).as_posix() for p in history_root.rglob("*") if p.is_file()} == {
    "HISTORY-SEAL.json", *(row["path"] for row in history["files"])}

host_dir = ROOT / "target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media"
for name in ("MediaManager.smali", "DockCardMediaHolder.smali", "MediaStatusManager$5.smali",
             "-$$Lambda$MediaStatusManager$gEaox2g3GXvbOy0Uq1FOsHJUxFY.smali",
             "-$$Lambda$MediaStatusManager$fuqRp6TwVdyBQgfJKIJwAWmZo1o.smali",
             "-$$Lambda$MediaStatusManager$6gFyBJDIq6vaJ27umLUK3zg2yBg.smali",
             "-$$Lambda$MediaStatusManager$7_38kNEl6jBbPhHPJ9rqEz-wwFY.smali",
             "-$$Lambda$MediaStatusManager$mU2Qa4A_TXd0Ny_3CpyBlpRe8P0.smali"):
    pin(host_dir / name, "unchanged-ingress-or-ui-contract")
pin(host_dir / "voiceanim/SoundIconViewHelper.smali", "unchanged-helper-contract")
pin(ROOT / "target/decoded/smali_classes3/of/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface.smali", "actual-aidl-contract")

# Reconstruct the entire first-source to second-source increment independently.
previous_author = ROOT / "patches/oem-coldstart-compat-20261119/author"
previous_seal = load(previous_author / "SOURCE-SEAL.json", "previous-rejected-source-seal",
                     "67e4aedc51982ad4936c1a7a254f1d3ec5f0039e07178d9ee9d8cfbb0c68f4f0")
previous_rows = {str((ROOT / row["path"]).relative_to(previous_author / "candidate").as_posix()): row
                 for group in ("sourceClosure", "hostClosure") for row in previous_seal[group]}
increments, increment_diff = [], []
for group in ("sourceClosure", "hostClosure"):
    for row in seal[group]:
        current = ROOT / row["path"]
        rel = current.relative_to(AUTHOR / "candidate").as_posix()
        old = previous_rows[rel]
        pin(ROOT / old["path"], "previous-source-or-host", old["sha256"])
        if row["sha256"] != old["sha256"]:
            increments.append(rel)
            increment_diff.extend(difflib.unified_diff(
                (ROOT / old["path"]).read_text(encoding="utf-8").splitlines(True),
                current.read_text(encoding="utf-8").splitlines(True),
                fromfile=old["path"], tofile=row["path"]))
assert increments == ["target/java/com/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery.java"]
assert "".join(increment_diff).encode() == pin(AUTHOR / "R1-TO-R2.diff", "independently-reconstructed-revision-diff",
    "a742593b38425335968dca15a305889abd2238d1affcff8061ea6bf1949d6235")
revision = load(AUTHOR / "REVISION-DELTA.json", "revision-delta-receipt")
assert revision["changedSourceFiles"] == 1 and revision["hostFilesUnchanged"] and revision["otherSourceFilesUnchanged"]
assert revision["changedSource"]["sha256"] == "324a13ac88b2d5662e0cf7b0f8699ed10536a401e73e5945f06da43709ec7279"
previous_pins = load(OUT.parent / "INITIAL-SOURCE-INPUT-PINS.json", "initial-review-input-pins",
                     "ee4f4be60fe89fa1c56ca1d5525ab37b6bae830b04a4c54b6a0685363eba7101")
for row in previous_pins["inputs"]:
    data = pin(ROOT / row["path"], "preserved-initial-review-input", row["sha256"])
    assert len(data) == row["bytes"]
for name in ("INITIAL-SOURCE-REVIEW.md", "INITIAL-SOURCE-RESULT.json", "INITIAL-SOURCE-STRUCTURE.json"):
    pin(OUT.parent / name, "preserved-initial-review-receipt")
for name in ("REVISION.md", "prepare_revision.py", "prepare_generation.py", "prepare_validation.py",
             "finalize_verification.py", "GENERATION-AUTHORIZATION.json"):
    pin(AUTHOR / name, "r2-fixed-preparation-tool-or-contract")
pin(ROOT / "patches/neta-source-static-20261119/validate_candidate_r2.py", "fixed-validation-template")
previous_binding = binding["previousCorrectBinding"]
pin(ROOT / previous_binding["path"], "previous-correct-configuration-binding", previous_binding["sha256"])
pin(Path(__file__), "independent-review-parser")

structure = dict(status="passed", sourceSealSha256=sha((AUTHOR / "SOURCE-SEAL.json").read_bytes()),
                 productionJava=49, candidateJava=50, changedJava=2, unchangedJava=48,
                 changedHostClasses=3, candidateTargetFiles=53, exactDeclaredChanges=changes,
                 fullDiffReconstructed=True, allSealedInputsCurrent=True,
                 hostMethods=host_methods, syntaxOperandInspection=dict(counts=operand_counts, issues=operand_issues),
                 reflectionContractsIndependentlyMatched=True, configurationChangedValues=differences,
                 configurationOtherBytesRetained=True, historicalFilesPinned=len(history["files"]),
                 r1ToR2ChangedSourceFiles=increments, other49JavaAnd3HostByteEqual=True,
                 preservedInitialReviewInputs=len(previous_pins["inputs"]),
                 generatedCodeInspected=False, assemblyRun=False, testsRun=False, applicationExecuted=False,
                 productionWrites=False, boundary="Source bytes, pure parser extraction, method preservation and bounded operand inspection only. No generated ABI union, assembly/readback, ART/dataflow, timing, device or playback conclusion.")
(OUT / "SOURCE-STRUCTURE.json").write_text(json.dumps(structure, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
(OUT / "SOURCE-INPUT-PINS.json").write_text(json.dumps(dict(date="2026-11-20", inputs=list(pins.values())), ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print(json.dumps(dict(status="passed", pinnedInputs=len(pins), sourceJava=50, hostClasses=3,
                      hostSyntaxMethods=operand_counts["methods"], configurationChanges=len(differences),
                      structureSha256=sha((OUT / "SOURCE-STRUCTURE.json").read_bytes()),
                      inputPinsSha256=sha((OUT / "SOURCE-INPUT-PINS.json").read_bytes()))))
