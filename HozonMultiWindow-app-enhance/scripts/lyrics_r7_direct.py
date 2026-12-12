"""Finite reviewed L r7 Full inputs for the original final-APK verifier.

No builder, signing, AEP implementation or approval creation lives here.
"""
import ast
import hashlib
import io
import json
import os
import re
from pathlib import Path

ROOT = Path("E:/muwindown/HozonMultiWindow-app-enhance")
CONTROL = Path("E:/muwindown/.work/lyrics-production-20261209-r7")
KIND = "lyrics-r7-full-direct-successor"
FREEZE_SHA = "f8634f0f89aec0bc16250d526c171e708b6ea55d8acc6600603f459c6f84149f"
DELEGATION_SHA = "c898b4e6a4bd9e0f9f229529bbe4e87d9d91f7a6c87bb2fb948e33f0bbc1982a"
SUCCESSOR_SHA = "6d7cbf692a0d7478b15dc1056db4255523a4a9830bc4da1d51f0f97667a6a230"
LAUNCH_SUCCESSOR_SHA = "d18931fc708bafa9dca19083872b2ffcce7fca53e61d6ca95075b99d16740b77"
SOURCE_REVIEW_SHA = "c4bdecabca9a97609a0b882fdf0b71f2049385add0df0417279e1b138c034215"
CONSUMERS = {"1.2.1-full": "121", "1.3.1-full": "131"}

def sha(path):
    with Path(path).open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()

def read(path):
    return json.loads(Path(path).read_text(encoding="utf-8-sig"))

def bound(item):
    from producer_outputs import plain
    path = plain(item["path"])
    assert path.is_file() and sha(path) == item["sha256"], ("Changed input", str(path))
    for key in ("size", "bytes"):
        if key in item:
            assert path.stat().st_size == item[key]
    return path

def input_path(consumer):
    assert consumer in CONSUMERS
    return CONTROL / "bindings" / (consumer + ".input.json")

def matches(path, version):
    return any(Path(path) == input_path(key) and value == version for key, value in CONSUMERS.items())

def load(path, pin, version):
    assert matches(path, version) and sha(path) == pin
    return Inputs(Path(path), read(path), version)

def _independent(ref, kind, subject, delegation, tools, role_ref):
    from producer_outputs import seal
    path = bound(ref)
    assert not path.resolve().is_relative_to(ROOT.resolve())
    fact = read(path)
    assert fact["schemaVersion"] == 1 and fact["kind"] == kind and fact["decision"] == "accepted"
    assert fact["subjectSha256"] == seal(subject)
    assert fact["builderId"] == delegation["builderId"]
    assert fact["reviewerId"] != fact["builderId"] and fact["reviewerId"] in delegation["allowedReviewers"]
    assert fact["delegation"]["sha256"] == role_ref["sha256"]
    assert Path(fact["delegation"]["path"]) == Path(role_ref["path"])
    bound(fact["delegation"])
    assert fact["tools"] == tools
    return fact

def _relative(value):
    value = value.replace("\\", "/").removeprefix("target/decoded/")
    assert value and not Path(value).is_absolute() and ".." not in Path(value).parts
    return value

def _outside(data):
    # Execute only the original pure canonical_class definition, pinned as a tool.
    from snapshot_log_methods import parse_methods
    from aep_runtime import canonical_smali
    from release_contract import outside_methods
    tree = ast.parse((ROOT / "scripts/verify_release.py").read_text(encoding="utf-8-sig"))
    node = next(item for item in tree.body if isinstance(item, ast.FunctionDef) and item.name == "canonical_class")
    namespace = {"parse_methods": parse_methods, "outside_methods": outside_methods, "re": re}
    exec(compile(ast.Module(body=[node], type_ignores=[]), "original-canonical-class", "exec"), namespace)
    return namespace["canonical_class"](data, lambda text, signature: (text, []), canonical_smali)[1]

