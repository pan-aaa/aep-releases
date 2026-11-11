"""Snapshot small, fixed source/evidence files only; do not compare releases or rehash audit trees."""
import ast
import difflib
import hashlib
import json
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
PREVIOUS = ROOT / 'patches/v219-const16-verifier-candidate-20261111'
FAILURE = ROOT / 'patches/v219-sr-routing-diagnostics-release-20261111'
OLD = ROOT / 'patches/v218-same-artifact-reverification-20261110'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(relative, raw):
    path = HERE / relative
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as output:
        output.write(raw)


assert Path.cwd().resolve() == ROOT and not __import__('sys').flags.optimize
previous_sha = '20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2'
old_sha = 'd2e7ebe0a90c2043e256f781a18ab2230e30956a4335f19ae7c905243c77e5d9'
failure_sha = 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19'
assert sha(PREVIOUS / 'SHA256.json') == previous_sha
assert sha(OLD / 'SHA256.json') == old_sha
assert sha(FAILURE / 'FAILED-SHA256.json') == failure_sha
previous_files = read(PREVIOUS / 'SHA256.json')['files']
old_files = read(OLD / 'SHA256.json')['files']
failed_files = read(FAILURE / 'FAILED-SHA256.json')['files']
sources = {}


def snapshot(path, target, manifest):
    raw = path.read_bytes()
    relative = path.relative_to(ROOT).as_posix()
    row = dict(sha256=hashlib.sha256(raw).hexdigest(), sizeBytes=len(raw))
    assert manifest[relative] == row, relative
    save(target, raw)
    sources[relative] = dict(snapshot=target, **row)


for path,target in [(PREVIOUS / 'candidate/scripts/verify_release.py', 'support/verify_release.py'),
                    (PREVIOUS / 'before/scripts/release_contract.py', 'support/release_contract.py'),
                    (PREVIOUS / 'before/scripts/snapshot_log_methods.py', 'support/snapshot_log_methods.py'),
                    (PREVIOUS / 'before/.tools/app-enhance/scripts/aep_runtime.py', 'support/aep_runtime.py'),
                    (PREVIOUS / 'before/metadata/build-baseline.json', 'support/build-baseline.json'),
                    (PREVIOUS / 'CANDIDATE.json', 'evidence/VERIFIER-CANDIDATE.json'),
                    (PREVIOUS / 'STATE-AFTER.json', 'evidence/VERIFIER-STATE-AFTER.json')]:
    snapshot(path, target, previous_files)
snapshot(FAILURE / 'compare_v218.py', 'before/compare_v218.py', failed_files)
snapshot(FAILURE / 'source-snapshots/scripts/regenerate_logging.py', 'support/regenerate_logging.py', failed_files)
for name in ('FAILED-RELEASE-RECEIPT.json', 'FREEZE.snapshot.json'):
    snapshot(FAILURE / name, 'evidence/' + name, failed_files)
for name in ('RELEASE-RECEIPT.json', 'V217-DELTA.json', 'V216-COVERAGE-PROOFS.json'):
    snapshot(OLD / name, 'evidence/V218-' + name, old_files)
old_receipt = read(OLD / 'RELEASE-RECEIPT.json')
snapshot(ROOT / old_receipt['verificationFreeze']['path'], 'evidence/V218-VERIFICATION-FREEZE.json', old_files)
contract = dict(schemaVersion=1, scope='signed-comparison-tool-candidate', revision='V2.0.19',
    previousVerifierCandidateManifest=dict(path=(PREVIOUS / 'SHA256.json').relative_to(ROOT).as_posix(), sha256=previous_sha),
    oldManifest=dict(path=(OLD / 'SHA256.json').relative_to(ROOT).as_posix(), sha256=old_sha),
    failureManifest=dict(path=(FAILURE / 'FAILED-SHA256.json').relative_to(ROOT).as_posix(), sha256=failure_sha),
    baseFreeze=dict(path='patches/sr-routing-release-tools-preparation-r3-20261111/execution/FREEZE.json',
                    sha256='fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e'),
    verificationFreezePath='patches/verify-const16-v219-20261111/FREEZE.json',
    oldAudit=old_receipt['reverificationAudit'], originalAudit='.work/release-20261111T022726137',
    originalAuditTree=read(PREVIOUS / 'STATE-AFTER.json')['originalAuditTree'],
    buildId='multiwindow-05.33.33-20261111-022802529', oldBuildId=old_receipt['buildId'],
    expectedOldClasses=11242, historicalTransitiveProofCount=26, expectedNativeLibraries=10,
    verifierChanges=read(PREVIOUS / 'CANDIDATE.json')['changes'],
    baselineSha256=sha(HERE / 'support/build-baseline.json'),
    originalArtifacts=read(FAILURE / 'FAILED-RELEASE-RECEIPT.json')['artifacts'],
    oldComparatorSha256=sha(HERE / 'before/compare_v218.py'),
    comparisonScriptSha256=sha(HERE / 'compare_signed.py'),
    sources=sources, comparisonRun=False, fullFinalVerifierRun=False, candidateApplied=False,
    unitTestsAddedOrRun=False, productionWrites=False, gitOperations=False, deviceOperations=False, releaseAccepted=False)
save('CONTRACT.json', (json.dumps(contract, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
before = (HERE / 'before/compare_v218.py').read_text(encoding='utf-8').splitlines(keepends=True)
after = (HERE / 'compare_signed.py').read_text(encoding='utf-8').splitlines(keepends=True)
save('diffs/compare_signed.py.diff', ''.join(difflib.unified_diff(before, after,
    fromfile='before/compare_v218.py', tofile='candidate/compare_signed.py')).encode('utf-8'))
print(json.dumps(dict(status='sources-prepared', sourceCount=len(sources),
    comparisonScriptSha256=contract['comparisonScriptSha256'], comparisonRun=False,
    largeAuditTreeReplay=False, productionWrites=False)), flush=True)
