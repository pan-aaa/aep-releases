"""Read-only author bundle verification; writes only this reception directory."""
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
BUNDLE = ROOT / 'patches/strict-app-owner-followup-20261112-v221'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

seal = json.loads((BUNDLE / 'SEAL.json').read_bytes())
assert sha(BUNDLE / 'SEAL.json') == '9ea32af1116b91de88e719dab6524f8211083b4ebbc60a4ade10a4c8e8d05ab0'
assert sha(BUNDLE / 'MANIFEST.json') == seal['manifestSha256']
manifest = json.loads((BUNDLE / 'MANIFEST.json').read_bytes())
rows = manifest['files']
assert len(rows) == seal['files'] == 1495
for row in rows:
    path = BUNDLE / row['path']
    assert path.resolve().is_relative_to(BUNDLE.resolve()), row['path']
    assert path.stat().st_size == row['bytes'], row['path']
    assert sha(path) == row['sha256'], row['path']
assert sha(BUNDLE / 'REPORT.md') == seal['finalReportSha256']
assert sha(BUNDLE / 'CONTRACT.md') == seal['contractSha256']
verification = json.loads((BUNDLE / 'verification-r2/REPORT.json').read_bytes())
assert verification['status'] == 'passed'
assert verification['readbackDefinitionsEqual']
assert verification['frozenDependenciesUnchanged']
assert verification['dexClasses'] == 161
freeze = json.loads((BUNDLE / 'inputs/V221-FREEZE.json').read_bytes())
for path, expected in freeze['inputs'].items():
    assert sha(ROOT / path) == expected, path
report = dict(status='passed', authorPayloads=len(rows),
              manifestSha256=sha(BUNDLE / 'MANIFEST.json'),
              sealSha256=sha(BUNDLE / 'SEAL.json'),
              productionInputsChecked=len(freeze['inputs']),
              compiledClasses=verification['dexClasses'],
              integrated=False, providerRegistered=False,
              runtimeAuthorityVerified=False,
              scope='Bundle integrity and current frozen production only; independent implementation review pending')
(HERE / 'REPORT.json').write_text(json.dumps(report, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
print(json.dumps(report, ensure_ascii=False))
