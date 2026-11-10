from pathlib import Path
import hashlib,json,datetime
B=Path(__file__).resolve().parent
OLD=B.parent/'logging-isolation-evidence-next-20261110'
REVIEW=B.parent/'logging-isolation-independent-review-20261110'
assert not (B/'ORIGIN.json').exists()
sha=lambda raw:hashlib.sha256(raw).hexdigest()
seal=(OLD/'SHA256.json').read_bytes()
assert sha(seal)=='34254d940987d045bec64c39ee5a12deac7ec74e93433a4f8a9f4c19656ea6ea'
manifest=json.loads(seal)
for row in manifest['files']:
 raw=(OLD/row['path']).read_bytes()
 assert len(raw)==row['size_bytes'] and sha(raw)==row['sha256'],row['path']
rows=[]
def pin(source,relative):
 raw=source.read_bytes();dest=B/relative;dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(raw)
 rows.append(dict(source=str(source),path=relative,size_bytes=len(raw),sha256=sha(raw)))
pin(REVIEW/'FINDINGS.json','review-input/FINDINGS.json')
pin(OLD/'verify_logging_evidence.py','before/verify_logging_evidence.py')
pin(OLD/'SHA256.json','before/original-SHA256.json')
for name in ['CASES.json','evidence.schema.json','INPUTS.json','static-reference.evidence.json','verify_seal.py']:
 pin(OLD/name,name)
for row in json.loads((OLD/'INPUTS.json').read_text(encoding='utf-8'))['inputs']:
 pin(OLD/row['path'],row['path'])
for row in rows:assert Path(row['source']).read_bytes()==(B/row['path']).read_bytes(),row['source']
(B/'ORIGIN.json').write_text(json.dumps(dict(captured_at=datetime.datetime.now(datetime.timezone.utc).isoformat(),scope='B-SPEC-001 only; no runtime evidence',oldPayloadVerified=53,oldSealSha256=sha(seal),files=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(oldPayloadVerified=len(manifest['files']),pinned=len(rows),findingSha256=rows[0]['sha256'])))
