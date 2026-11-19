from pathlib import Path
import hashlib, json, shutil

P = Path(__file__).resolve().parent
A = P / 'revisions/r2'
assert not A.exists()
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
seal = json.loads((P / 'CANDIDATE.json').read_bytes())
assert sha(P / 'CANDIDATE.json') == '0ce48b58cc4e9c99f016cea5583b87b78382f1974240fb004b24e324b7213558'
assert seal['revision'] == 'r2'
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
(A / 'SOURCE-SEAL.json').write_text(json.dumps(dict(revision='r2', immutableArchive=True, files=rows,
    historicalPaths='Archived CANDIDATE.json retains live paths pinned at r2; archived candidate/baseline have identical bytes.'), ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(archive=str(A), sealSha256=sha(A/'SOURCE-SEAL.json'), files=len(rows))))
