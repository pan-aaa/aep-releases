from pathlib import Path
import difflib,hashlib,json

P=Path(__file__).resolve().parent;R=P.parents[2];A=P.parent/'author-r2'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_bytes())
before=read(A/'SOURCE-SEAL.json');after=read(P/'SOURCE-SEAL.json')
assert sha(A/'SOURCE-SEAL.json')=='8abbb5b80c7f5a732a3da1a00e8737a0e0df5605ea050c4a99494a8df9151afb'
assert sha(A/'VERIFICATION.json')=='ab5ceca71c277ff1d727d11231a581f1133b0ad2868dd479ae72546b6b79e743'
changes=[];diff=[]
for row in before['sourceClosure']:
    src=R/row['path'];assert sha(src)==row['sha256']
    dst=P/'candidate'/src.relative_to(A/'candidate')
    if sha(src)!=sha(dst):
        changes.append(dict(path=dst.relative_to(P/'candidate').as_posix(),beforeSha256=sha(src),afterSha256=sha(dst)))
        diff.extend(difflib.unified_diff(src.read_text(encoding='utf-8').splitlines(True),dst.read_text(encoding='utf-8').splitlines(True),fromfile=src.relative_to(R).as_posix(),tofile=dst.relative_to(R).as_posix()))
assert len(changes)==1 and changes[0]['path'].endswith('/NetaSessionLyrics.java')
(P/'R2-TO-R3.diff').write_text(''.join(diff),encoding='utf-8',newline='\n')
out=dict(revision='r3',previousSourceSealSha256=sha(A/'SOURCE-SEAL.json'),previousVerificationSha256=sha(A/'VERIFICATION.json'),
    sourceSealSha256=sha(P/'SOURCE-SEAL.json'),changedFromR2=changes,r2ToR3DiffSha256=sha(P/'R2-TO-R3.diff'),
    completeProductionDiffSha256=sha(P/'CANDIDATE.diff'),previousEvidencePreserved=True,acceptanceRulesChanged=False,
    versionMaskChanged=False,newClasses=0,productionWrites=False)
(P/'REVISION-DELTA.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(revision='r3',sourceSealSha256=sha(P/'SOURCE-SEAL.json'),revisionDeltaSha256=sha(P/'REVISION-DELTA.json'),changes=changes)))
