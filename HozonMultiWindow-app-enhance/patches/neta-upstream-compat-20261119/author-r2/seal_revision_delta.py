from pathlib import Path
import ast,difflib,hashlib,json
P=Path(__file__).resolve().parent;R=P.parents[2];A=P.parent/'author'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
old=json.loads((A/'SOURCE-SEAL.json').read_bytes());new=json.loads((P/'SOURCE-SEAL.json').read_bytes())
before={Path(row['path']).relative_to(A.relative_to(R)/'candidate').as_posix():R/row['path'] for row in old['sourceClosure']}
after={Path(row['path']).relative_to(P.relative_to(R)/'candidate').as_posix():R/row['path'] for row in new['sourceClosure']}
assert set(before)==set(after)
changed=[];diffs=[]
for rel in sorted(before):
    a,b=before[rel],after[rel]
    if sha(a)!=sha(b):
        changed.append(dict(path=rel,beforeSha256=sha(a),afterSha256=sha(b)))
        diffs.extend(difflib.unified_diff(a.read_text(encoding='utf-8').splitlines(True),b.read_text(encoding='utf-8').splitlines(True),fromfile='r1/'+rel,tofile='r2/'+rel))
assert len(changed)==1 and changed[0]['path'].endswith('/NetaSessionLyrics.java')
(P/'R1-TO-R2.diff').write_text(''.join(diffs),encoding='utf-8',newline='\n')
manifest=dict(revision='r2',previousSourceSealSha256=sha(A/'SOURCE-SEAL.json'),sourceSealSha256=sha(P/'SOURCE-SEAL.json'),
              changedFromR1=changed,r1ToR2DiffSha256=sha(P/'R1-TO-R2.diff'),completeProductionDiffSha256=sha(P/'CANDIDATE.diff'),
              previousEvidencePreserved=True,acceptanceRulesChanged=False,versionMaskChanged=False,productionWrites=False)
(P/'REVISION-DELTA.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(sourceSealSha256=sha(P/'SOURCE-SEAL.json'),changed=changed,revisionDeltaSha256=sha(P/'REVISION-DELTA.json'))))
