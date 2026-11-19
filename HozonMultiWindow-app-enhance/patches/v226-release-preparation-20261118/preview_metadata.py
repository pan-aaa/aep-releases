"""Reproduce the unapproved version/description preview from local pinned preimages.

This preview intentionally retains the historical generation/allowlist binding.
Only prepare_metadata_candidate.py may materialize the final root-bound candidate.
"""
from pathlib import Path
import argparse
import difflib
import hashlib
import json

P = Path(__file__).resolve().parent


def encode(value):
    return (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8')


def require(ok, message):
    if not ok:
        raise ValueError(message)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    inputs = json.loads((P / 'INPUTS.json').read_bytes())
    before = {}
    for name, row in inputs['metadataPreviewPreimages'].items():
        raw = (P / 'before' / name).read_bytes()
        require(hashlib.sha256(raw).hexdigest() == row['sha256'], 'Metadata preimage differs: ' + name)
        before[name] = raw
    plan = json.loads(before['metadata/release-plan.json'])
    meta = json.loads(before['metadata/aep.json'])
    require(plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.25', 'Wrong preview base')
    prefix = (P / 'DESCRIPTION-PREFIX.txt').read_bytes()
    require(hashlib.sha256(prefix).hexdigest() == inputs['descriptionPrefix']['sha256'], 'Prefix differs')
    require(prefix.decode().startswith('V1.3.1\n【增强修订】V2.0.26') and prefix.endswith(b'\n'), 'Wrong prefix')
    old_tail = meta['description'].split('\n', 2)[2]
    candidate_plan = dict(plan, enhancementRevision='V2.0.26')
    candidate_meta = dict(meta, description=prefix.decode('utf-8') + old_tail)
    require({key for key in plan if plan[key] != candidate_plan[key]} == {'enhancementRevision'},
            'Unexpected plan preview change')
    require({key for key in meta if meta[key] != candidate_meta[key]} == {'description'},
            'Unexpected AEP preview change')
    outputs = {}
    for name, value in [('metadata/release-plan.json', candidate_plan), ('metadata/aep.json', candidate_meta)]:
        raw = encode(value)
        outputs['candidate/' + name] = raw
        outputs['diffs/' + Path(name).name + '.diff'] = ''.join(difflib.unified_diff(
            before[name].decode('utf-8').splitlines(True), raw.decode('utf-8').splitlines(True),
            fromfile='production-preview-preimage/' + name, tofile='unapproved-preview/' + name)).encode('utf-8')
    if args.check:
        require(all((P / name).read_bytes() == raw for name, raw in outputs.items()), 'Preview output differs')
    else:
        require(all(not (P / name).exists() for name in outputs), 'Preview exists; use --check')
        for name, raw in outputs.items():
            path = P / name
            path.parent.mkdir(parents=True, exist_ok=True)
            with path.open('xb') as stream:
                stream.write(raw)
    print(json.dumps(dict(status='metadata-preview-checked' if args.check else 'metadata-preview-created',
                          reviewed=False, finalBusinessBinding=False, productionWritten=False)))


if __name__ == '__main__':
    main()
