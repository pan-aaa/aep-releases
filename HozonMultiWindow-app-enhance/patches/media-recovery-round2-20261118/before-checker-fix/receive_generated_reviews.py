"""Recheck both independent source/tool/generated review pins before metadata changes."""
from pathlib import Path
import hashlib
import json
import sys
P=Path(__file__).resolve().parent
R=P.parent.parent
def read(p): return json.loads(p.read_bytes())
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
assert Path.cwd().resolve()==R and sys.dont_write_bytecode and not sys.flags.optimize
assert not (P/'GENERATED-REVIEW-RECEPTION.json').exists()
execution=read(P/'PRODUCTION-GENERATION-EXECUTION.json')
assert execution['exitCode']==0 and execution['productionGeneratorExecutions']==1
gp=R/execution['report'];assert sha(gp)==execution['sha256']
reviews=[]
for axis in ['standards','spec']:
    base=R/('patches/media-recovery-round2-'+axis+'-20261118')
    for name in ['TOOLS-REVIEW.json','GENERATED-RECEPTION.json']:
        path=base/name;review=read(path)
        assert review['accepted'] is True and not review['findings']
        assert all(review[level]==0 for level in ['P1','P2','P3'])
        if name=='GENERATED-RECEPTION.json': assert review['generationSha256']==sha(gp)
        assert review['inputPins']
        for row in review['inputPins']:
            p=R/row['path'];assert sha(p)==row['sha256'],row['path']
            assert 'bytes' not in row or p.stat().st_size==row['bytes'],row['path']
        reviews.append(dict(path=path.relative_to(R).as_posix(),sha256=sha(path),inputsChecked=len(review['inputPins'])))
v=read(P/'validation-candidate/REPORT.json')
assert v['status']=='passed' and v['sourceGenerationSha256']==sha(gp)
assert v['strictDebugOnlyReadbackEqual'] and v['actualTargetUnchangedDuringValidation']
assert len(v['commands'])==5 and all(r['exitCode']==0 for r in v['commands'])
assert not read(P/'validation-candidate/SDK-ACTUAL-HOST-ABI.json')['errors']
assert not read(P/'validation-candidate/SDK-ACTUAL-HOST-ABI.json')['unresolvedInheritedMembers']
assert read(P/'validation-candidate/READBACK-MISMATCHES.json')==[]
assert sha(P/'validation-candidate/candidate-host.dex')==v['assembledDexSha256']
receipt=dict(status='both_generated_reviews_received',generation=dict(path=execution['report'],sha256=sha(gp)),reviews=reviews,
    strictReadbackEqual=True,runtimeVerified=False,releaseApproved=False)
with (P/'GENERATED-REVIEW-RECEPTION.json').open('x',encoding='utf-8',newline='\n') as f:json.dump(receipt,f,ensure_ascii=False,indent=2);f.write('\n')
print(json.dumps(receipt,ensure_ascii=False))
