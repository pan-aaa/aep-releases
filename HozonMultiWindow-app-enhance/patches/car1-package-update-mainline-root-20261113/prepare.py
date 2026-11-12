"""Prepare exact sources for reviewed package-update fusion; never write production."""
from pathlib import Path
import difflib, hashlib, json
P = Path(__file__).resolve().parent
R = P.parents[1]
A = R / 'patches/car1-neta-update-coldstart-followup-20261112'
E = R / 'patches/car1-package-update-exporter-r2-20261113'
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
read = lambda p: json.loads(p.read_bytes())
assert not (P / 'PREPARATION.json').exists(), 'Do not replace fixed preimages'
assert sha(A / 'SEAL.json') == '0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a'
assert sha(E / 'SEAL.json') == '56f777b03398ce16b6afd53b1d2230b9fd4b2357c6b5a5720b3c0f4b14deed79'
base = R / 'patches/car2-gap-mainline-root-20261112/PRODUCTION-REVIEW-RECEPTION.json'
assert read(base)['status'] == 'accepted-car2-production-integration'
assert not read(R / 'metadata/release-plan.json')['reviewed']
files = []
for row in read(A / 'CHANGES.json'):
    destination = R / row['path']
    source = A / 'candidate/project' / row['path']
    assert sha(destination) == row['beforeSha256'] and sha(source) == row['afterSha256'], row['path']
    before = P / 'before' / row['path']
    before.parent.mkdir(parents=True, exist_ok=True)
    before.write_bytes(destination.read_bytes())
    delta = ''.join(difflib.unified_diff(destination.read_text(encoding='utf-8').splitlines(keepends=True),
                    source.read_text(encoding='utf-8').splitlines(keepends=True),
                    fromfile='a/' + row['path'], tofile='b/' + row['path']))
    patch = P / 'diffs' / (destination.name + '.diff')
    patch.parent.mkdir(parents=True, exist_ok=True)
    patch.write_text(delta, encoding='utf-8', newline='\n')
    files.append(dict(row, source=source.relative_to(R).as_posix(),
                      rootDiff=patch.relative_to(P).as_posix(), rootDiffSha256=sha(patch)))
dependency = read(E / 'DEPENDENCY.json')
for name, key in [('export_music_identity.py', 'candidateExporterSha256'), ('f10_contract.py', 'candidateHelperSha256')]:
    source = E / name
    destination = R / 'scripts' / name
    assert not destination.exists() and sha(source) == dependency[key], name
    files.append(dict(path=destination.relative_to(R).as_posix(), source=source.relative_to(R).as_posix(),
                      beforeSha256=None, afterSha256=sha(source)))
assert len(files) == 7
result = dict(status='prepared-only-awaiting-independent-candidate-review', files=files,
              car2ProductionReviewReceiptSha256=sha(base),
              authorSealSha256=sha(A / 'SEAL.json'), exporterIncrementSealSha256=sha(E / 'SEAL.json'),
              productionWritten=False, releaseApproved=False, runtimeVerified=False,
              integrationBoundary='Only exact seven sources; preserve Car2 and strict Owner; regenerate full 45/197 and validate after reviewed application')
(P / 'PREPARATION.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status=result['status'], exactFiles=len(files), productionWritten=False)), flush=True)
