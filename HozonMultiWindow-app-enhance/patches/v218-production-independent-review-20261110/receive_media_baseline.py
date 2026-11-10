"""Bind mainline's existing read-only vehicle receipt; no device access."""
from pathlib import Path
import hashlib
import json

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
SOURCE = ROOT / '.work/media-follow-version-20261110T202740'
records = json.loads((SOURCE / 'COMMANDS.json').read_bytes())
assert records['deviceWrites'] is False and len(records['commands']) == 2
bindings = {}
for name in ['COMMANDS.json', 'state.stdout.bin', 'state.stderr.bin',
             'mounted-sha256.stdout.bin', 'mounted-sha256.stderr.bin']:
    raw = (SOURCE / name).read_bytes()
    out = HERE / 'media-baseline' / name
    out.parent.mkdir(exist_ok=True)
    with out.open('xb') as stream:
        stream.write(raw)
    bindings[(SOURCE / name).relative_to(ROOT).as_posix()] = dict(
        sha256=hashlib.sha256(raw).hexdigest(), sizeBytes=len(raw),
        captured=out.relative_to(HERE).as_posix())
for command in records['commands']:
    name = command['label']
    raw = (HERE / 'media-baseline' / (name + '.stdout.bin')).read_bytes()
    assert command['exitCode'] == 0 and len(raw) == command['stdoutBytes']
    assert hashlib.sha256(raw).hexdigest() == command['stdoutSha256']
    assert command['stderrBytes'] == 0
assert (HERE / 'media-baseline/state.stdout.bin').read_bytes().strip() == b'device'
expected = '7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65'
actual = (HERE / 'media-baseline/mounted-sha256.stdout.bin').read_bytes().decode('utf-8').split()[0]
assert actual == expected
result = dict(status='received-and-local-receipt-verified',
              sourceThread='01a1b16b-8c6a-7ee3-92f2-d395f939e163',
              verifiedExistingCommandOutputs=True, deviceCommandsRunHere=False,
              deviceWrites=False, mountedApkSha256=actual,
              baselineVersionAsMappedByMainline='V2.0.15',
              baselineVersionMappingIndependentlyRepeated=False,
              observedAtUtc=records['commands'][1]['endUtc'],
              observedAtLocal='2026-11-10 20:27:43 Asia/Shanghai',
              interpretation='车1仍V215，未运行V217跟随修复；不能称V217/V218现场回归，也不能由版本核对推导V215根因。',
              screenshotFailureCauseEstablished=False)
for name, value in [('MEDIA-BASELINE-RECEPTION.json', result),
                    ('MEDIA-BASELINE-SOURCE-BINDINGS.json', dict(sources=bindings))]:
    with (HERE / name).open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
print(json.dumps(result, ensure_ascii=False))