class Inputs:
    r7 = True
    fresh = False
    final_recovery = None

    def __init__(self, path, binding, version):
        from producer_outputs import load_contract
        from release_contract import file_map, current_inputs
        self.path, self.binding, self.version = path, binding, version
        assert binding["schemaVersion"] == 1 and binding["kind"] == KIND
        self.consumer = binding["consumerId"]
        assert self.consumer in CONSUMERS and CONSUMERS[self.consumer] == version
        assert path == input_path(self.consumer)
        self.tools = binding["tools"]
        for name, pin in self.tools.items():
            assert sha(name) == pin, name
        for required in (ROOT / "scripts/verify_release.py", ROOT / "scripts/lyrics_r7_direct.py",
                         ROOT / ".tools/app-enhance/scripts/producer_outputs.py"):
            assert str(required) in self.tools
        assert binding["sourceFreeze"]["sha256"] == FREEZE_SHA
        self.freeze = read(bound(binding["sourceFreeze"]))
        assert binding["sourceReview"]["sha256"] == SOURCE_REVIEW_SHA
        bound(binding["sourceReview"])
        l131_assignment = Path(binding["delegation"]["path"]) == Path('E:\\muwindown\\.work\\l-mainline-20261210-r1\\l131-assignment.json')
        assert l131_assignment or binding["delegation"]["sha256"] in (DELEGATION_SHA, SUCCESSOR_SHA, LAUNCH_SUCCESSOR_SHA)
        if l131_assignment:
            assignment = read(bound(binding["delegation"]))
            assert assignment["kind"] == "mainline-l131-r7-launch-assignment"
            assert assignment["mainline"] == {"threadId": '01a26014-0df0-70e2-a05b-ca14e70faed7', "hostId": "local"}
            assert assignment["assignmentEffective"] is True
            assert assignment["builderId"] != assignment["reviewerId"]
            assert assignment["builderId"] == assignment["builderTarget"] == '01a2602f-a0b2-70e1-b27f-c31a430d323b'
            assert assignment["reviewerId"] == assignment["reviewerTarget"] == '01a26031-2356-7e62-beba-4dd77cae7800'
            assert assignment["reviewerEvidenceRoot"] == 'E:\\muwindown\\.work\\l-double-independent-review-20261210-r1'
            assert assignment["allowedReviewers"] == [assignment["reviewerId"]]
            assert assignment["builderHost"] == assignment["reviewerHost"] == "local"
            assert assignment["scope"] == {"consumerId": "1.3.1-full", "buildId": 'multiwindow-full-05.33.33-20261210-r7-131-full',
                                            "bindingPath": str(path), "sourceFreezeSha256": FREEZE_SHA}
            assert self.consumer == "1.3.1-full" and binding["buildId"] == 'multiwindow-full-05.33.33-20261210-r7-131-full'
            parent = assignment["parentDelegation"]
            assert parent["sha256"] == DELEGATION_SHA
            bound(parent)
        self.delegation = read(bound(binding["delegation"]))
        if binding["delegation"]["sha256"] == LAUNCH_SUCCESSOR_SHA:
            assert Path(binding["delegation"]["path"]) == Path("E:/muwindown/.work/lyrics-launch-time-20261209-r1/delegation-r2.candidate.json")
            assert self.delegation["kind"] == "mainline-l121-r7-launch-time-successor-assignment"
            assert self.delegation["mainline"] == {"threadId": "01a25b1a-2d77-7170-af4f-83bf502bf374", "hostId": "local"}
            assert self.consumer == "1.2.1-full"
            assert binding["buildId"] == "multiwindow-full-stock30814-20261209-r7-121-full"
            assert self.delegation["builderId"] == "01a25b2b-d2ba-77c1-aa9c-41031eaa49e9"
            assert self.delegation["builderTarget"] == self.delegation["builderId"]
            assert self.delegation["reviewerId"] == "01a25b26-9384-7332-ad1b-adaf9224912f"
            assert self.delegation["reviewerTarget"] == self.delegation["reviewerId"]
            assert self.delegation["allowedReviewers"] == [self.delegation["reviewerId"]]
            assert self.delegation["builderHost"] == self.delegation["reviewerHost"] == "local"
            assert self.delegation["assignmentEffective"] is True
            assert self.delegation["reviewAcceptedByAssignment"] is False
            assert self.delegation["fullLaunchAuthorizedByAssignment"] is False
            assert self.delegation["loaderInstallationAuthorizedByAssignment"] is False
            scope = self.delegation["scope"]
            assert scope["consumers"] == [self.consumer] and scope["buildId"] == binding["buildId"]
            assert scope["scopeId"] == "120517afe565051260342864256d23b491dfe3377b528a3b2aec831ac322628d"
            assert Path(scope["controlRoot"]) == CONTROL and Path(scope["bindingPath"]) == path
            assert scope["preserveSourceFreeze"] == FREEZE_SHA and scope["preserveSourceReview"] == SOURCE_REVIEW_SHA
            parent_ref = self.delegation["parentDelegation"]
            assert parent_ref == {"path": "E:/muwindown/.work/lyrics-mainline-production-20261209-r7/reviewer-successor.json", "sha256": SUCCESSOR_SHA}
            parent = read(bound(parent_ref))
            root_ref = self.delegation["rootDelegation"]
            assert root_ref == {"path": "E:/muwindown/.work/lyrics-mainline-production-20261209-r7/delegation.json", "sha256": DELEGATION_SHA}
            assert parent["parentDelegation"] == root_ref
            root_delegation = read(bound(root_ref))
            succession = self.delegation["builderSuccession"]
            assert succession["fromBuilderId"] == parent["builderId"] == root_delegation["builderId"] == "01a255f9-72c4-7ae2-ac7a-b1c422cf3f5c"
            assert succession["toBuilderId"] == self.delegation["builderId"]
            assert succession["explicitlyAuthorizedByMainlineForCandidate"] is True
        if binding["delegation"]["sha256"] == SUCCESSOR_SHA:
            assert self.delegation["kind"] == "mainline-independent-reviewer-successor-assignment"
            assert self.delegation["parentDelegation"]["sha256"] == DELEGATION_SHA
            parent = read(bound(self.delegation["parentDelegation"]))
            assert parent["builderId"] == self.delegation["builderId"]
            assert self.delegation["assignmentEffective"] is True
            assert self.delegation["reviewerId"] in self.delegation["allowedReviewers"]
        subject = dict(binding); subject.pop("executionReview")
        self.review = _independent(binding["executionReview"], "independent-r7-direct-execution-review",
                                   subject, self.delegation, self.tools, binding["delegation"])
        authority = read(bound(binding["releaseAuthority"]))
        if binding["delegation"]["sha256"] == LAUNCH_SUCCESSOR_SHA:
            assert authority["scopeId"] == self.delegation["scope"]["scopeId"]
            assert authority["delegation"] == binding["delegation"]
        assert authority["workspaceRoot"] == str(ROOT) and authority["toolBindings"] == self.tools
        assert authority["builderId"] == self.delegation["builderId"]
        assert authority["allowedReviewers"] == self.delegation["allowedReviewers"]
        authority_subject = dict(authority); authority_subject.pop("reviewEvidence")
        _independent(authority["reviewEvidence"], "independent-direct-input-review",
                     authority_subject, self.delegation, self.tools, binding["delegation"])
        self.contract = load_contract(ROOT, binding["producerContract"]["path"],
                                      binding["producerContract"]["sha256"], authority, [self.delegation])
        self.audit = Path(self.contract["audit"])
        self.build_id, self.build_time = binding["buildId"], binding["buildTime"]
        assert self.contract["buildId"] == self.build_id
        self.plan = read(bound(binding["plan"]))
        self.previous = read(bound(binding["previousRecord"]))
        self.command = read(bound(binding["producerCommand"]))
        self.decoded = Path(binding["decodedRoot"])
        assert self.decoded.is_absolute() and self.decoded.is_dir()
        assert self.plan["buildId"] == self.build_id and self.plan["buildTime"] == self.build_time
        assert self.plan["featureProfile"] == "full"
        self.metadata_path = bound(binding["metadata"])
        self.baseline = read(bound(binding["normalizer"]))
        self.compatibility = {"preflight": self.baseline["preflight"],
                              "compatibility": self.baseline["preflight"]["compatibility"],
                              "normalizedSource": self.baseline["normalizedSource"]}
        self.inputs = {"original": bound(binding["stock"]), "previousApk": bound(binding["previousApk"]),
                       "authorProfile": Path(self._arg("--author-profile"))}
        assert binding["previousApk"]["sha256"] == self.previous["sha256"]
        assert self.inputs["previousApk"].stat().st_size == self.previous["filesize"]
        assert binding["stock"]["sha256"] == self.previous["originalApkSha256"]
        prior_apk = self.plan["comparisonBaseline"]["apk"]
        assert Path(prior_apk["path"]) == self.inputs["previousApk"]
        assert prior_apk["sha256"] == binding["previousApk"]["sha256"]
        assert prior_apk["size"] == self.previous["filesize"]
        self.expected = read(bound(binding["expectedInputs"]))
        assert self.expected == current_inputs(self.decoded)
        self.before = file_map(self.previous)
        providers = read(bound(binding["baselineProviders"]))
        rows = providers["found"] if isinstance(providers, dict) else providers
        self.preimages = {}
        for row in rows:
            relative = _relative(row.get("destination", row.get("path", "")))
            source = Path(row["source"])
            assert relative not in self.preimages and sha(source) == self.before[relative] == row["sha256"]
            self.preimages[relative] = source
        assert set(self.preimages) == set(self.before), "Incomplete baseline provider map"
        self.overlays = read(bound(binding["overlay"]))
        assert len(self.overlays) == 43 and len({row["path"] for row in self.overlays}) == 43
        frozen_consumers = read(bound(self.freeze["consumerOverlays"]))
        frozen = next(row for row in frozen_consumers
                      if row["version"] + "-" + row["profile"] == self.consumer)
        assert frozen["recordSha256"] == binding["previousRecord"]["sha256"]
        frozen_rows = {_relative(row["targetPath"]): row for row in frozen["writes"]}
        assert len(frozen_rows) == 43
        after = dict(self.before)
        for row in self.overlays:
            relative = _relative(row["path"])
            selected = frozen_rows[relative]
            assert row["afterSha256"] == selected["afterSha256"]
            assert row["beforeSha256"] == selected["previousConsumerSha256"]
            assert row["source"]["sha256"] == selected["source"]["sha256"]
            assert bound(row["source"]) == ROOT / selected["source"]["path"]
            assert row["classDescriptor"] == selected["classDescriptor"]
            assert row["beforeSha256"] == self.before.get(relative)
            assert sha(bound(row["source"])) == row["afterSha256"] == sha(self.decoded / relative)
            after[relative] = row["afterSha256"]
        self.assets = read(bound(binding["addedAssets"]))
        for relative, pin in self.assets.items():
            assert _relative(relative) == relative and relative.startswith("assets/")
            assert relative not in after and sha(self.decoded / relative) == pin
            after[relative] = pin
        assert after == self.expected, "Change outside r7 overlay and explicit new assets"
        self.changes = {name for name in self.before.keys() | self.expected.keys()
                        if self.before.get(name) != self.expected.get(name)}
        declared = {row["path"]: row for row in self.plan["allowedChanges"]}
        assert set(declared) == self.changes and len(declared) == len(self.plan["allowedChanges"])
        for name, row in declared.items():
            assert row["beforeSha256"] == self.before.get(name)
            assert row["afterSha256"] == self.expected.get(name) and row["afterSha256"] is not None
        self.maintained = {"profileId": "full", "enhancementId": read(self.metadata_path)["enhancementId"],
                           "expectedInputs": binding["expectedInputs"], "sourceFreeze": binding["sourceFreeze"]}
        self._arguments()

    def _arg(self, flag):
        argv = self.command["argv"]
        assert argv.count(flag) == 1 and argv.index(flag) + 1 < len(argv), flag
        return argv[argv.index(flag) + 1]

    def _arguments(self):
        import sys
        assert not sys.flags.optimize and not os.environ.get("PYTHONOPTIMIZE")
        assert Path(self.command["cwd"]) == ROOT
        config = read(ROOT / "metadata/local-tools.json")
        assert self.command["argv"][:5] == [config["python"], "-X", "utf8", "-B",
                                            str(ROOT / ".tools/app-enhance/scripts/build_aep.py")]
        assert Path(sys.executable).resolve() == Path(config["python"]).resolve()
        values = {"--decoded": str(self.decoded), "--metadata": str(self.metadata_path),
                  "--original-apk": str(self.inputs["original"]),
                  "--build-id": self.build_id, "--build-time": self.build_time,
                  "--work-dir": str(self.audit / "build-work"), "--sign-work-dir": str(self.audit / "sign-work"),
                  "--producer-receipt": str(self.audit / "producer-output.json"),
                  "--producer-contract": str(bound(self.binding["producerContract"])),
                  "--producer-contract-sha256": self.binding["producerContract"]["sha256"],
                  "--framework-source": self.contract["framework"]["path"],
                  "--framework-sha256": self.contract["framework"]["sha256"],
                  "--output-dir": str(ROOT / "out"), "--activation-mode": "vin"}
        for flag, expected in values.items():
            assert self._arg(flag) == expected, (flag, expected)
        assert Path(self._arg("--existing-keystore")) == ROOT / ".local/app-enhance-signing.keystore"
        assert self._arg("--target") == self.plan["target"]
        meta = read(self.metadata_path)
        assert meta["enhancementId"] == self.previous["aep"]["enhancementId"] == self.baseline["preflight"]["enhancementId"]
        assert meta["compatibility"] == self.compatibility["compatibility"]
        assert sha(self.inputs["authorProfile"]) == self.baseline["preflight"]["authorProfileSha256"]
        for key in ("TEMP", "TMP", "TMPDIR"):
            assert self.command["environment"][key] == str(self.audit / "temp")
        assert "-Djava.io.tmpdir=" + str(self.audit / "temp") in self.command["environment"].get("JAVA_TOOL_OPTIONS", "")
        if self.version == "121":
            assert self._arg("--legacy121-profile") == "full"
            assert self._arg("--legacy121-maintenance-root") == str(ROOT)

    def script_pin(self, path):
        path = Path(path)
        if not path.is_absolute():
            path = ROOT / path
        pin = self.tools[str(path)]
        assert sha(path) == pin
        return pin

    def decoded_file(self, value):
        return self.decoded / _relative(value)

    def sources(self, record):
        from release_contract import file_map
        from snapshot_log_methods import parse_methods
        assert record["id"] == self.build_id and record["buildTime"] == self.build_time
        assert file_map(record) == self.expected
        generated = []
        for row in self.overlays:
            relative = _relative(row["path"]); path = self.decoded / relative
            owner = parse_methods(path.read_bytes())[0]
            assert owner == row["classDescriptor"] and sha(path) == row["afterSha256"]
            generated.append({"path": "target/decoded/" + relative, "class": owner, "sha256": row["afterSha256"]})
        dep = read(bound(self.binding["loggerSelection"]))
        assert len(dep["generated_smali"]) == 4
        for row in dep["generated_smali"]:
            assert sha(self.decoded_file(row["path"])) == row["sha256"]
        return self.maintained, {"generated": generated}, dep

    def partition(self, owner, features):
        path = next(row["path"] for row in features["generated"] if row["class"] == owner)
        first = _relative(path).split("/", 1)[0]
        return ("classes" if first == "smali" else first.replace("smali_", "")) + ".dex"

    def check_changes(self, current, record):
        from release_contract import file_map
        assert current == self.expected == file_map(record)
        return sorted(self.changes)

    def removed_owners(self):
        assert not (self.before.keys() - self.expected.keys()), "r7 Full cannot remove any input"
        return {}

    def compare_profile_classes(self, classes, read_class):
        from release_contract import compare_profile_classes
        inherited = dict(self.plan); inherited.pop("diagnosticTransport", None)
        inherited["allowedChanges"] = []
        self.removed_owners()
        return compare_profile_classes(inherited, classes, read_class)

    def historical(self, hosts):
        rows = read(bound(self.binding["historicalHosts"]))
        assert len(rows) == len(hosts["files"]) == 6
        assert {row["class"] for row in rows} == {row["class"] for row in hosts["files"]}
        protected = {}
        for row in rows:
            relative = _relative(row["path"])
            assert relative not in {item["path"] for item in self.overlays}
            assert self.before[relative] == self.expected[relative] == sha(self.decoded / relative)
            assert row["sha256"] == self.before[relative]
            protected[str(self.decoded / relative)] = row["sha256"]
        return protected, []

    def exact_outside(self, owner, before, source, final):
        from snapshot_log_methods import parse_methods
        rows = [row for row in self.overlays if row["classDescriptor"] == owner]
        assert len(rows) == 1
        row = rows[0]; relative = _relative(row["path"])
        assert _outside(self.preimages[relative].read_bytes()) == before
        assert parse_methods(self.preimages[relative].read_bytes())[0] == owner
        assert _outside(self.decoded_file(relative).read_bytes()) == source == final

    def oem(self, maintained, current):
        assert maintained == self.maintained and current == self.expected
        if self.version == "121":
            from package_inputs_legacy121 import stock_inventory
            stock = stock_inventory()
        else:
            stock = read(bound(self.binding["stockDecodedInventory"]))
        old_delta = {name for name in stock.keys() | self.before.keys() if stock.get(name) != self.before.get(name)}
        actual_delta = {name for name in stock.keys() | current.keys() if stock.get(name) != current.get(name)}
        for name in stock.keys() | current.keys():
            assert current.get(name) == self.expected.get(name)
            if name not in self.changes:
                assert current.get(name) == self.before.get(name)
        return {"role": "oem-to-accepted-baseline-plus-exact-r7", "stockDifferences": sorted(actual_delta),
                "inheritedDifferences": sorted(old_delta), "r7Changes": sorted(self.changes), "fullMapVerified": True}

    def metadata_identity(self, record, metadata):
        assert Path(metadata) == self.metadata_path
        receipt = read(self.audit / "producer-output.json")
        actual = Path(receipt["workingRoot"]) / "metadata.json"
        obj = read(metadata); buffer = io.BytesIO(); stream = io.TextIOWrapper(buffer, encoding="utf-8", newline=None)
        stream.write(json.dumps(obj, ensure_ascii=False, indent=2) + "\n"); stream.flush()
        assert actual.read_bytes() == buffer.getvalue() and read(actual) == obj
        assert sha(actual) == record["metadataSha256"]
        assert record["originalApkSha256"] == self.binding["stock"]["sha256"]
        self.metadata_verification = {"input": self.binding["metadata"], "producer": {"path": str(actual), "sha256": sha(actual)},
                                      "exactSerializedBytesEqual": True, "inputSemanticEqual": True}

    def resources(self, record, apk):
        if self.version == "121":
            from l121_ribbon_successor import Inputs as Original121
            return Original121.resources(self, record, apk)
        from release_contract import verify_archive_changes
        result = verify_archive_changes(self.plan, self.inputs["previousApk"], apk)
        assert {"apktool", "signature", "zipalign16K", "finalApkRuntime", "aepCreateSelfCheck", "aepStructure"} <= set(record["checks"])
        return result

    def logcat_final(self, classes):
        from l121_ribbon_successor import Inputs as Original121
        return Original121.logcat_final(self, classes)

    def execution(self):
        from producer_outputs import snapshot, _legacy121_tool_paths
        capture = read(self.audit / ("direct" + self.version + "-execution-inputs.json"))
        assert capture["kind"] == "lyrics-r7-before-producer" and capture["bindingSha256"] == sha(self.path)
        assert capture["buildId"] == self.build_id and capture["commandSha256"] == self.binding["producerCommand"]["sha256"]
        receipt = read(self.audit / "producer-output.json")
        assert receipt["kind"] == "original-build-producer-receipt" and receipt["buildSucceeded"] is True
        assert receipt["decision"] == "proposal-only" and receipt["reviewed"] is False and receipt["runtimeVerified"] is False
        assert receipt["buildId"] == self.build_id and receipt["contractSha256"] == self.binding["producerContract"]["sha256"]
        assert receipt["workRoot"] == str(self.audit / "build-work") and receipt["signRoot"] == str(self.audit / "sign-work")
        work = Path(receipt["workingRoot"]); assert work.parent == self.audit / "build-work" and work.name.startswith("aep-build-")
        assert read(work / "cleanup-retained.json")["buildSucceeded"] is True
        assert receipt["work"] == snapshot(self.audit / "build-work", ("aep-build.lock",))
        assert receipt["sign"] == snapshot(self.audit / "sign-work")
        expected = {str(ROOT / ".tools/app-enhance/scripts" / name) for name in ("producer_outputs.py", "build_aep.py", "sign_apk.py")}
        expected |= _legacy121_tool_paths(self.command["argv"])
        assert set(receipt["tools"]) == expected
        for name, pin in receipt["tools"].items():
            assert pin == self.tools[name] == sha(name)
        lock = Path(receipt["releasedLockToVerify"]); assert lock == self.audit / "build-work/aep-build.lock"
        import msvcrt
        with lock.open("r+b") as stream:
            msvcrt.locking(stream.fileno(), msvcrt.LK_NBLCK, 1); stream.seek(0); msvcrt.locking(stream.fileno(), msvcrt.LK_UNLCK, 1)
        assert capture["environment"] == self.command["environment"] and capture["protectedHashes"] == self.binding["protectedHashes"]
        for name, pin in capture["protectedHashes"].items():
            assert sha(name) == pin
        return {"buildId": self.build_id, "releasePlan": str(self.path), "releasePlanSha256": sha(self.path),
                "environment": capture["environment"], "protectedHashes": capture["protectedHashes"], "outBefore": capture["outBefore"]}

