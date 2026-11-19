from pathlib import Path
import hashlib, json, shutil

P = Path(__file__).resolve().parent
A = P / 'revisions/r1'
assert not A.exists()
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
seal = json.loads((P / 'CANDIDATE.json').read_bytes())
assert sha(P / 'CANDIDATE.json') == 'd0f01da3c36f9f0f46423da3152a44500e7d69eeb10c46db08fa9ef09d1d87a8'
rows = []
for name in ('CANDIDATE.json', 'BASELINE.json', 'CANDIDATE-DESIGN.md', 'API-FACTS.md', 'CANDIDATE.diff'):
    src = P / name
    dst = A / name
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(src, dst)
    rows.append(dict(path=name, bytes=dst.stat().st_size, sha256=sha(dst)))
for row in seal['candidateFiles']:
    for folder, pin in (('candidate', row['candidate']), ('baseline', row['baseline'])):
        if pin is None: continue
        src = P / folder / row['relative']
        assert sha(src) == pin['sha256']
        dst = A / folder / row['relative']
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(src, dst)
        rows.append(dict(path=dst.relative_to(A).as_posix(), bytes=dst.stat().st_size, sha256=sha(dst)))
(A / 'SOURCE-SEAL.json').write_text(json.dumps(dict(revision='r1', immutableArchive=True, files=rows,
    historicalPaths='Archived CANDIDATE.json retains original r1 live paths; candidate/baseline in this archive have identical pinned bytes.'), ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(archive=str(A), sealSha256=sha(A/'SOURCE-SEAL.json'), files=len(rows))))
