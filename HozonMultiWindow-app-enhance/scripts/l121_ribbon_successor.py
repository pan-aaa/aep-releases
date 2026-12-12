"""Explicit 121 ribbon successor input adapter candidate; no builder implementation.

The old direct121/optimization identities remain owned by their original loaders.
This adapter requires a separately pinned fresh binding and exact one-class
selection successor. It never invents capture, producer, or final APK evidence.
"""
import copy, hashlib, io, json
from pathlib import Path

ROOT = Path("E:/muwindown/HozonMultiWindow-app-enhance")
ASSEMBLY = Path("E:/muwindown/.work/desktop-statusbar-parity/out/full-statusbar-r5-20261202")
PARENT = {"path": "metadata/profiles/shared/legacy121/current.json",
          "sha256": "5f573d636933b45ddedc77d2d8d9f07eb568ff2a4683a5fb86a7da00c9d94f52"}
MAIN = "target/decoded/smali_classes3/com/hozonauto/multiwindow/sr/LaneRibbonShadow.smali"
OFF = "4af39ba141d2a7da867bf7a7a614a4b4549c3a54cd2a93a667224571da358edc"
ON = "8867ccfd7f4f0cfda134e09dd5f7b2d63f21fb81daaf0b95f387242224ac730e"
FRESH = Path("E:/muwindown/日志/分析/色带调研/L实施准备/121-successor-candidate-20261204/fresh121/input.json")

def sha(path): return hashlib.sha256(Path(path).read_bytes()).hexdigest()
def read(path): return json.loads(Path(path).read_text(encoding="utf-8-sig"))
def bound(item):
    from producer_outputs import plain
    path = plain(item["path"])
    assert sha(path) == item["sha256"], str(path)
    if "bytes" in item: assert path.stat().st_size == item["bytes"]
    return path

def selection_successor(binding):
    """Project exactly one after hash; preserve all parent source/operation gates."""
    import package_inputs_legacy121 as package
    assert binding["parent"] == PARENT
    parent = package.load_profile(ROOT, "full", PARENT)
    assert not parent["unmigratedProviders"]
    delta = binding["override"]
    assert set(delta) == {"path", "selectedAfterSha256", "afterSha256", "provider", "java", "assemblyEvidence"}
    assert delta["path"] == MAIN and delta["selectedAfterSha256"] == OFF and delta["afterSha256"] == ON
    source = bound(delta["provider"]); assert sha(source) == ON
    java = bound(delta["java"]); assert b"ENABLED = true" in java.read_bytes()
    receipt = read(bound(delta["assemblyEvidence"]))
    commands = [r for r in receipt["commands"] if r["label"] == "LaneRibbonShadow"]
    assert len(commands) == 1 and commands[0]["exitCode"] == 0 and commands[0]["sourceSha256"] == ON
    result = copy.deepcopy(parent)
    changed = []
    for label, rows in [("changes", result["data"]["changes"]["changes"]),
                        *[(name, result["data"]["components"][name])
                          for name in ("decodedOperations", "sourceOnlyOperations", "generated")]]:
        for row in rows:
            if row["path"] == MAIN:
                assert row["afterSha256"] == OFF
                row["afterSha256"] = ON; changed.append(label)
    assert changed.count("changes") == 1 and len(changed) == 2
    result["operations"] = result["data"]["changes"]["changes"]
    assert result["data"]["generatedTargets"][MAIN] == OFF
    result["data"]["generatedTargets"][MAIN] = ON
    provider = result["providers"][MAIN.casefold()]
    assert provider["source"]["sha256"] == OFF
    provider["source"] = {"path": str(source), "sha256": ON}
    assert len(result["operations"]) == 350 and len(result["data"]["generatedTargets"]) == 288
    result["successor"] = binding
    return result

def load(path, pin):
    path = Path(path)
    assert path == FRESH and path.is_absolute() and sha(path) == pin
    return Inputs(path, read(path))

