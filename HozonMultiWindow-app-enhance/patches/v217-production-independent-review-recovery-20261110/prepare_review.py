"""Capture fixed review evidence and relocate the existing read-only audit."""
from pathlib import Path
import difflib
import hashlib
import json
import shutil
import sys

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
R = Path(__file__).resolve().parent
H = ROOT / 'patches/v217-mainline-integration-20261110'
F = ROOT / 'patches/v216-cumulative-independent-review-20261110/finalaudit'
OLD = F.parent / 'productionaudit'
CANDIDATE = ROOT / 'patches/v216-health-follow-cover-sr-retain-r3-isolated-20261110'

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def read(p):
    return json.loads(Path(p).read_bytes())

def save(name, value):
    with (R / name).open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
assert not (R / 'SOURCES.json').exists()
pinned = {
    H / 'production-verification.json': '001b12891d21f516538fab4027f88ffa396e9091011de1df33a25fb45eeea4ac',
    H / 'RECEPTION.json': '6e6ca7050475016074957c4a4bd4090b44bfb166009518fc0bf3504821b0ee2e',
    H / 'APPLICATION-PREFLIGHT.json': '477eb807c04c51819752f8e331e0eadddbf2cdbe9bfec167500d06f8c1fb1d64',
    H / 'BASELINE-PREFLIGHT.json': 'fd22a576fcc5e6091a52623ee27766f6511de4332123f79582efdde946bd2182',
    F / 'SHA256.json': '94ebb4597face990ec35d27a2fd8f938b9f081ec5be6499cf5f471441b5c549b',
    F / 'REVIEW.json': '8d523df4b31a74b7f4dfa9cee6db2d10cff3ff59abd0b331d86381f049955b05',
    CANDIDATE / 'SHA256.json': '2d59cf0bd8f0156790cb0431d137c0fdc9fec4d991a30005d621b42b35f19d47',
}
for path, expected in pinned.items():
    assert sha(path) == expected, str(path)
receipt = read(H / 'production-verification.json')
paths = set(pinned) | {
    OLD / 'audit_production.py', OLD / 'PLAN.md',
    H / 'INPUTS-BEFORE.json', H / 'HOST-APPLICATION-HUNKS.json',
    F / 'MEASURED.json', F / 'SELECTED-SCOPE.json',
    CANDIDATE / 'GENERATION.json',
    ROOT / receipt['featureGeneration']['report'],
    ROOT / receipt['combinedVerification']['report'],
    ROOT / 'patches/media-next-20261108/verify_combined.py',
    ROOT / 'patches/lyrics-health-r7-next-20261110/FREEZE.json',
}
paths.update(H / name for name in ('prepare_reception.py', 'apply_reviewed.py', 'verify_combined.py', 'finalize_production.py', 'freeze_inputs.py'))
paths.update(ROOT / 'scripts' / name for name in ('reverify_release.py', 'release_contract.py', 'snapshot_log_methods.py', 'verify_release.py', 'build_release.py', 'regenerate_features.py'))
sources = {}
for path in sorted(paths):
    relative = path.relative_to(ROOT).as_posix()
    destination = R / 'evidence' / relative
    destination.parent.mkdir(parents=True, exist_ok=True)
    assert not destination.exists()
    shutil.copyfile(path, destination)
    sources[relative] = {'sha256': sha(path), 'captured': destination.relative_to(R).as_posix()}
    assert sha(destination) == sources[relative]['sha256']
original = (OLD / 'audit_production.py').read_text(encoding='utf-8')
old_root = 'R=Path(__file__).resolve().parent;ROOT=R.parents[2]'
new_root = "R=Path(__file__).resolve().parent;ROOT=Path('E:/muwindown/HozonMultiWindow-app-enhance')"
old_f = "F=R.parent/'finalaudit'"
new_f = "F=Path('E:/muwindown/HozonMultiWindow-app-enhance/patches/v216-cumulative-independent-review-20261110/finalaudit')"
assert original.count(old_root) == original.count(old_f) == 1
relocated = original.replace(old_root, new_root).replace(old_f, new_f)
with (R / 'audit_production.py').open('x', encoding='utf-8', newline='') as stream:
    stream.write(relocated)
with (R / 'RELOCATION.diff').open('x', encoding='utf-8') as stream:
    stream.writelines(difflib.unified_diff(original.splitlines(True), relocated.splitlines(True), fromfile='original/audit_production.py', tofile='recovery/audit_production.py'))
save('RELOCATION.json', {'semanticChanges': False, 'changes': [{'old': old_root, 'new': new_root}, {'old': old_f, 'new': new_f}], 'originalSha256': sha(OLD / 'audit_production.py'), 'relocatedSha256': sha(R / 'audit_production.py'), 'reviewWritesRestrictedTo': R.as_posix()})
save('SOURCES.json', {'project': ROOT.as_posix(), 'sources': sources, 'productionReceiptSha256': sha(H / 'production-verification.json'), 'sourceCount': len(sources)})
print(json.dumps({'status': 'captured-and-relocated', 'sourceCount': len(sources), 'productionReceiptSha256': sha(H / 'production-verification.json'), 'productionWrites': False}))
