from pathlib import Path
import hashlib,json,shutil

P=Path(__file__).resolve().parent;R=P.parents[2];A=P.parent/'author'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
seal=json.loads((A/'SOURCE-SEAL.json').read_bytes())
assert sha(A/'SOURCE-SEAL.json')=='c4de9d5dd07b396e5c07387b091ba045d1f3ff55bfc5c3a58b72841e6034440e'
assert sha(A/'VERIFICATION.json')=='3b1b679e031746aec4f3a966a9aba3f40de05c1dfc6e5e20c04a8309074c294a'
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
inputs['revision']='r2'
inputs['previousRevision']=dict(path=A.relative_to(R).as_posix(),sourceSealSha256=sha(A/'SOURCE-SEAL.json'),verificationSha256=sha(A/'VERIFICATION.json'))
(P/'INPUTS.json').write_text(json.dumps(inputs,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
(P/'REVISION.md').write_text('''# Revision 2 — bounded version-tag work\n\nThe first revision is preserved in `../author`. Standards review found that `agrees` precedes LyricDocument's line limit and repeated ti tags can cause repeated Pattern compilation. This revision changes only NetaSessionLyrics: compute the expected title version mask once for the whole document and the actual mask once per ti tag, and replace the exact `(?<![a-z])token(?![a-z])` test with an ASCII-letter boundary scan. The recognized version list, bit positions, Chinese substring behavior, title/artist/length acceptance and all lifecycle behavior remain unchanged. No new acceptance policy or parser limit change is authorized.\n\nA complete production-to-r2 diff and a separate r1-to-r2 diff accompany the new seal. The fixed generator's 31 guards and run function remain unchanged; generation and actual SDK/host ABI plus strict API28 readback run again without installation.\n''',encoding='utf-8')
print(json.dumps(dict(revision='r2',copiedSources=len(seal['sourceClosure']),inputsSha256=sha(P/'INPUTS.json'))))
