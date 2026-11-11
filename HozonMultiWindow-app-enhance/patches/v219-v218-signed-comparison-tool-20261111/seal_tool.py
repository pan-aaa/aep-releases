"""Seal source-only comparison tool candidate; never compare releases."""
import hashlib
import json
from datetime import datetime
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(name):
    return json.loads((HERE/name).read_bytes())


def save(name,value):
    with (HERE/name).open('x',encoding='utf-8') as output:
        json.dump(value,output,ensure_ascii=False,indent=2)
        output.write('\n')


assert Path.cwd().resolve() == ROOT and not __import__('sys').flags.optimize
assert not (HERE/'SHA256.json').exists() and not (HERE/'SEAL.json').exists()
contract,inspection = read('CONTRACT.json'),read('SOURCE-INSPECTION.json')
assert contract['comparisonRun'] is inspection['comparisonRun'] is False
assert inspection['status'] == 'passed'
assert sha(HERE/'compare_signed.py') == contract['comparisonScriptSha256'] == inspection['comparisonScriptSha256']
files = {}
for path in sorted(HERE.rglob('*')):
    if path.is_file():
        assert not path.is_symlink()
        files[path.relative_to(ROOT).as_posix()] = dict(sha256=sha(path),sizeBytes=path.stat().st_size)
save('SHA256.json',dict(schemaVersion=1,scope='signed-comparison-tool-candidate',algorithm='SHA-256',
    revision='V2.0.19',at=datetime.now().astimezone().isoformat(timespec='milliseconds'),
    files=files,comparisonRun=False,releaseAccepted=False,excludedRootFiles=['SHA256.json','SEAL.json']))
seal = dict(schemaVersion=1,status='sealed-source-only-comparison-tool-candidate',
    manifestSha256=sha(HERE/'SHA256.json'),contractSha256=sha(HERE/'CONTRACT.json'),
    sourceInspectionSha256=sha(HERE/'SOURCE-INSPECTION.json'),comparisonScriptSha256=sha(HERE/'compare_signed.py'),
    previousVerifierCandidateManifest=contract['previousVerifierCandidateManifest'],
    payloadFiles=len(files),payloadBytes=sum(r['sizeBytes'] for r in files.values()),
    comparisonRun=False,fullFinalVerifierRun=False,unitTestsAddedOrRun=False,syntheticSuccessInputsCreated=False,
    largeAuditTreesReplayed=False,productionWrites=False,gitOperations=False,deviceOperations=False,
    candidateApplied=False,releaseAccepted=False,runtimeVerified=False,
    readOnlyVerification='Separately run verify_tool_seal.py with fixed manifestSha256; seal creation alone is not verification.')
save('SEAL.json',seal)
print(json.dumps(dict(manifestSha256=seal['manifestSha256'],sealSha256=sha(HERE/'SEAL.json'),
    comparisonScriptSha256=seal['comparisonScriptSha256'],payloadFiles=len(files),payloadBytes=seal['payloadBytes'],
    comparisonRun=False,releaseAccepted=False),ensure_ascii=False,indent=2),flush=True)
