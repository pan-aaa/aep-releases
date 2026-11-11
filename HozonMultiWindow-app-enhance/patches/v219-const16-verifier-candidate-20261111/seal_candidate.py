"""Seal this candidate directory after comparison and state checks, never a release acceptance."""
import hashlib
import json
import sys
from datetime import datetime
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            value.update(block)
    return value.hexdigest()


def read(name):
    return json.loads((HERE / name).read_bytes())


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8') as output:
        json.dump(value, output, ensure_ascii=False, indent=2)
        output.write('\n')


assert Path.cwd().resolve() == ROOT and not sys.flags.optimize
assert not (HERE / 'SHA256.json').exists() and not (HERE / 'SEAL.json').exists()
assert read('CANDIDATE.json')['releaseAccepted'] is False
assert read('FROZEN-METHOD-COMPARISON.json')['status'] == 'passed'
assert read('STRUCTURAL-AND-RANGE-AUDIT.json')['status'] == 'passed'
assert read('STATE-AFTER.json')['status'] == 'passed'
assert read('SOURCE-PINS.json')['currentExternalBindingsActuallyChecked'] is True
for key in ('inputCount', 'inputSetSha256', 'originalAuditTree', 'artifacts', 'allOutputs'):
    assert read('STATE-BEFORE.json')[key] == read('STATE-AFTER.json')[key]
files = {}
for path in sorted(HERE.rglob('*')):
    if path.is_file():
        assert not path.is_symlink()
        files[path.relative_to(ROOT).as_posix()] = dict(sha256=sha(path), sizeBytes=path.stat().st_size)
save('SHA256.json', dict(schemaVersion=1, scope='verification-only-candidate', revision='V2.0.19',
    algorithm='SHA-256', sealedAt=datetime.now().astimezone().isoformat(timespec='milliseconds'),
    releaseAccepted=False, files=files,
    excludedRootFiles=['SHA256.json', 'SEAL.json'],
    externalReferences=read('SOURCE-PINS.json')['externalEvidence']))
keys = ('CANDIDATE.json', 'FROZEN-METHOD-COMPARISON.json', 'STRUCTURAL-AND-RANGE-AUDIT.json',
        'SOURCE-PINS.json', 'STATE-BEFORE.json', 'STATE-AFTER.json')
seal = dict(schemaVersion=1, status='sealed-verification-only-candidate', scope='verification-only-candidate',
    revision='V2.0.19', buildId=read('CANDIDATE.json')['buildId'], manifestSha256=sha(HERE / 'SHA256.json'),
    payloadFiles=len(files), payloadBytes=sum(r['sizeBytes'] for r in files.values()),
    keyFiles={name:sha(HERE / name) for name in keys}, changes=read('CANDIDATE.json')['changes'],
    originalFailureManifestSha256=read('CANDIDATE.json')['originalFailureManifestSha256'],
    classes=184, methods=1631, originalMismatchingMethods=5, closedLiteralPairs=18, candidateMismatchingMethods=0,
    candidateApplied=False, fullFinalVerifierRun=False, sameArtifactContinuationRun=False, releaseAccepted=False,
    runtimeVerified=False, unitTestsAddedOrRun=False,
    readOnlyVerification='Must separately execute verify_candidate.py with this fixed manifestSha256; creation alone does not prove verification passed.')
save('SEAL.json', seal)
print(json.dumps(dict(manifestSha256=seal['manifestSha256'], sealSha256=sha(HERE / 'SEAL.json'),
                      payloadFiles=len(files), payloadBytes=seal['payloadBytes'], releaseAccepted=False), indent=2), flush=True)