def capture_inputs(direct, pin):
    """Read the real fresh execution inputs; no output or lock is created here."""
    import os
    assert type(direct) is Inputs and direct.path == FRESH and sha(direct.path) == pin
    assert not direct.audit.exists(), "Fresh audit required before producer"
    protected = {}
    for item in direct.binding["protectedFiles"]:
        source = bound(item)
        assert str(source) not in protected, "Repeated protected file"
        protected[str(source)] = item["sha256"]
    assert protected == direct.binding["protectedHashes"]
    environment = {name: os.environ.get(name) for name in direct.command["environment"]}
    assert environment == direct.command["environment"], "Fresh command environment differs"
    build = direct.binding["buildId"]
    assert not any((ROOT / "out" / (build + suffix)).exists() for suffix in (".apk", ".json", ".aep", ".aep.json"))
    out = {}
    for item in (ROOT / "out").iterdir():
        if item.is_file():
            info = item.stat(); out[item.name] = {"size": info.st_size, "mtimeNs": info.st_mtime_ns}
    return {"schemaVersion": 1, "kind": "fresh121-before-producer", "buildId": build,
            "bindingSha256": pin, "commandSha256": direct.binding["producerCommand"]["sha256"],
            "environment": environment, "protectedHashes": protected, "outBefore": out}

def capture_before(path, pin):
    """Execution-only entry: preserve the fresh/audit/output gates and exclusive receipt."""
    from producer_outputs import plain
    direct = load(path, pin)
    value = capture_inputs(direct, pin)
    direct.audit.mkdir()
    with plain(direct.audit / "direct121-execution-inputs.json").open("x", encoding="utf-8") as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)

