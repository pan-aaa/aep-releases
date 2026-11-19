from pathlib import Path
import hashlib,json
P=Path(__file__).resolve().parent;R=P.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
inputs=json.loads((P/'INPUTS.json').read_bytes())
assert all(sha(R/x['path'])==x['sha256'] for x in inputs['productionReadInputs'])
assert all(sha(P/x['localPath'])==x['sha256'] for x in inputs['evidence'])
out=dict(status='complete',head=inputs['head'],commitDateUtc=inputs['commitDateUtc'],upstreamFilesVerified=inputs['rootSnapshot']['files'],
         report=dict(path=(P/'AUDIT.md').relative_to(R).as_posix(),sha256=sha(P/'AUDIT.md')),
         inputs=dict(path=(P/'INPUTS.json').relative_to(R).as_posix(),sha256=sha(P/'INPUTS.json')),
         productionReadInputsUnchanged=True,productionWrites=False,upstreamExecuted=False,
         auditBuildsRun=False,unitTestsRun=False,deviceOperations=0,
         followupCandidate='patches/neta-upstream-compat-20261119/author',
         findings=['Optional/empty original ARTIST incorrectly rejects valid ready documents in r2.',
                   'Preserved contradictory LRC identity tags reach the source ready path without consumer validation.',
                   'Initial loading grace and post-source fallback are strategy corrections, not field-type violations or atomic guarantees.',
                   'Upstream local pipeline supports sidecar/matched-platform/cloud lyrics, not demonstrated embedded lyric extraction.',
                   'Upstream fallback source marker is internal cache/log metadata, not an external v1 provenance field.'])
(P/'RESULT.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='complete',reportSha256=sha(P/'AUDIT.md'),resultSha256=sha(P/'RESULT.json'))))
