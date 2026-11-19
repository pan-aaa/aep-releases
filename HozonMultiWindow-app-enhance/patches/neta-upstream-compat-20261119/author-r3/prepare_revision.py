from pathlib import Path
import hashlib,json,shutil

P=Path(__file__).resolve().parent;R=P.parents[2];A=P.parent/'author-r2'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
seal=json.loads((A/'SOURCE-SEAL.json').read_bytes())
assert sha(A/'SOURCE-SEAL.json')=='8abbb5b80c7f5a732a3da1a00e8737a0e0df5605ea050c4a99494a8df9151afb'
assert sha(A/'VERIFICATION.json')=='ab5ceca71c277ff1d727d11231a581f1133b0ad2868dd479ae72546b6b79e743'
assert not (P/'candidate').exists()
for row in seal['sourceClosure']:
    src=R/row['path'];assert sha(src)==row['sha256']
    rel=src.relative_to(A/'candidate')
    dst=P/'candidate'/rel;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,dst)
for name in ['INPUTS.json','DESIGN.md','seal_candidate.py','prepare_generation.py','prepare_validation.py']:
    shutil.copyfile(A/name,P/name)
inputs=json.loads((P/'INPUTS.json').read_bytes())
assert all(sha(R/row['path'])==row['sha256'] for row in inputs['sourceInputs']+inputs['watchedFiles'])
inputs['sourceRoot']=(P/'candidate/target/java').relative_to(R).as_posix()
inputs['revision']='r3'
inputs['previousRevision']=dict(path=A.relative_to(R).as_posix(),sourceSealSha256=sha(A/'SOURCE-SEAL.json'),verificationSha256=sha(A/'VERIFICATION.json'))
(P/'INPUTS.json').write_text(json.dumps(inputs,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
(P/'REVISION.md').write_text('''# Revision 3 — bounded source-tag normalization

The earlier revisions and all real output remain in `../author` and `../author-r2`. Revision 2 passed static generation, actual host/SDK ABI validation and strict API28 readback, but is explicitly not accepted for integration because artist component comparison repeatedly split and normalized values.

This revision changes only NetaSessionLyrics, within its existing class. The expected title and artist whole strings are normalized once per source document; each ti/ar whole string is normalized once for its tag. Version masks retain the r2 once-per-document/ti behavior. Whole-artist compatibility still short-circuits before component splitting. When component matching is first required, the expected artist is split and each token normalized once for the document; each actual artist is split and each token normalized once for that tag. A static Pattern uses the exact previous separator expression and default split limit. Nested comparisons use only nonempty normalized tokens and bidirectional containment. Empty-string compatibility, shared-singer acceptance, duplicate-tag checks, version words/masks, limits and lifecycle behavior remain unchanged.

No new class, acceptance policy, parser limit, unit test or synthetic event is introduced. A complete production-to-r3 diff and separate r2-to-r3 diff accompany the new seal. Real fixed-tool generation preserves all 31 original guards and the run function, followed by actual SDK/host ABI validation and strict API28 assembly/readback without installation.
''',encoding='utf-8')
print(json.dumps(dict(revision='r3',copiedSources=len(seal['sourceClosure']),inputsSha256=sha(P/'INPUTS.json'))))
