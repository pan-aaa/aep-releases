"""Record candidate-only invariants and seal all retained candidate evidence."""
from pathlib import Path
import argparse
import hashlib
import json

P=Path(__file__).resolve().parent
R=P.parent.parent
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
read=lambda path:json.loads(path.read_bytes())
def save(path,value):
    with path.open('x',encoding='utf-8',newline='\n') as stream:json.dump(value,stream,ensure_ascii=False,indent=2);stream.write('\n')
def inventory():
    return {p.relative_to(P).as_posix():sha(p) for p in sorted(P.rglob('*')) if p.is_file() and p.name not in ['MANIFEST.json','SEAL.json']}
parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');args=parser.parse_args()
if not args.check:
    original=read(P/'INPUTS.json')['inputs']
    assert all(sha(R/name)==digest for name,digest in original.items())
    rel='target/java/com/hozonauto/netahome/dockcard/media/HistoricalLyricsClient.java'
    before=(P/'before'/rel).read_text(encoding='utf-8')
    after=(P/'candidate'/rel).read_text(encoding='utf-8')
    undo=[
        ('match(search, captured, observation, trace)','match(search, captured, observation)'),
        ('int[] observation, OfflineMusicDiagnostics.Trace trace) throws JSONException','int[] observation) throws JSONException'),
        ('        try {\n        observation[12] = songs == null','        observation[12] = songs == null'),
        ('        } finally {\n            try { SearchCandidateDiagnostics.record(trace, songs, track, observation[18]); }\n            catch (Throwable diagnosticUnavailable) { /* Preserve the original return or failure, including first class load. */ }\n        }\n',''),
    ]
    for text,replacement in undo:
        assert after.count(text)==1,text
        after=after.replace(text,replacement,1)
    assert after==before,'Search selection behavior differs beyond diagnostic hook'
    gp=R/'.work/feature-generation-tziloyle/report.json'
    generation=read(gp)
    assert generation['status']=='passed' and not generation['installed'] and len(generation['generated'])==171
    changed=[]
    for row in generation['generated']:
        assert sha(R/row['generatedPath'])==row['sha256']
        target=R/row['path']
        if not target.exists() or sha(target)!=row['sha256']:
            owner=row['class']
            assert any(owner.startswith('Lcom/hozonauto/netahome/dockcard/media/'+name) for name in ['HistoricalLyricsClient','OfflineMusicDiagnostics','SearchCandidateDiagnostics']),owner
            changed.append(owner)
    abi=read(P/'validation-candidate/REPORT.json')
    offline=read(P/'offline-validation-after-f2/REPORT.json')
    assert abi['status']=='passed' and abi['selectedClasses']==171 and abi['strictDebugOnlyReadbackEqual']
    assert offline['status']=='passed' and offline['legacyOutputCount']==12 and offline['newV6RealRows']==0
    exception=read(P/'EXCEPTION-BOUNDARIES.json')
    assert exception['status']=='passed-static-try-range-coverage' and len(exception['calls'])==3
    exporter=(P/'candidate/scripts/offline_music_export.py').read_text(encoding='utf-8')
    assert exporter.count("     if candidate_identifiable(line):\n      while line and not line.endswith('\\n'):line=stream.readline(65537)\n      continue")==1
    assert "while line and (len(line)>65536" not in exporter
    save(P/'RESULT.json',dict(status='candidate-r2-static-passed-awaiting-independent-review',fixedFindings=['F1','F2'],
        matchingBehaviorRestoredToExactPreimageAfterRemovingOnlyDiagnosticHook=True,
        sourceGeneration=dict(path=gp.relative_to(R).as_posix(),sha256=sha(gp)),
        generatedClasses=171,changedGeneratedClasses=changed,
        actualSdkAbiAndApi28Readback=True,legacyRealOutputsByteEqual=12,newV6RealRows=0,
        productionWrites=False,fullApkBuilt=False,unitTestsRun=False,applicationSimulated=False,deviceOperations=0,runtimeVerified=False,
        stillUnresolved=['request72 specific candidate albums/versions','candidate disambiguation behavior','timed empty-row rendering','vertical transition','all roadmap runtime domains']))
    values=inventory()
    save(P/'MANIFEST.json',dict(files=values))
    save(P/'SEAL.json',dict(manifestSha256=sha(P/'MANIFEST.json'),files=len(values),runtimeVerified=False))
seal=read(P/'SEAL.json');manifest=read(P/'MANIFEST.json')
assert seal['manifestSha256']==sha(P/'MANIFEST.json') and manifest['files']==inventory()
generation=read(P/'RESULT.json')['sourceGeneration']
assert sha(R/generation['path'])==generation['sha256']
print(json.dumps(dict(status='verified',files=seal['files'],manifestSha256=sha(P/'MANIFEST.json'),sealSha256=sha(P/'SEAL.json'),resultSha256=sha(P/'RESULT.json'))))