class Inputs:
    def __init__(self, path, binding, final_recovery=None):
        import re
        from release_contract import file_map
        self.path, self.binding = path, binding
        self.final_recovery = final_recovery
        assert binding["kind"] == "fresh-l121-default-on-ribbon-successor"
        assert binding["mainlineMustAcceptFreezeBeforeExecution"] is True
        build = binding["buildId"]
        assert re.fullmatch(r"multiwindow-full-stock30814-20261204-[0-9]{6}", build)
        assert build not in ("multiwindow-full-stock30814-20261203-203620", "multiwindow-full-stock30814-20261203-203720")
        self.plan = read(bound(binding["plan"]))
        if final_recovery:
            replacement = read(bound(final_recovery["subject"]["replacementPlan"]))
            assert {k for k in self.plan.keys() | replacement.keys() if self.plan.get(k) != replacement.get(k)} == {"enhancementRevision"}
            assert replacement["enhancementRevision"] == final_recovery["subject"]["versionFact"]["enhancementRevision"]
            self.plan = replacement
        assert self.plan["buildId"] == build and self.plan["target"] == "stock-30814"
        assert self.plan["featureProfile"] == "full" and self.plan["diagnosticTransport"] == "MWEnhance-logcat-v1"
        assert self.plan["selection"] == PARENT
        self.previous = read(bound(binding["previousRecord"]))
        assert self.previous["id"] == "multiwindow-full-stock30814-20261202-214124"
        self.command = read(bound(binding["producerCommand"]))
        self.contract = read(bound(binding["producerContract"]))
        self.audit = Path(self.contract["audit"])
        assert self.audit.parent == ROOT / ".work" and self.contract["buildId"] == build
        assert self.command["argv"][self.command["argv"].index("--build-id") + 1] == build
        assert Path(self.command["argv"][4]) == ROOT / ".tools/app-enhance/scripts/build_aep.py"
        self.decoded = Path(binding["decodedRoot"])
        assert self.decoded == ASSEMBLY / "target/decoded"
        for name, pin in binding["tools"].items(): self._original_tool(name, pin)
        self.maintained = selection_successor(binding["selectionSuccessor"])
        self.baseline = read(bound(binding["normalizer"]))
        self.compatibility = {"preflight": self.baseline["preflight"],
            "compatibility": self.baseline["preflight"]["compatibility"], "normalizedSource": self.baseline["normalizedSource"]}
        assert binding["previousApk"]["sha256"] == self.previous["sha256"]
        assert binding["previousApk"]["size"] == self.previous["filesize"]
        for key in ("stock", "previousApk"):
            assert Path(binding[key]["path"]).stat().st_size == binding[key]["size"]
        old = file_map(self.previous); expected = read(bound(binding["expectedInputs"]))
        rows = {r["path"]: r for r in self.plan["allowedChanges"]}
        assert len(rows) == 46 and {k for k in old.keys() | expected.keys() if old.get(k) != expected.get(k)} == rows.keys()
        for name, row in rows.items():
            assert row["beforeSha256"] == old.get(name) and row["afterSha256"] == expected.get(name)
            target = self.decoded / name
            assert (sha(target) if target.exists() else None) == row["afterSha256"], name
        assert self.plan["comparisonBaseline"]["apk"] == binding["previousApk"]
        bound(binding["metadata"]); bound(binding["resources"])

    def sources(self, record):
        from release_contract import file_map
        from snapshot_log_methods import parse_methods
        argv = self.command["argv"]
        assert argv.count("--build-time") == 1
        assert argv[argv.index("--build-time") + 1] == self.plan["buildTime"]
        assert record["id"] == self.binding["buildId"] and record["buildTime"] == self.plan["buildTime"]
        generated = []
        for path, pin in self.maintained["data"]["generatedTargets"].items():
            source = self.decoded_file(path); assert sha(source) == pin
            assert file_map(record)[path.removeprefix("target/decoded/")] == pin
            generated.append({"path": path, "class": parse_methods(source.read_bytes())[0], "sha256": pin})
        assert len(generated) == 288
        dep = read(bound(self.binding["loggerSelection"])); assert len(dep["generated_smali"]) == 4
        for row in dep["generated_smali"]: assert sha(self.decoded_file(row["path"])) == row["sha256"]
        return self.maintained, {"generated": generated}, dep

    def decoded_file(self, value):
        relative = value.removeprefix("target/decoded/")
        return self.decoded / self.binding.get("hostLocators", {}).get(relative, relative)

    def partition(self, owner, features):
        path = next(r["path"] for r in features["generated"] if r["class"] == owner)
        part = path.removeprefix("target/decoded/").split("/", 1)[0]
        return ("classes" if part == "smali" else part.replace("smali_", "")) + ".dex"

    def oem(self, maintained, current):
        from legacy121_release import validate_oem_selection_inputs
        assert maintained == self.maintained
        return validate_oem_selection_inputs(ASSEMBLY, self.plan, current, {"profile": "full"},
            ROOT / PARENT["path"], maintained_successor=self.maintained,
            successor_binding=self.binding["selectionSuccessor"])

    def historical(self, hosts):
        from release_contract import file_map
        rows = self.binding["historicalHosts"]; old = file_map(self.previous)
        assert len(rows) == len(hosts["files"]) == 6
        assert {r["class"] for r in rows} == {r["class"] for r in hosts["files"]}
        protected = {}; overlays = []
        changes = {r["path"]: r for r in self.plan["allowedChanges"]}
        for row in rows:
            assert old[row["path"]] == row["previousInputSha256"]
            assert sha(self.decoded / row["path"]) == row["assemblySha256"]
            if row["previousInputSha256"] != row["assemblySha256"]:
                change = changes[row["path"]]
                assert change["beforeSha256"] == row["previousInputSha256"] and change["afterSha256"] == row["assemblySha256"]
                overlays.append(row["path"])
            protected[str(self.decoded / row["path"])] = row["assemblySha256"]
        return protected, overlays

    def exact_outside(self, owner, before, source, final):
        rows = read(bound(self.binding["outsideStructures"]))
        matches = [r for r in rows if r["owner"] == owner]
        assert len(matches) == 1
        row = matches[0]
        encode = lambda value: json.dumps(value, ensure_ascii=False, sort_keys=True)
        assert encode(before) == encode(row["before"])
        assert encode(source) == encode(final) == encode(row["after"])
        assert sha(bound(row["beforeSource"])) == row["beforeSource"]["sha256"]
        assert sha(self.decoded / row["path"]) == row["afterSha256"]

    def metadata_identity(self, record, metadata):
        assert Path(metadata) == bound(self.binding["metadata"])
        receipt = read(self.audit / "producer-output.json"); actual = Path(receipt["workingRoot"]) / "metadata.json"
        obj = read(metadata); buffer = io.BytesIO(); stream = io.TextIOWrapper(buffer, encoding="utf-8", newline=None)
        stream.write(json.dumps(obj, ensure_ascii=False, indent=2) + "\n"); stream.flush()
        assert read(actual) == obj and actual.read_bytes() == buffer.getvalue() and sha(actual) == record["metadataSha256"]
        assert record["originalApkSha256"] == self.binding["stock"]["sha256"]
        self.metadata_verification = {"input": self.binding["metadata"], "producer": {"path": str(actual), "sha256": sha(actual)}, "exactSerializedBytesEqual": True}

    def resources(self, record, apk):
        import zipfile
        receipt = read(self.audit / "producer-output.json")
        assert Path(record["resourcePreservation"]["path"]) == Path(receipt["workingRoot"]) / "resource-preservation.json"
        fact = read(bound(record["resourcePreservation"])); expected = read(bound(self.binding["archiveExpectation"]))
        assert fact["buildId"] == self.binding["buildId"] and fact["profile"] == "full"
        assert fact["contract"]["sha256"] == self.binding["resources"]["sha256"]
        assert fact["newThirteenUnchanged"] and fact["manifestExactStock"] and fact["unselectedPayloadsUnchanged"]
        assert fact["layoutOverlay"]["compiledLayoutSha256"] == expected["compiledLayoutSha256"]
        assert {"apktool", "signature", "zipalign16K", "finalApkRuntime", "aepCreateSelfCheck", "aepStructure"} <= set(record["checks"])
        with zipfile.ZipFile(apk) as archive:
            assert sorted(n for n in archive.namelist() if n.startswith("res/") and not n.endswith("/")) == expected["resourceMemberSet"]
            for name, pin in expected["expectedResourcePayloads"].items():
                assert hashlib.sha256(archive.read(name)).hexdigest() == pin, name

    def logcat_final(self, classes):
        rows = read(bound(self.binding["logcatAssertions"]))
        for row in rows:
            source, methods, _ = classes[row["owner"]]; text = source.read_text(encoding="utf-8")
            for token in row["required"]: assert token in text, (row["owner"], token)
            for token in row["forbidden"]: assert token not in text, (row["owner"], token)
            for name in row["requiredMethods"]: assert name in methods, (row["owner"], name)
        road = classes["Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;"][1]
        assert ".catch" in road["ssSystemLog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Z"]["text"]
        writer = road["systemWrite(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJJJ)Z"]["text"]
        assert "->codePointAt(I)I" in road["systemChunkEnd(Ljava/lang/String;II)I"]["text"]
        assert "->charCount(I)I" in road["systemChunkEnd(Ljava/lang/String;II)I"]["text"]
        assert "->println(ILjava/lang/String;Ljava/lang/String;)I" in writer and "->tryLock()Z" in writer and ".catch" in writer

    def execution(self):
        from producer_outputs import snapshot, _legacy121_tool_paths
        capture = read(self.audit / "direct121-execution-inputs.json")
        assert capture["kind"] == "fresh121-before-producer" and capture["buildId"] == self.binding["buildId"]
        assert capture["bindingSha256"] == sha(self.path) and capture["commandSha256"] == self.binding["producerCommand"]["sha256"]
        receipt = read(self.audit / "producer-output.json")
        assert receipt["kind"] == "original-build-producer-receipt" and receipt["buildSucceeded"] is True
        assert receipt["buildId"] == self.binding["buildId"] and receipt["contractSha256"] == self.binding["producerContract"]["sha256"]
        assert receipt["workRoot"] == str(self.audit / "build-work") and receipt["signRoot"] == str(self.audit / "sign-work")
        work = Path(receipt["workingRoot"]); assert work.parent == self.audit / "build-work" and work.name.startswith("aep-build-")
        assert read(work / "cleanup-retained.json")["buildSucceeded"] is True
        assert receipt["work"] == snapshot(self.audit / "build-work", ("aep-build.lock",))
        assert receipt["sign"] == snapshot(self.audit / "sign-work")
        expected = {str(ROOT / ".tools/app-enhance/scripts" / n) for n in ("producer_outputs.py", "build_aep.py", "sign_apk.py")}
        expected |= _legacy121_tool_paths(self.command["argv"])
        assert set(receipt["tools"]) == expected
        for name, pin in receipt["tools"].items():
            assert pin == self.binding["tools"][name]
            self._original_tool(name, pin)
        lock = Path(receipt["releasedLockToVerify"]); assert lock == self.audit / "build-work/aep-build.lock"
        import msvcrt
        with lock.open("r+b") as stream:
            msvcrt.locking(stream.fileno(), msvcrt.LK_NBLCK, 1); stream.seek(0); msvcrt.locking(stream.fileno(), msvcrt.LK_UNLCK, 1)
        assert capture["protectedHashes"] == self.binding["protectedHashes"] and capture["environment"] == self.command["environment"]
        return {"buildId": self.binding["buildId"], "releasePlan": str(self.path), "releasePlanSha256": sha(self.path),
                "environment": capture["environment"], "protectedHashes": self._verification_protected(capture["protectedHashes"]), "outBefore": capture["outBefore"]}


    def _original_tool(self, name, original_pin):
        if not self.final_recovery or name not in self.final_recovery['subject']['toolDeltas']:
            assert sha(name) == original_pin, name
            return
        delta = self.final_recovery['subject']['toolDeltas'][name]
        assert delta['before']['sha256'] == original_pin
        assert sha(bound(delta['before'])) == original_pin
        assert Path(delta['after']['path']) == Path(name)
        assert sha(name) == delta['after']['sha256']

    def _verification_protected(self, original):
        if not self.final_recovery: return original
        result = dict(original)
        subject = self.final_recovery['subject']
        for name, delta in subject['toolDeltas'].items():
            assert result[name] == delta['before']['sha256']
            self._original_tool(name, result[name])
            result[name] = delta['after']['sha256']
        original_evidence = [subject[k] for k in ('originalInput', 'originalPlan', 'metadata',
            'originalCapture', 'originalProducerReceipt', 'originalFreeze', 'originalAcceptance')]
        before_tools = [delta['before'] for delta in subject['toolDeltas'].values()]
        for item in original_evidence + before_tools + [subject['replacementPlan'], subject['priorPlan'], subject['priorInput'],
                     subject['originalFailedFinalResult'], subject['originalSlotRelease'],
                     self.final_recovery['review'], self.final_recovery['_control']]:
            path = bound(item)
            assert str(path) not in result or result[str(path)] == item['sha256']
            result[str(path)] = item['sha256']
        return result


