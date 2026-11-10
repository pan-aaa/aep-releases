"""Receive the independently sealed SR analysis without modifying its outputs."""
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SOURCE = ROOT / 'patches/sr-runtime-recheck-20261109'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

assert not (HERE / 'SR-RECEIPT.json').exists(), 'Preserve reception'
manifest_path = SOURCE / 'SHA256.json'
seal = json.loads((SOURCE / 'SEAL-RECEIPT.json').read_bytes())
assert seal['status'] == 'sealed' and seal['manifestSha256'] == sha(manifest_path)
assert sha(manifest_path) == 'd11bdc778199c04850c810f0666874fd1da7bf255396d5fddd65c9597997874b'
rows = json.loads(manifest_path.read_bytes())['files']
expected = {row['path'] for row in rows}
assert len(expected) == len(rows) == seal['files'] == 97
actual = {p.relative_to(SOURCE).as_posix() for p in SOURCE.rglob('*') if p.is_file()}
assert actual == expected | {'SHA256.json', 'SEAL-RECEIPT.json'}, 'Sealed file set differs'
total = 0
for row in rows:
    path = SOURCE / row['path']
    assert path.resolve().is_relative_to(SOURCE.resolve())
    assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], row['path']
    total += row['bytes']
assert total == seal['bytes']
result = json.loads((SOURCE / 'RESULT.json').read_bytes())
assert result['indirectRuntimeImpactExcluded'] is False
receipt = dict(status='received-sealed-analysis-runtime-rendering-unresolved', files=len(rows),
    bytes=total, manifestSha256=sha(manifest_path), resultSha256=sha(SOURCE / 'RESULT.json'),
    directSrChanges=False, indirectRuntimeImpactExcluded=False, pixelAcceptance=False,
    note='Independent analysis received, not a repair candidate or successful rendering check.',
    deviceOperations=0, oldEvidenceWrites=False)
(HERE / 'SR-RECEIPT.json').write_bytes((json.dumps(receipt, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
print(json.dumps(receipt))
