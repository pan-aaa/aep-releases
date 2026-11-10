"""R2 review-owned snapshot/integrity/CLI recorder; no target execution."""
from pathlib import Path
import datetime
import hashlib
import json
import subprocess
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parent
CANDIDATE = ROOT.with_name('sr-position-observer-candidate-20261110-r2')
ORIGINAL = ROOT.with_name('sr-position-observer-candidate-20261110')
PREVIOUS_REVIEW = ROOT.with_name('sr-position-observer-independent-review-20261110')
PIN = '89874752c40ea956f61d54ca9a0261220d6fbe37b777d382efcf7b9655dece42'
OLD_PIN = '34161ba0a45cb61d910d9f30739fdfd2257531bf6f20d4443d9b634ada47c922'
REVIEW_PIN = '25a0cabfa489d5968bcd2012e946ed82aa1f2b7f2e458fab77f73f983009548e'
FINDING_PIN = 'f9d349bc749ec47769b69099efbd7eda8572fc856f055a813d782f3c2cb9f1b0'
SNAPSHOT = ROOT / 'snapshot'
PYTHON = Path('E:/WorkBuddy/resources/vendor/python/python.exe')

def sha(raw): return hashlib.sha256(raw).hexdigest()
def load(path): return json.loads(path.read_text(encoding='utf-8-sig'))
def save(name, value):
    path = ROOT / name
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('x', encoding='utf-8', newline='\n') as out:
        json.dump(value, out, ensure_ascii=False, indent=2)
        out.write('\n')

def check_manifest(base, pin, root_only=True):
    raw = (base / 'SHA256.json').read_bytes()
    assert sha(raw) == pin
    manifest = json.loads(raw)
    def included(path):
        relative = path.relative_to(base).as_posix()
        return (relative if root_only else path.name) not in ('SHA256.json','SEAL-RECEIPT.json')
    actual = {p.relative_to(base).as_posix(): p for p in base.rglob('*') if p.is_file() and included(p)}
    assert set(actual) == set(manifest['files'])
    for relative, row in manifest['files'].items():
        data = actual[relative].read_bytes()
        assert len(data) == row['bytes'] and sha(data) == row['sha256'], relative
    return manifest

def snapshot():
    manifest = check_manifest(CANDIDATE, PIN)
    old = check_manifest(ORIGINAL, OLD_PIN, False)
    previous = check_manifest(PREVIOUS_REVIEW, REVIEW_PIN)
    assert sha((PREVIOUS_REVIEW / 'FINDINGS.json').read_bytes()) == FINDING_PIN
    SNAPSHOT.mkdir()
    for relative in [*manifest['files'], 'SHA256.json','SEAL-RECEIPT.json']:
        target = (SNAPSHOT / relative).resolve()
        target.relative_to(SNAPSHOT.resolve())
        target.parent.mkdir(parents=True, exist_ok=True)
        with target.open('xb') as out:
            out.write((CANDIDATE / relative).read_bytes())
    records = []
    names = ['REVIEW.json','SHA256.json','SEAL-RECEIPT.json','FINDINGS.json','REPORT.md','COVERAGE.md',
             'STATIC-REVIEW.json','INDEPENDENT-READBACK.json','CLI-REVIEW.json','REAL-LOG-INPUT.json']
    for name in names:
        raw = (PREVIOUS_REVIEW / name).read_bytes()
        target = ROOT / 'prior-review' / name
        target.parent.mkdir(parents=True, exist_ok=True)
        with target.open('xb') as out:
            out.write(raw)
        records.append(dict(source=str(PREVIOUS_REVIEW / name),path=target.relative_to(ROOT).as_posix(),bytes=len(raw),sha256=sha(raw)))
    save('INPUTS.json', dict(candidate=str(CANDIDATE),candidateManifestSha256=PIN,
        payloadFiles=len(manifest['files']),payloadBytes=sum(r['bytes'] for r in manifest['files'].values()),
        originalCandidate=str(ORIGINAL),originalManifestSha256=OLD_PIN,originalFilesVerified=len(old['files']),
        previousReview=str(PREVIOUS_REVIEW),previousReviewManifestSha256=REVIEW_PIN,
        previousReviewPayloadFilesVerified=len(previous['files']),findingSha256=FINDING_PIN,consumedPreviousReview=records))
    print(json.dumps(dict(status='passed',r2PayloadFiles=len(manifest['files']),
                          r2PayloadBytes=sum(r['bytes'] for r in manifest['files'].values()),
                          originalPayloadFiles=len(old['files']),previousReviewFiles=len(previous['files']))))

def record(label, argv, expected):
    destination = ROOT / 'commands' / label
    destination.mkdir(parents=True)
    metadata = dict(argv=list(map(str,argv)),cwd=str(ROOT),expectedExit=expected,
                    start=datetime.datetime.now(datetime.timezone.utc).isoformat())
    completed = subprocess.run(metadata['argv'],cwd=ROOT,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
    metadata.update(end=datetime.datetime.now(datetime.timezone.utc).isoformat(),
                    exit=completed.returncode,expectedResult=completed.returncode==expected)
    for name in ('stdout','stderr'):
        raw = getattr(completed,name)
        with (destination/(name+'.txt')).open('xb') as out:
            out.write(raw)
        metadata[name]=dict(path=(destination/(name+'.txt')).relative_to(ROOT).as_posix(),bytes=len(raw),sha256=sha(raw))
    save(destination/'COMMAND.json',metadata)
    print(json.dumps(dict(label=label,exit=completed.returncode,expected=expected,expectedResult=metadata['expectedResult'])))
    if not metadata['expectedResult']:
        print(completed.stdout.decode('utf-8','replace')[:3000])
        print(completed.stderr.decode('utf-8','replace')[:3000])
        raise SystemExit(1)

if __name__=='__main__':
    operation=sys.argv[1]
    if operation=='snapshot': snapshot()
    elif operation=='author-audit':
        # Read-only mode. Directory-relative OLD lookup is intentionally preserved.
        record('fixed-author-audit',[PYTHON,'-X','utf8','-B',CANDIDATE/'finalize.py','audit'],0)
    elif operation=='python': record(sys.argv[2],[PYTHON,'-X','utf8','-B',*sys.argv[4:]],int(sys.argv[3]))
    elif operation=='external': record(sys.argv[2],sys.argv[4:],int(sys.argv[3]))
    else: raise SystemExit('unknown review action')
