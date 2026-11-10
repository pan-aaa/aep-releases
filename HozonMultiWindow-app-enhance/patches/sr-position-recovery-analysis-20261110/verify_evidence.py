"""Read-only evidence audit. No build, unit test, APK/DEX parsing or device I/O."""
from pathlib import Path
import hashlib
import json

ROOT = Path(__file__).resolve().parent


def sha(blob):
    return hashlib.sha256(blob).hexdigest()


def read_json(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


pins = read_json(ROOT / 'SOURCE-PINS.json')['sources']
for pin in pins:
    blob = Path(pin['source']).read_bytes()
    require(len(blob) == pin['bytes'] and sha(blob) == pin['sha256'], 'source drift: ' + pin['source'])
    if pin['snapshot']:
        require((ROOT / pin['snapshot']).read_bytes() == blob, 'snapshot mismatch: ' + pin['snapshot'])

original = read_json(Path(next(p['source'] for p in pins if p['id'] == 'v215_refs')))
selected = read_json(ROOT / 'evidence/v215-selected-methods.json')
identity = lambda m: (m['dex'], m['owner'], m['name'], m['prototype'])
lookup = {identity(m): m for m in original['methods']}
units_checked = 0
for method in selected['methods']:
    require(method == lookup[identity(method)], 'selected method differs: ' + str(identity(method)))
    raw = bytearray()
    next_unit = 0
    for instruction in method['code']['instructions']:
        require(instruction['codeUnit'] == next_unit, 'instruction gap/overlap')
        require(instruction['fileOffset'] == method['codeOffset'] + 16 + 2 * next_unit, 'instruction offset mismatch')
        raw.extend(b''.join(int(word, 16).to_bytes(2, 'little') for word in instruction['raw']))
        next_unit += len(instruction['raw'])
    require(next_unit == method['code']['codeUnits'], 'code unit total mismatch')
    require(sha(raw) == method['code']['instructionBytesSha256'], 'existing raw instruction digest mismatch')
    units_checked += next_unit

manifest_path = ROOT / 'SHA256.json'
require(manifest_path.exists(), 'seal manifest missing')
manifest = read_json(manifest_path)
excluded = {'SHA256.json', 'SEAL-RECEIPT.json'}
actual = {str(p.relative_to(ROOT)).replace('\\', '/') for p in ROOT.rglob('*') if p.is_file() and p.name not in excluded}
require(actual == set(manifest['files']), 'sealed file set changed')
for relative, expected in manifest['files'].items():
    blob = (ROOT / relative).read_bytes()
    require(len(blob) == expected['bytes'] and sha(blob) == expected['sha256'], 'sealed payload drift: ' + relative)
receipt = read_json(ROOT / 'SEAL-RECEIPT.json')
require(receipt['manifestSha256'] == sha(manifest_path.read_bytes()), 'manifest receipt mismatch')
print(json.dumps({'status': 'pass', 'sourcesUnchanged': len(pins),
                  'selectedMethodsExact': len(selected['methods']),
                  'instructionCodeUnitsVerifiedFromExistingRefs': units_checked,
                  'sealedPayloadFiles': len(actual),
                  'manifestSha256': receipt['manifestSha256'],
                  'readOnlyAudit': True, 'runtimeVerified': False,
                  'srRecoveryProven': False}, ensure_ascii=False))
