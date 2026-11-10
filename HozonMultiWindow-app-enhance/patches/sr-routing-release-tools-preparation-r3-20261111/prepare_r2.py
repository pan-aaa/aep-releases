"""Seed a separate r2 candidate from the immutable, rejected r1 tool candidate."""
import hashlib
import json
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PRIOR = ROOT / 'patches/sr-routing-release-tools-preparation-20261111'
PRIOR_SHA = '264cc9ee91e56ee3f32ccc1f56d8e9a65631bf72fcb80b4c901f90ca4eed5f4c'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    if (HERE / 'PINS.json').exists() or sha(PRIOR / 'SHA256.json') != PRIOR_SHA:
        raise ValueError('Preserve existing r2 or unexpected predecessor seal')
    manifest = json.loads((PRIOR / 'SHA256.json').read_bytes())
    expected = set(manifest['files']) | {'SHA256.json', 'SEAL.json'}
    if {p.relative_to(PRIOR).as_posix() for p in PRIOR.rglob('*') if p.is_file()} != expected:
        raise ValueError('Predecessor file set changed')
    for name, row in manifest['files'].items():
        source = PRIOR / name
        if source.stat().st_size != row['bytes'] or sha(source) != row['sha256']:
            raise ValueError('Predecessor payload drift: ' + name)
    names = [p.name for p in PRIOR.glob('*.py')]
    names += ['run_mainline.ps1']
    names += [p.relative_to(PRIOR).as_posix() for folder in ('baseline', 'support') for p in (PRIOR / folder).rglob('*') if p.is_file()]
    for name in sorted(names):
        destination = HERE / name
        destination.parent.mkdir(parents=True, exist_ok=True)
        with destination.open('xb') as stream:
            stream.write((PRIOR / name).read_bytes())
    for name in ('SHA256.json', 'SEAL.json'):
        destination = HERE / 'inputs/predecessor' / name
        destination.parent.mkdir(parents=True, exist_ok=True)
        with destination.open('xb') as stream:
            stream.write((PRIOR / name).read_bytes())
    pins = json.loads((PRIOR / 'PINS.json').read_bytes())
    pins['schema'] = 'sr-routing-v219-tool-pins-r2-v1'
    pins['predecessorCandidate'] = {'path': (PRIOR / 'SHA256.json').relative_to(ROOT).as_posix(), 'sha256': PRIOR_SHA}
    pins['sourceSeals'][pins['predecessorCandidate']['path']] = PRIOR_SHA
    pins['combinedSupportPins'] = {
        (HERE / Path(name).name).parent.joinpath('support', Path(name).name).relative_to(ROOT).as_posix(): value
        for name, value in pins['combinedSupportPins'].items()}
    with (HERE / 'PINS.json').open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(pins, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    print(json.dumps({'status': 'r2-seeded-only', 'copiedPayloads': len(names), 'predecessorManifest': PRIOR_SHA,
                      'productionApplied': False, 'compilationPerformed': False}))


if __name__ == '__main__':
    main()
