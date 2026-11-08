"""Verify sealed Unity evidence against current input bytes; no runtime claims."""
from pathlib import Path
import datetime
import hashlib
import importlib.util
import json

ROOT = Path(__file__).resolve().parents[3]
BASE = ROOT / 'specs/enhancement-roadmap/parallel-20261107/geometry-lcc/unity-consumer-bindings-20261108'

def read(name):
    return json.loads((BASE / name).read_text(encoding='utf-8'))

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

checks = []
def check(name, condition):
    checks.append({'name': name, 'passed': bool(condition)})

for item in read('OUTPUT-SHA256.json')['files']:
    path = BASE / item['path']
    check('sealed output: ' + item['path'], path.is_file() and path.stat().st_size == item['bytes'] and sha(path) == item['sha256'])
sources = read('INPUT-SHA256.json')['sources']
for item in sources:
    path = Path(item['path'])
    check('current input: ' + str(path), path.is_file() and sha(path) == item['sha256'])
    if item.get('snapshot'):
        check('input snapshot: ' + item['snapshot'], sha(BASE / item['snapshot']) == item['sha256'])

spec = importlib.util.spec_from_file_location('unity_receipt_formats', BASE / 'local_formats.py')
formats = importlib.util.module_from_spec(spec)
spec.loader.exec_module(formats)
metadata = formats.Metadata(Path(next(s['path'] for s in sources if s['path'].endswith('global-metadata.dat'))))
elf = formats.Elf(Path(next(s['path'] for s in sources if s['path'].endswith('libil2cpp.so'))))
targets = read('TARGET-METHODS.json')['methods']
check('seven distinct method indices', len(targets) == len({r['methodIndex'] for r in targets}) == 7)
for row in targets:
    addr = int(row['rva'], 16)
    slot = int(row['rvaProof']['slotVa'], 16)
    check('metadata token and relocated executable entry: ' + row['name'], metadata.methods[row['methodIndex']][5] == int(row['token'], 16) and elf.reloc.get(slot) == addr and elf.executable(addr) and elf.offset(addr) == int(row['fileOffset'], 16))
for row in read('TARGET-BODY-WINDOWS.json')['bodies']:
    raw = (BASE / row['file']).read_bytes()
    offset = elf.offset(int(row['startRva'], 16))
    check('body against current SO: ' + row['name'], sha(BASE / row['file']) == row['sha256'] and raw == elf.b[offset:offset + len(raw)])
for row in read('HOST-METHOD-BEFORE-DIFF.json')['methods']:
    source = Path(row['source'])
    lines = source.read_bytes().decode('utf-8').splitlines(keepends=True)
    block = ''.join(lines[row['startLine'] - 1:row['endLine']]).encode('utf-8')
    check('unchanged host and method: ' + row['method'], sha(source) == row['sourceSha256'] and block == (BASE / row['before']).read_bytes() and (BASE / row['diff']).stat().st_size == 0)

passed = all(row['passed'] for row in checks)
receipt = {
    'at': datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
    'status': 'passed' if passed else 'failed',
    'scope': 'Sealed evidence integrity, current inputs, metadata token, ELF relocation, executable address, raw body and unchanged host methods. Decoder semantics not independently proven.',
    'runtimeVerified': False,
    'checkCount': len(checks),
    'checks': checks,
    'remaining': ['action-to-receiver dispatch', 'Java field keys and ADASSignal conversion', 'virtual targets', 'coordinates and float thresholds', 'material arbitration', 'runtime consumption and pixels'],
}
output = Path(__file__).with_name('unity-bindings-20261108-receipt.json')
output.write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': receipt['status'], 'checks': len(checks), 'failures': [r for r in checks if not r['passed']]}, ensure_ascii=False))
raise SystemExit(0 if passed else 1)
