from pathlib import Path
import difflib, hashlib, json

P = Path(__file__).resolve().parent
R = P.parents[2]
S = P / 'candidate/target/java'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
inputs = json.loads((P / 'INPUTS.json').read_bytes())
assert all(sha(R / row['path']) == row['sha256'] for row in inputs['sourceInputs'] + inputs['watchedFiles'])
changes, source_rows, diffs = [], [], []
for row in inputs['sourceInputs']:
    src = R / row['path']
    dst = S / Path(row['path']).relative_to('target/java')
    source_rows.append(dict(path=dst.relative_to(R).as_posix(), sha256=sha(dst), bytes=dst.stat().st_size))
    if sha(src) != sha(dst):
        changes.append(dict(productionPath=row['path'], baselineSha256=row['sha256'], candidatePath=dst.relative_to(R).as_posix(), candidateSha256=sha(dst)))
        diffs.extend(difflib.unified_diff(src.read_text(encoding='utf-8').splitlines(True), dst.read_text(encoding='utf-8').splitlines(True), fromfile=row['path'], tofile=dst.relative_to(R).as_posix()))
assert {Path(row['productionPath']).name for row in changes} == {'NetaSessionLyrics.java', 'ExternalLyrics.java'}
(P / 'CANDIDATE.diff').write_text(''.join(diffs), encoding='utf-8', newline='\n')
out = dict(upstreamHead=inputs['upstreamHead'], changedFiles=changes, sourceClosure=source_rows,
           sources=len(source_rows), productionInputsUnchanged=True, productionWrites=False,
           installed=False, unitTestsRun=False, syntheticEvents=False, fullApkBuilt=False, deviceOperations=0,
           inputsSha256=sha(P/'INPUTS.json'), designSha256=sha(P/'DESIGN.md'), diffSha256=sha(P/'CANDIDATE.diff'))
(P / 'SOURCE-SEAL.json').write_text(json.dumps(out, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(changedFiles=changes, sources=len(source_rows), sourceSealSha256=sha(P/'SOURCE-SEAL.json'))))