def load_final_recovery(path, pin, control_path, control_pin):
    """Original capture/producer stay immutable; only accepted verifier facts migrate."""
    from producer_outputs import plain
    control_path = plain(control_path)
    assert sha(control_path) == control_pin
    recovery = read(control_path)
    assert set(recovery) == {'schemaVersion', 'kind', 'subject', 'review'}
    assert recovery['schemaVersion'] == 1 and recovery['kind'] == 'l121-original-full-final-only-recovery'
    subject = recovery['subject']
    canonical = json.dumps(subject, ensure_ascii=False, sort_keys=True, separators=(',', ':')).encode('utf-8')
    review = read(bound(recovery['review']))
    assert review['decision'] == 'accepted-original-full-final-only-recovery'
    assert review['reviewerThreadId'] == '01a233ef-7539-72f3-abcc-913539563662'
    assert review['executorThreadId'] != review['reviewerThreadId']
    assert review['subjectSha256'] == hashlib.sha256(canonical).hexdigest()
    assert review['buildId'] == subject['buildId']
    assert Path(path) == FRESH == Path(subject['originalInput']['path'])
    assert sha(path) == pin == subject['originalInput']['sha256']
    binding = read(path)
    assert binding['plan'] == {k:v for k,v in subject['originalPlan'].items() if k in ('path','sha256')}
    assert binding['metadata'] == {k:v for k,v in subject['metadata'].items() if k in ('path','sha256')}
    original_plan = read(bound(subject['originalPlan']))
    prior = read(bound(subject['priorPlan']))
    prior_input = read(bound(subject['priorInput']))
    assert prior_input['plan']['sha256'] == subject['priorPlan']['sha256']
    assert Path(prior_input['plan']['path']) == Path(subject['priorPlan']['path'])
    assert prior_input['metadata'] == binding['metadata']
    expected = subject['versionFact']
    assert set(expected) == {'productVersion', 'enhancementRevision'}
    assert expected == {k:prior[k] for k in expected}
    metadata = read(bound(subject['metadata']))
    assert expected['productVersion'] == original_plan['productVersion'] == metadata['description'].splitlines()[0] == metadata['offlineAepLabel']['productVersion']
    revisions = [line.removeprefix('【增强修订】') for line in metadata['description'].splitlines() if line.startswith('【增强修订】')]
    assert revisions and revisions[0] == expected['enhancementRevision']
    assert 'enhancementRevision' not in original_plan
    assert subject['buildId'] == binding['buildId'] == original_plan['buildId']
    audit = Path(read(bound(binding['producerContract']))['audit'])
    assert Path(subject['originalAudit']) == audit
    assert read(bound(subject['originalAcceptance']))['decision'] == 'accepted-for-original-capture-producer-finalVerifier'
    bound(subject['originalFreeze'])
    for key, name in [('originalCapture','direct121-execution-inputs.json'), ('originalProducerReceipt','producer-output.json')]:
        assert bound(subject[key]) == audit/name
    assert read(bound(subject['originalFailedFinalResult']))['actualExitCode'] == 1
    released = read(bound(subject['originalSlotRelease']))
    assert [x['actualExitCode'] for x in released['stages']] == [0, 0, 1]
    assert released['heavySlotReleased'] and released['osBuildLockReleased'] and not released['processHeld']
    assert set(subject['toolDeltas']) == {str(ROOT/'scripts/verify_release.py'), str(ROOT/'scripts/l121_ribbon_successor.py')}
    for name, delta in subject['toolDeltas'].items():
        assert delta['before']['sha256'] == binding['tools'][name]
        bound(delta['before']); assert Path(delta['after']['path']) == Path(name)
        assert sha(name) == delta['after']['sha256']
    output = plain(subject['verificationOutput'])
    assert output.parent == audit and output.name == 'final-only-schema-r1' and not output.exists()
    producer = read(audit/'producer-output.json')
    record = read(ROOT/'out'/(subject['buildId']+'.json'))
    assert producer['buildSucceeded'] is True
    assert record['sha256'] == subject['artifacts'][0]['sha256']
    assert record['aep']['sha256'] == subject['artifacts'][1]['sha256']
    assert len(subject['artifacts']) == 4
    assert [Path(item['path']) for item in subject['artifacts']] == [
        ROOT/'out'/record['apk'], ROOT/'out'/record['aep']['file'],
        ROOT/'out'/(subject['buildId']+'.json'), ROOT/'out'/(subject['buildId']+'.aep.json')]
    for item in subject['artifacts']:
        artifact = plain(item['path'])
        assert artifact.parent == ROOT/'out' and artifact.stat().st_size == item['size']
        if artifact.suffix == '.json': assert sha(artifact) == item['sha256']
    recovery['_control'] = {'path':str(control_path), 'sha256':control_pin}
    direct = Inputs(Path(path), binding, final_recovery=recovery)
    direct.verification_output = output
    return direct
