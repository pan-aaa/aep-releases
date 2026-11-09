"""Seal the completed independent audit, keeping mutable production out of artifacts."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def read(path):
    return json.loads(Path(path).read_bytes())


def write(name, data):
    (HERE / name).write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


assert not (HERE / 'REVIEW.json').exists() and not (HERE / 'SHA256.json').exists()
evidence = read(HERE / 'EVIDENCE-CHECKS.json')
assert evidence['status'] == 'passed' and evidence['independentCombinedErrors'] == evidence['independentCombinedUnresolved'] == 0
production = read(ROOT / 'patches/intro-preview-next-20261109/production-verification.json')
current = inventory()
assert current == production['inputs'] and len(current) == 14581
assert evidence['inputSetSha256'] == hashlib.sha256(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
write('AUDIT-ATTEMPTS.json', dict(firstAttempt=dict(exitCode=1, failure='Independent check counts differ', cause='Audit selected every method of touched host classes; original combined check selects only overlaid host methods.', productChanged=False),
    completedAttempt=dict(exitCode=0, exactScope=dict(classes=104, methods=694, invokes=4778, errors=0, unresolved=0), completeHostScope=dict(classes=104, methods=826, invokes=6079, errors=0, unresolved=0),
        handling='Reconstructed the original method selection independently and retained the broader all-method report. No product or original checker edits, no suppression of errors.')))
artifacts = {}
for path, expected in evidence['boundInputs'].items():
    assert sha(ROOT / path) == expected, path
    if path not in current:
        artifacts[path] = expected
for path in sorted(HERE.rglob('*')):
    if path.is_file():
        relative = path.relative_to(ROOT).as_posix()
        assert relative not in current
        artifacts[relative] = sha(path)
assert not set(artifacts) & current.keys()
report = dict(schemaVersion=1, status='passed', at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'),
    scope='Independent production integration review of V2.0.15 against frozen V2.0.14; no approval or release',
    reviewMethod='Same independent reviewer considered Standards and Spec separately. Existing no-new-agent constraint honored.',
    standards=dict(findingCount=0, findings=[], summary='Exact9 production input changes, authoritative Java/sealed candidate equality, generated closure/DEX/SDK ABI, historical host and identity/native continuity verified.'),
    spec=dict(findingCount=0, findings=[], summary='Waiting plus normal-color first-nonempty-line preview covers leading timed blanks and validated external route; original timing, rests, freshness and non-success status behavior retained.'),
    inputs=current, artifacts=dict(sorted(artifacts.items())),
    productionVerification=dict(path='patches/intro-preview-next-20261109/production-verification.json', sha256=sha(ROOT / 'patches/intro-preview-next-20261109/production-verification.json')),
    featureGeneration=production['featureGeneration'], combinedVerification=production['combinedVerification'],
    verification=dict(inputCount=14581, changedInputCount=9, preservedInputCount=14572, generationClasses=94, semanticChangedClasses=3, semanticUnchangedClasses=91,
        generationInheritedAdvisoriesResolved=73, combinedClasses=104, selectedMethods=694, selectedInvokes=4778, completeHostMethods=826, completeHostInvokes=6079,
        errors=0, unresolved=0, canonicalDexReadbackClasses=104, originalNativeLibrariesPreserved=9),
    candidateReadyForCoordinatorApproval=True, approvalGranted=False, productionChanged=False, unitTestsRun=False,
    fullBuildRun=False, generationRun=False, combinedWrapperRun=False, deviceAccess=False, runtimeVerified=False,
    excludedNewFeedback=['source-bar expansion layout repair', 'automatic follow of actually playing source', 'new search diagnostics or strict native lyrics integration'],
    observationsNotDefects=['75px/font clipping and all real UI/timing/lifecycle pixels still await device evidence.', 'Static SDK checks and assembly/readback are not a complete ART/dataflow verifier.', 'Status waiting retains preexisting external refresh cadence and anonymous-source limitations.'],
    operationalDisclosure=dict(path=(HERE / 'OPERATIONS.json').relative_to(ROOT).as_posix(), priorUnexecutedDeploymentScript=True, priorDeviceMutation=False))
write('REVIEW.json', report)
files = [dict(path=p.relative_to(HERE).as_posix(), size=p.stat().st_size, sha256=sha(p)) for p in sorted(HERE.rglob('*')) if p.is_file() and p.name != 'SHA256.json']
write('SHA256.json', dict(schemaVersion=1, algorithm='SHA-256', files=files))
assert inventory() == current
for path, expected in artifacts.items():
    assert sha(ROOT / path) == expected, path
for row in read(HERE / 'SHA256.json')['files']:
    assert sha(HERE / row['path']) == row['sha256']
print(json.dumps(dict(status='passed-sealed-review', standards=0, spec=0, productionInputs=len(current), artifacts=len(artifacts), sealedFiles=len(files),
    reviewSha256=sha(HERE / 'REVIEW.json'), sealSha256=sha(HERE / 'SHA256.json'), productionChanged=False, approved=False), ensure_ascii=False))
