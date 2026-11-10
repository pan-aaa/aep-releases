"""One-shot read-only baseline capture; writes only this candidate directory."""
import hashlib
import json
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load(path):
    return json.loads(path.read_bytes())


def save(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def main():
    if (HERE / 'PINS.json').exists():
        raise ValueError('Preserve the original captured pins')
    freeze_name = 'patches/verify-const4-v218-20261110/FREEZE.json'
    freeze_sha = '0e447f595fa4a112f18778c88685fa8ef214d17431c5977b0dadb62d2242b2ed'
    if sha(ROOT / freeze_name) != freeze_sha:
        raise ValueError('Unexpected V218 verification freeze')
    before = inventory()
    if before != load(ROOT / freeze_name)['inputs']:
        raise ValueError('Current production is not the verified V218 baseline')
    plan = load(ROOT / 'metadata/release-plan.json')
    libraries = ['scripts/' + name + '.py' for name in
                 ('reverify_release', 'release_contract', 'snapshot_log_methods', 'smali_static_checks', 'regenerate_logging')]
    support = 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
    # Keep exact support copies here so the future verifier can watch normal project-relative paths.
    combined_support = {}
    for name in ('platform_abi.py', 'CandidateAssembler.java'):
        source = ROOT.parent / support / name
        destination = HERE / 'support' / name
        destination.parent.mkdir(parents=True, exist_ok=True)
        with destination.open('xb') as stream:
            stream.write(source.read_bytes())
        if sha(destination) != sha(source):
            raise ValueError('Support copy drift')
        combined_support[destination.relative_to(ROOT).as_posix()] = sha(destination)
    read_names = libraries + [freeze_name, 'metadata/feature-generation.json', 'metadata/local-tools.json',
        'metadata/logging-generation-dependencies.json', 'scripts/regenerate_features.py',
        'patches/media-next-20261108/verify_combined.py', 'patches/media-next-20261108/NETEASE-INTEGRATION.json',
        'patches/v218-mainline-integration-20261110/RECEPTION.json',
        'patches/v218-mainline-integration-20261110/apply_reviewed.py',
        'patches/v218-mainline-integration-20261110/finalize_production.py',
        'patches/v218-mainline-integration-20261110/verify_combined.py',
        'patches/v218-mainline-integration-20261110/freeze_inputs.py',
        plan['previousRecord']['path'], plan['featureGeneration']['report']]
    old = load(ROOT / plan['featureGeneration']['report'])
    read_names += list(old['generatorScripts'])
    read_names += [x['beforeFile'] for x in plan['allowedChanges'] if x.get('beforeFile')]
    rec = load(ROOT / 'patches/v218-mainline-integration-20261110/RECEPTION.json')
    read_names += [rec['actualFrameworkSurface']['path']]
    source_seals = {
        'patches/sr-routing-mainline-preparation-independent-review-20261110/SHA256.json':
            '07dd189a4e662149021ee590cddcdd8e5a66365ef6e70d3fd108191a6a6d0ee5',
        'patches/sr-routing-observation-integration-manifest-20261110/SHA256.json':
            'ae97740b59b35bc919097eceeeee7b608cdc0d6ec468df09d24abdd8cbd94736',
        'patches/sr-routing-observation-r2-20261110/SHA256.json':
            '63494254ffb12777a982db7b836a55308f7c53d47e50263c784e97aecf3b33f9',
        'patches/sr-routing-observation-r2-20261110/inputs/base/SHA256.json':
            '3fa96c5be0fa45423bdff7493536f9fd97003a9f173e25cad676eeaed5730849',
        'patches/sr-routing-observation-r2-independent-review-20261110/SHA256.json':
            '6ddc8fdb952a82ac8c5fddea5e68c33782196698b189f1a0d9332a080fee8296',
        'patches/sr-routing-observation-independent-review-20261110/SHA256.json':
            'b436a87d827ca04d3fe6f2dd77038de514e6a5c3f0497fa9a8b1e3e9f54a0e6b'}
    for name, value in source_seals.items():
        if sha(ROOT / name) != value:
            raise ValueError('Unexpected source seal: ' + name)
    for name in ('aep.json', 'release-plan.json', 'feature-generation.json'):
        destination = HERE / 'baseline' / name
        destination.parent.mkdir(parents=True, exist_ok=True)
        with destination.open('xb') as stream:
            stream.write((ROOT / 'metadata' / name).read_bytes())
    save(HERE / 'baseline/INPUTS.json', before)
    pins = {'schema': 'sr-routing-v219-tool-pins-v1',
            'baselineFreeze': {'path': freeze_name, 'sha256': freeze_sha},
            'baselineInputSetSha256': hashlib.sha256(json.dumps(before, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
            'previousRecord': plan['previousRecord'], 'sourceSeals': source_seals,
            'libraryPins': {name: sha(ROOT / name) for name in libraries},
            'readPins': {name: sha(ROOT / name) for name in sorted(set(read_names))},
            'v218Reception': 'patches/v218-mainline-integration-20261110/RECEPTION.json',
            'combinedSupportRoot': str(ROOT.parent / support), 'combinedSupportPins': combined_support,
            'productionApplied': False, 'runtimeVerified': False, 'srRecoveryProven': False}
    if inventory() != before:
        raise ValueError('Production drift during capture; preserve evidence and recapture separately')
    save(HERE / 'PINS.json', pins)
    print(json.dumps({'status': 'captured-read-only', 'inputs': len(before),
                      'inputSetSha256': pins['baselineInputSetSha256'], 'readPins': len(pins['readPins'])}))


if __name__ == '__main__':
    main()
