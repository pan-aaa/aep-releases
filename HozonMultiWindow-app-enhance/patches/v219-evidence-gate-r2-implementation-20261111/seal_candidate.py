"""Seal concrete R2 source and saved actual-map evidence, without executing gates or mutating production."""
import hashlib
import json
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name,value):
    with (HERE/name).open('x',encoding='utf-8') as output:
        json.dump(value,output,ensure_ascii=False,indent=2)
        output.write('\n')


assert Path.cwd().resolve() == ROOT and not __import__('sys').flags.optimize
assert not (HERE/'SHA256.json').exists() and not (HERE/'SEAL.json').exists()
contract,validation = read(HERE/'CANDIDATE.json'),read(HERE/'ACTUAL-MAP-VALIDATION.json')
assert validation['status'] == 'passed' and validation['candidateHashes'] == {p:r['afterSha256'] for p,r in contract['changes'].items()}
assert validation['originalEvidenceRows'] == validation['resolvedEvidenceRows'] == 1253
assert not validation['resolvedEvidenceProtectedConflicts'] and not validation['resolvedMapDigestConflicts']
pins = {}
for relative in ['patches/v219-evidence-gate-r2-candidate-20261111/DESIGN-SHA256.json',
    contract['preservedR1Freeze']['path'],contract['failedPrecheck']['path'],
    'patches/sr-routing-release-tools-preparation-r3-20261111/execution/FREEZE.json',
    'patches/v219-const16-verifier-candidate-20261111/SHA256.json',
    'patches/v219-const16-verifier-candidate-20261111/before/scripts/reverify_release.py',
    contract['methodComparisonReuse']['path'],
    'patches/v219-sr-routing-diagnostics-release-20261111/FAILED-SHA256.json',
    'patches/v219-sr-routing-diagnostics-release-20261111/FAILED-RELEASE-RECEIPT.json',
    'patches/v219-same-artifact-reverification-20261111/PREPARATION-SHA256.json']:
    path = ROOT/relative
    pins[relative] = dict(sha256=sha(path),sizeBytes=path.stat().st_size)
save('SOURCE-PINS.json',dict(scope='r2-source-and-actual-map-evidence',externalReferences=pins,
    candidateHashes=validation['candidateHashes'],originalFailureManifestSha256=pins['patches/v219-sr-routing-diagnostics-release-20261111/FAILED-SHA256.json']['sha256'],
    fullValidateRun=False,oldAuditTreeRehashed=False,productionWrites=False))
files = {p.relative_to(ROOT).as_posix():dict(sha256=sha(p),sizeBytes=p.stat().st_size)
         for p in sorted(HERE.rglob('*')) if p.is_file()}
save('SHA256.json',dict(schemaVersion=1,scope='verification-only-candidate',revision='V2.0.19',candidateRevision='r2',
    algorithm='SHA-256',files=files,releaseAccepted=False,excludedRootFiles=['SHA256.json','SEAL.json']))
seal = dict(scope='concrete-r2-gate-candidate',manifestSha256=sha(HERE/'SHA256.json'),candidateSha256=sha(HERE/'CANDIDATE.json'),
    validationSha256=sha(HERE/'ACTUAL-MAP-VALIDATION.json'),sourcePinsSha256=sha(HERE/'SOURCE-PINS.json'),
    reverifySha256=contract['changes']['scripts/reverify_release.py']['afterSha256'],
    verifierSha256=contract['changes']['scripts/verify_release.py']['afterSha256'],
    proposedInputSetSha256=validation['proposedInputSetSha256'],payloadFiles=len(files),payloadBytes=sum(r['sizeBytes'] for r in files.values()),
    logicalEvidenceRows=1253,exactHistoricalWitnessRows=1,sameValueOverlapsStillChecked=8,
    resolvedEvidenceProtectedConflicts=0,fullCandidateGenerated=True,candidateApplied=False,fullValidateRun=False,
    fullFinalVerifierRun=False,oldAuditTreeRehashed=False,productionWrites=False,unitTestsAddedOrRun=False,releaseAccepted=False)
save('SEAL.json',seal)
print(json.dumps(dict(manifestSha256=seal['manifestSha256'],sealSha256=sha(HERE/'SEAL.json'),reverifySha256=seal['reverifySha256'],
    payloadFiles=len(files),payloadBytes=seal['payloadBytes'],candidateApplied=False),ensure_ascii=False,indent=2),flush=True)
