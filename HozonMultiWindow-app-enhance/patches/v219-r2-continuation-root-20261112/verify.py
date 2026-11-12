"""Read-only fixed-seal and actual-contract inspection; never execute a driver."""
from pathlib import Path
import argparse, ast, hashlib, json

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def row(path): return dict(sha256=sha(path),sizeBytes=path.stat().st_size)
def read(path): return json.loads(path.read_bytes())
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--expected-sha256',required=True)
args=parser.parse_args()
assert sha(HERE/'SHA256.json') == args.expected_sha256
manifest=read(HERE/'SHA256.json')
payload={p.relative_to(ROOT).as_posix():row(p) for p in HERE.rglob('*') if p.is_file() and p.relative_to(HERE).as_posix() not in {'SHA256.json','SEAL.json'}}
assert payload == manifest['files']
for path in HERE.rglob('*.py'): ast.parse(path.read_bytes())
prep=read(HERE/'PREPARATION.json')
old=read(ROOT/'patches/v219-v218-signed-comparison-tool-20261111/CONTRACT.json')
new=read(HERE/'comparator/CONTRACT.json')
freeze=read(ROOT/new['verificationFreezePath'])
assert {k for k in old if old[k]!=new[k]} == {'previousVerifierCandidateManifest','verificationFreezePath','verifierChanges'}
assert new['previousVerifierCandidateManifest']==freeze['candidateManifest'] and new['verifierChanges']==freeze['changes']
assert sha(HERE/'comparator/compare_signed.py')==sha(ROOT/'patches/v219-v218-signed-comparison-tool-20261111/compare_signed.py')
assert sha(HERE/'driver-template/resume_driver.py')==prep['driverSha256']
assert prep['entryStarted'] is False and prep['comparisonRun'] is False
print(json.dumps(dict(status='passed',payloadFiles=len(payload),comparatorScriptUnchanged=True,driverSchemaOnly=True,entryStarted=False,comparisonRun=False)))
