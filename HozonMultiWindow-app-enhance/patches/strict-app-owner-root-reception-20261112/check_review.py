"""Recompute independent Owner review payloads without changing its sealed output."""
from pathlib import Path
import hashlib
import json

P=Path(__file__).resolve().parent
V=P.parent/'strict-app-owner-independent-review-v221-20261112'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(V/'SEAL.json')=='7acd9d74a3182ab4598564a67a3559b842e840bbf132d3088e518981bfa054a2'
seal=json.loads((V/'SEAL.json').read_bytes())
assert sha(V/'MANIFEST.json')==seal['manifestSha256']
assert sha(V/'RESULT.json')==seal['resultSha256']
assert sha(V/'REVIEW.md')==seal['reviewSha256']
rows=json.loads((V/'MANIFEST.json').read_bytes())['files']
assert len(rows)==seal['files']==13
for row in rows:
    path=V/row['path']
    assert path.stat().st_size==row['bytes'] and sha(path)==row['sha256'],row['path']
result=json.loads((V/'RESULT.json').read_bytes())
assert result['mainMayIntegrate'] is False and len(result['findings'])==2
receipt=dict(status='verified-requires-revision',files=len(rows),
    reviewResultSha256=sha(V/'RESULT.json'),reviewSealSha256=sha(V/'SEAL.json'),
    mainMayIntegrate=False,findings=result['findings'],providerRegistered=False)
(P/'REVIEW-RECEPTION.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status=receipt['status'],files=len(rows),findings=2)))