def capture_before(path, pin, version):
    x = load(path, pin, version)
    assert x.audit.is_dir() and {item.name for item in x.audit.iterdir()} == {"temp"}
    assert (x.audit / "temp").is_dir()
    for candidate in (x.audit / "build-work", x.audit / "sign-work", x.audit / "producer-output.json"):
        assert not candidate.exists()
    assert {key: os.environ.get(key) for key in x.command["environment"]} == x.command["environment"]
    for name, pin_value in x.binding["protectedHashes"].items():
        assert sha(name) == pin_value
    from aep import aep_name
    meta = read(x.metadata_path)
    label = tuple(meta["offlineAepLabel"][key] for key in ("application", "model", "productVersion"))
    names = [x.build_id + suffix for suffix in (".apk", ".json", ".aep.json")]
    names += [aep_name({"target": x.plan["target"], "buildTime": x.build_time}, label)]
    assert not any((ROOT / "out" / name).exists() for name in names)
    out = {p.relative_to(ROOT / "out").as_posix(): {"size": p.stat().st_size, "mtimeNs": p.stat().st_mtime_ns}
           for p in (ROOT / "out").rglob("*") if p.is_file()}
    value = {"kind": "lyrics-r7-before-producer", "buildId": x.build_id, "bindingSha256": sha(x.path),
             "commandSha256": x.binding["producerCommand"]["sha256"], "environment": x.command["environment"],
             "protectedHashes": x.binding["protectedHashes"], "outBefore": out}
    with (x.audit / ("direct" + version + "-execution-inputs.json")).open("x", encoding="utf-8") as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
