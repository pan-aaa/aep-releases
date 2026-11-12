"""Seal/verify this independent review directory only. Never writes outside it."""
from pathlib import Path
import argparse
import hashlib
import json
import sys

ROOT = Path(__file__).resolve().parent
EXCLUDED = {'MANIFEST.json', 'SEAL.json'}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def inventory():
    result = []
    for path in sorted(ROOT.rglob('*')):
        assert not path.is_symlink() and not getattr(path, 'is_junction', lambda: False)(), path
        if path.is_file() and path.relative_to(ROOT).as_posix() not in EXCLUDED:
            raw = path.read_bytes()
            result.append({'path': path.relative_to(ROOT).as_posix(), 'sha256': sha(raw), 'bytes': len(raw)})
    return result


def write(name, value):
    path = ROOT / name
    assert not path.exists(), path
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8', newline='\n')


def seal():
    assert json.loads((ROOT / 'FINAL-RECHECK.json').read_bytes())['status'] == 'passed'
    assert json.loads((ROOT / 'RESULT.json').read_bytes())['decision'] == 'accepted_for_new_release_freeze'
    rows = inventory()
    manifest = {'schema': 'independent-review-manifest-v1', 'date': '2026-11-12',
        'files': rows, 'excludedInventoryMetadata': sorted(EXCLUDED)}
    write('MANIFEST.json', manifest)
    write('SEAL.json', {'schema': 'independent-review-seal-v1', 'date': '2026-11-12',
        'status': 'sealed-static-combined-integration-review', 'manifestSha256': sha((ROOT / 'MANIFEST.json').read_bytes()),
        'files': len(rows), 'bytes': sum(i['bytes'] for i in rows), 'findings': 0, 'fusionCodeBlockers': 0,
        'fixedSnapshotSha256': '6525805f0ea67ec1ba4b3338398f8a7c059d5e67ecc4858e81d6268b02a790f5',
        'releaseApproved': False, 'newFreezeRequired': True, 'runtimeVerified': False,
        'excludedInventoryMetadata': sorted(EXCLUDED)})
    check()


def check():
    manifest_raw = (ROOT / 'MANIFEST.json').read_bytes()
    manifest = json.loads(manifest_raw)
    sealed = json.loads((ROOT / 'SEAL.json').read_bytes())
    assert sha(manifest_raw) == sealed['manifestSha256']
    rows = inventory()
    assert rows == manifest['files']
    assert len(rows) == sealed['files'] and sum(i['bytes'] for i in rows) == sealed['bytes']
    print(json.dumps({'status': 'verified', 'files': len(rows), 'bytes': sealed['bytes'],
        'manifestSha256': sha(manifest_raw), 'sealSha256': sha((ROOT / 'SEAL.json').read_bytes()),
        'resultSha256': sha((ROOT / 'RESULT.json').read_bytes()),
        'releaseProposalSha256': sha((ROOT / 'release-plan.proposed.json').read_bytes()),
        'runtimeVerified': False}))


if __name__ == '__main__':
    assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
    assert not sys.flags.optimize
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    check() if parser.parse_args().check else seal()
