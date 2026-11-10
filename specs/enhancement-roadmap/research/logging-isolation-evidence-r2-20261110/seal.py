"""Seal only this exclusive r2; verify pinned previous candidate and review input first."""
from pathlib import Path
import ast,datetime,hashlib,json
B=Path(__file__).resolve().parent
sha=lambda raw:hashlib.sha256(raw).hexdigest()
assert not (B/'SHA256.json').exists(),'seal already exists; do not rewrite'
origin=json.loads((B/'ORIGIN.json').read_text(encoding='utf-8'))
for row in origin['files']:
 raw=(B/row['path']).read_bytes()
 assert len(raw)==row['size_bytes'] and sha(raw)==row['sha256'],row['path']
 assert Path(row['source']).read_bytes()==raw,'pinned original drift: '+row['source']
old=B.parent/'logging-isolation-evidence-next-20261110'
seal=(old/'SHA256.json').read_bytes();assert sha(seal)==origin['oldSealSha256']
for row in json.loads(seal)['files']:
 raw=(old/row['path']).read_bytes();assert len(raw)==row['size_bytes'] and sha(raw)==row['sha256'],row['path']
accept=json.loads((B/'CLI-ACCEPTANCE.json').read_text(encoding='utf-8'))
assert accept['status']=='PASS-existing-static-and-control-cli-only'
for cmd in accept['commands']:
 assert cmd['exit_code']==cmd['expected_exit'],cmd['id']
 for stream in ['stdout','stderr']:
  row=cmd[stream];raw=(B/row['path']).read_bytes();assert len(raw)==row['size_bytes'] and sha(raw)==row['sha256']
for row in accept['syntax']:
 assert sha((B/row['path']).read_bytes())==row['sha256'],row['path']
for p in B.glob('*.py'):compile(ast.parse(p.read_bytes(),filename=p.name),p.name,'exec')
files=[]
for p in sorted(B.rglob('*')):
 if not p.is_file() or p.name=='SHA256.json':continue
 raw=p.read_bytes();files.append(dict(path=p.relative_to(B).as_posix(),size_bytes=len(raw),sha256=sha(raw)))
data=dict(version=1,scope='explicit_payload_only',payload_files=len(files),payload_bytes=sum(x['size_bytes'] for x in files),files=files)
(B/'SHA256.json').write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='sealed',oldPayloadUnchanged=53,pinnedPreimagesUnchanged=len(origin['files']),payload_files=len(files),payload_bytes=data['payload_bytes'],seal_sha256=sha((B/'SHA256.json').read_bytes()),runtimeBranchExercised=False,behavior='unverified',ticket04='open')))
