"""Freeze original accepted review inputs and create the isolated r2 workspace."""
from pathlib import Path
import datetime
import hashlib
import json
import shutil
import subprocess
import sys

B = Path(__file__).resolve().parent
APP = B.parents[1]
OLD = APP/'patches/sr-position-observer-candidate-20261110'
REVIEW = APP/'patches/sr-position-observer-independent-review-20261110/FINDINGS.json'
OLD_SEAL = '34161ba0a45cb61d910d9f30739fdfd2257531bf6f20d4443d9b634ada47c922'
FINDING_SHA = 'f9d349bc749ec47769b69099efbd7eda8572fc856f055a813d782f3c2cb9f1b0'

def sha(raw): return hashlib.sha256(raw).hexdigest()
def save(name,value):
    p=B/name; assert p.resolve().is_relative_to(B)
    p.parent.mkdir(parents=True,exist_ok=True)
    p.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

assert not (B/'BASELINE.json').exists()
manifest_raw=(OLD/'SHA256.json').read_bytes()
assert sha(manifest_raw)==OLD_SEAL
assert sha(REVIEW.read_bytes())==FINDING_SHA
manifest=json.loads(manifest_raw)
for rel,row in manifest['files'].items():
    raw=(OLD/rel).read_bytes()
    assert len(raw)==row['bytes'] and sha(raw)==row['sha256'],rel
actual={p.relative_to(OLD).as_posix() for p in OLD.rglob('*') if p.is_file() and p.name not in ['SHA256.json','SEAL-RECEIPT.json']}
assert actual==set(manifest['files'])
for source,name in [(OLD/'SHA256.json','original-SHA256.json'),(OLD/'SEAL-RECEIPT.json','original-SEAL-RECEIPT.json'),(REVIEW,'FINDINGS.json')]:
    dest=B/'review-inputs'/name;dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(source,dest)

argv=[sys.executable,'-X','utf8','-B',str(OLD/'finalize.py'),'audit']
start=datetime.datetime.now(datetime.timezone.utc).isoformat()
run=subprocess.run(argv,cwd=B,capture_output=True)
(B/'review-inputs/original-audit.stdout.txt').write_bytes(run.stdout)
(B/'review-inputs/original-audit.stderr.txt').write_bytes(run.stderr)
save('review-inputs/original-audit-command.json',dict(argv=argv,cwd=str(B),start=start,end=datetime.datetime.now(datetime.timezone.utc).isoformat(),exit=run.returncode))
assert run.returncode==0,run.stderr.decode('utf-8','replace')

copied=[]
for dirname in ['inputs','candidate']:
    for path in sorted((OLD/dirname).rglob('*')):
        if not path.is_file():continue
        rel=path.relative_to(OLD).as_posix(); dest=B/rel
        dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(path,dest)
        copied.append(dict(source=str(path),path=rel,bytes=path.stat().st_size,sha256=sha(path.read_bytes())))
for name in ['build.py','make_candidate.py','audit.py','position-writer.java.txt','EDITS.json','INPUTS.json','SUPPLEMENT.json','PLATFORM-ABI.json','SCHEMA.json','READING.md','INTEGRATION.json']:
    source=OLD/name;shutil.copyfile(source,B/name)
    copied.append(dict(source=str(source),path=name,bytes=source.stat().st_size,sha256=sha(source.read_bytes())))
for name in ['audit.py','SCHEMA.json','READING.md','INTEGRATION.json','REPORT.md','REVIEW-NOTES.md','INTERFACE-NOTES.md']:
    dest=B/'before'/name;dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(OLD/name,dest)
observer='candidate/target/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java'
dest=B/'before/SrSurfacePositionDiagnostics.java';shutil.copyfile(OLD/observer,dest)
save('BASELINE.json',dict(original=str(OLD),manifestSha256=OLD_SEAL,payloadFiles=len(actual),payloadBytes=sum(r['bytes'] for r in manifest['files'].values()),
    findingSource=str(REVIEW),findingSha256=FINDING_SHA,files=copied,unitTestsRun=False,targetCodeExecuted=False))
print(json.dumps(dict(status='prepared',originalSealVerified=True,findingShaVerified=True,filesCopied=len(copied),originalAuditExit=run.returncode)))
