from pathlib import Path
import hashlib,json,datetime
P=Path(__file__).resolve().parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
files={p.relative_to(P/'candidate').as_posix():sha(p) for p in sorted((P/'candidate').rglob('*')) if p.is_file()}
assert len(files)==57,len(files)
aggregate=hashlib.sha256(json.dumps(files,sort_keys=True).encode()).hexdigest()
baseline=json.loads((P/'BASELINE.json').read_bytes())
changed=[]
for path,digest in files.items():
    old=P/'before'/path
    if not old.exists() or sha(old)!=digest:changed.append(dict(path=str((P/'candidate'/path).resolve()),relativePath=path,sha256=digest,beforeSha256=sha(old) if old.exists() else None))
value=dict(schema='D1-r2-source-freeze-v1',frozenAt=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
    scope='Exclusive candidate only. SDK/D8 and actual DEX handler validation pending; not independent-review approval.',
    baselineSha256=sha(P/'BASELINE.json'),aggregateAlgorithm='sha256(json.dumps(relativePathToSha256,sort_keys=True).encode())',
    candidateAggregateSha256=aggregate,candidateFiles=files,changedFiles=changed,
    sourceProjectionSha256=sha(P/'STATIC-REVIEW.json'),rowBudgetSha256=sha(P/'ROW-BUDGET.json'),musicChainMaxCharacters=968,
    productionWrites=False,runtimeVerified=False)
out=P/'SOURCE-FREEZE-r2.json'
if out.exists():
    old=json.loads(out.read_bytes())
    assert old['candidateAggregateSha256']==aggregate,'Frozen source changed: version the replacement manifest explicitly'
else:out.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(path=str(out),candidateAggregateSha256=aggregate,manifestSha256=sha(out),files=len(files),changed=len(changed))))
