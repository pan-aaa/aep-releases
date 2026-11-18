"""Root applies exactly three independently reviewed source postimages."""
from pathlib import Path
import hashlib
import json
import shutil
import subprocess
import sys

P=Path(__file__).resolve().parent
R=P.parent.parent
def read(p): return json.loads(p.read_bytes())
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def pin(p): return dict(path=p.relative_to(R).as_posix(),sha256=sha(p))
assert Path.cwd().resolve()==R and sys.dont_write_bytecode and not sys.flags.optimize
assert not (P/'APPLICATION.json').exists()
candidate=read(P/'CANDIDATE.json')
assert subprocess.check_output(['git','-c','core.longpaths=true','rev-parse','HEAD'],cwd=R).decode().strip()==candidate['baseCommit']
assert not subprocess.check_output(['git','-c','core.longpaths=true','diff','--cached','--name-only'],cwd=R)
expected={row['path']:row['afterSha256'] for row in candidate['sources']}
reviews=[]
for axis in ['standards','spec']:
    base=R/('patches/media-recovery-round2-'+axis+'-20261118')
    review=read(base/'RESULT.json')
    assert review['acceptedForStaticIntegration'] is True and review['candidateSources']==expected
    assert all(review[level]==0 for level in ['P1','P2','P3'])
    source_pins=review['inputPins']
    assert source_pins
    if isinstance(source_pins,dict):
        source_pins=[dict(path=name,sha256=digest) for name,digest in source_pins.items()]
    for row in source_pins:
        assert sha(R/row['path'])==row['sha256'],row['path']
        assert 'bytes' not in row or (R/row['path']).stat().st_size==row['bytes'],row['path']
    tool=read(base/'TOOLS-REVIEW.json')
    assert tool['accepted'] is True and not tool['findings']
    assert all(tool[level]==0 for level in ['P1','P2','P3'])
    for row in tool['inputPins']: assert sha(R/row['path'])==row['sha256'],row['path']
    reviews.extend([pin(base/'RESULT.json'),pin(base/'TOOLS-REVIEW.json')])
plan=read(R/'metadata/release-plan.json')
assert plan['reviewed'] is False
assert (P/'before/release-plan.json').read_bytes()==(R/'metadata/release-plan.json').read_bytes()
gp=R/plan['featureGeneration']['report']
assert sha(gp)==plan['featureGeneration']['sha256']
generation=read(gp)
for row in generation['sources']+generation['generated']: assert sha(R/row['path'])==row['sha256'],row['path']
baseline=R/candidate['priorProductionInventory']['path']
assert sha(baseline)==candidate['priorProductionInventory']['sha256']
for name,digest in read(baseline).items(): assert sha(R/name)==digest,name
preserved=read(R/'patches/pause-boundary-mainline-20261115/PRESERVATION.json')
for name,row in preserved['unrelatedFiles'].items(): assert sha(R/name)==row['sha256'] and (R/name).stat().st_size==row['bytes'],name
for row in candidate['sources']:
    source=R/row['path'];after=P/row['candidatePath']
    assert sha(source)==row['beforeSha256'] and sha(after)==row['afterSha256']
    assert (P/'before'/row['path']).read_bytes()==source.read_bytes()
for row in candidate['sources']: shutil.copyfile(P/row['candidatePath'],R/row['path'])
receipt=dict(status='reviewed_source_applied',sources=[pin(R/row['path']) for row in candidate['sources']],
    beforeGeneration=pin(gp),reviews=reviews,reviewed=False,fullApkBuilt=False,deviceOperations=0,runtimeVerified=False)
with (P/'APPLICATION.json').open('x',encoding='utf-8',newline='\n') as f: json.dump(receipt,f,ensure_ascii=False,indent=2);f.write('\n')
print(json.dumps(receipt,ensure_ascii=False))
