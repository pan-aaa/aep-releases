"""Reuse already reviewed drivers byte-for-byte in this integration directory."""
from pathlib import Path
import hashlib, json
P = Path(__file__).resolve().parent
R = P.parents[1]
S = R / 'patches/car2-gap-mainline-root-20261112'
pins = {'generate.py':'7247954e1044792414d77da98e13ac16956c36fcb9c6c5089774b8565bdccf47',
        'verify_offline.py':'cb444ff25459977a308c719acd8318c3c3bc8caa8e12a0d5a5716e62584db1b4',
        'validate_production.py':'fa2fb107886ccd7af6eb0ef2607e21f2fbcbb9b15f0b9f7de4b7cbd430aff447'}
for rel, digest in pins.items():
    assert hashlib.sha256((S / rel).read_bytes()).hexdigest() == digest, rel
    assert not (P / rel).exists(), 'Do not replace an existing driver'
for rel in pins:
    (P / rel).write_bytes((S / rel).read_bytes())
receipt = dict(status='drivers-prepared-only-not-executed', origin=S.relative_to(R).as_posix(),
               byteIdenticalDrivers=pins, productionWritten=False,
               boundary='Each driver resolves the new __file__ parent; generation requires local successful APPLICATION; validation requires local successful GENERATION. Same full SDK/host/API28 checks and legacy real-log comparisons.')
(P / 'DRIVER-ORIGINS.json').write_text(json.dumps(receipt, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status=receipt['status'], drivers=len(pins))), flush=True)
