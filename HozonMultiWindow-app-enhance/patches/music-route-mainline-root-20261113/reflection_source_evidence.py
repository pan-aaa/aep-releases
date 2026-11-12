"""Preserve bounded source anchors; this is not a runtime reflection verifier."""
from pathlib import Path
import hashlib, json, re
P=Path(__file__).resolve().parent;R=P.parents[1]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p:json.loads(p.read_bytes())
core=R/'patches/car1-package-update-mainline-root-20261113'
rows=read(core/'PREPARATION.json')['files']+read(P/'PREPARATION.json')['files']
paths=sorted({row['path'] for row in rows if row['path'].endswith('.java')})
assert len(paths)==6
pattern=re.compile(r'Class\.forName\(|\.get(?:Declared)?(?:Method|Field|Constructor)\(|\.invoke\(|\.newInstance\(|\.setAccessible\(')
evidence=[]
for rel in paths:
    old=core/'before'/rel
    if not old.exists():old=P/'before'/rel
    current=R/rel
    def anchors(path):
        return [{'line':i,'text':line.strip()} for i,line in enumerate(path.read_text(encoding='utf-8').splitlines(),1)
                if pattern.search(line)]
    before,after=anchors(old),anchors(current)
    evidence.append(dict(path=rel,baseline=old.relative_to(R).as_posix(),baselineSha256=sha(old),
                         currentSha256=sha(current),beforeAnchors=before,afterAnchors=after,
                         matchedPhysicalLinesTextEqual=[r['text'] for r in before]==[r['text'] for r in after]))
preserved=read(R/'patches/cross-app-oem-follow-diagnostics-20261113/validation/whole-method-invariants.json')
report=dict(status='source-anchor-evidence-only',files=evidence,routeWholeMethodEvidence=preserved,
            routeWholeMethodEvidenceSha256=sha(R/'patches/cross-app-oem-follow-diagnostics-20261113/validation/whole-method-invariants.json'),
            scope='Physical lines matching listed reflection API spellings only; not Java parsing, target resolution, receiver dataflow, JNI, ART policy or device execution.',
            reflectionRuntimeVerified=False,fullReflectionAbiVerified=False,releaseApproved=False)
(P/'REFLECTION-SOURCE-EVIDENCE.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(files=len(paths),matchedPhysicalLinesEqual=all(r['matchedPhysicalLinesTextEqual'] for r in evidence),
                      reflectionRuntimeVerified=False)),flush=True)
