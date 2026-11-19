from pathlib import Path
import difflib,hashlib,json

P=Path(__file__).resolve().parent;R=P.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def row(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p),bytes=p.stat().st_size)
def save(p,v):p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
inputs=json.loads((P/'INPUTS.json').read_bytes())
assert all(sha(R/x['path'])==x['sha256'] for k in ['sourceInputs','hostInputs','watchedFiles','baselineReceipts','designInputs'] for x in inputs[k])
sourceClosure=[row(p) for p in sorted((P/'candidate/target/java').rglob('*.java'))]
hostClosure=[row(P/'candidate'/x['path']) for x in inputs['hostInputs']]
assert len(sourceClosure)==50 and len(hostClosure)==3
baselines={x['path']:x for x in inputs['sourceInputs']+inputs['hostInputs']}
changes=[];diff=[]
for current in sourceClosure+hostClosure:
    dst=R/current['path'];rel=dst.relative_to(P/'candidate').as_posix();src=R/rel;baseline=baselines.get(rel)
    if baseline is None:
        assert not src.exists();before=[]
    else:
        assert sha(src)==baseline['sha256'];before=src.read_text(encoding='utf-8').splitlines(True)
        if sha(dst)==baseline['sha256']:continue
    changes.append(dict(productionPath=rel,baselineSha256=None if baseline is None else baseline['sha256'],candidatePath=current['path'],candidateSha256=current['sha256']))
    diff.extend(difflib.unified_diff(before,dst.read_text(encoding='utf-8').splitlines(True),fromfile=rel if baseline else '/dev/null',tofile=current['path']))
assert {Path(x['productionPath']).name for x in changes}=={'SourceRuntime.java','OemConnectionRecovery.java','MediaStatusManager.smali','MediaStatusManager$3.smali','MediaStatusManager$4.smali'}
(P/'CANDIDATE.diff').write_text(''.join(diff),encoding='utf-8',newline='\n')
save(P/'SOURCE-SEAL.json',dict(sources=50,hostClasses=3,changedFiles=changes,sourceClosure=sourceClosure,hostClosure=hostClosure,
    inputsSha256=sha(P/'INPUTS.json'),designSha256=sha(P/'DESIGN.md'),reviewNotesSha256=sha(P/'REVIEW-NOTES.md'),diffSha256=sha(P/'CANDIDATE.diff'),
    productionInputsUnchanged=True,productionWrites=False,installed=False,unitTestsRun=False,syntheticEvents=False,fullApkBuilt=False,deviceOperations=0))
print(json.dumps(dict(sources=50,hostClasses=3,sourceSealSha256=sha(P/'SOURCE-SEAL.json'),changedFiles=changes)))
