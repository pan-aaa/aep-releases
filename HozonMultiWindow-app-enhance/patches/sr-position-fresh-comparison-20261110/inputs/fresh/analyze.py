"""Decode this fresh capture without changing or reusing historical output."""
from pathlib import Path
import hashlib
import importlib.util
import io
import json
import zipfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
source = ROOT / 'patches/sr-desktop-clip-analysis-20261110/decode_encodedviews.py'
spec = importlib.util.spec_from_file_location('existing_decoder', source)
decoder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(decoder)
commands = json.loads((HERE / 'COMMANDS.json').read_bytes())
assert all(row['exitCode'] == 0 for row in commands)
assert (HERE / 'pid-before.stdout.bin').read_bytes() == (HERE / 'pid-after.stdout.bin').read_bytes()
for row in commands:
    raw = (HERE / (row['name'] + '.stdout.bin')).read_bytes()
    assert len(raw) == row['bytes'] and hashlib.sha256(raw).hexdigest() == row['sha256']
with zipfile.ZipFile(io.BytesIO((HERE / 'encodedviews.stdout.bin').read_bytes())) as archive:
    assert archive.testzip() is None
    targets = [name for name in archive.namelist() if name.endswith('com.hozonauto.multiwindow/com.hozonauto.multiwindow.MainActivity')]
    assert len(targets) == 1, targets
    raw = archive.read(targets[0])
reader = decoder.DataReader(raw)
items = []
while reader.pos < len(raw):
    items.append(reader.value())
assert b''.join(decoder.original_bytes(item) for item in items) == raw
assert [row['type'] for row in items] == ['S', 'I', 'S', 'I', 'M', 'M']
names = {row['keyId']: row['data']['value'] for row in items[-1]['value'][1:]}
root = decoder.resolve_value(items[-2], names)
nodes = decoder.flatten_views(root)
byid = {row['identity']: row for row in nodes}
surface = [row for row in nodes if row['class'] == 'android.view.SurfaceView']
chains = []
for item in surface:
    chain = [item]
    while chain[-1]['parentIdentity'] is not None:
        chain.append(byid[chain[-1]['parentIdentity']])
    chains.append([{'class': row['class'], 'identity': row['identity'],
        'properties': {key: value['value'] for key, value in row['properties'].items()
            if key.startswith(('layout:', 'scrolling:', 'drawing:')) or key in ('id', 'misc:visibility')}}
        for row in reversed(chain)])
result = {'status': 'decoded-fresh-readonly-capture', 'commands': commands,
    'decoder': str(source), 'decoderSha256': hashlib.sha256(source.read_bytes()).hexdigest(),
    'targetMember': targets[0], 'exactOriginalByteReconstruction': True,
    'windowOrigin': {names[items[index]['value']]: items[index + 1]['value'] for index in (0, 2)},
    'viewCount': len(nodes), 'surfaceAncestorChains': chains,
    'sameAtomicInstant': False, 'triggerRootCauseProven': False, 'srRecoveryProven': False}
path = HERE / 'FRESH-DECODE.json'
assert not path.exists()
path.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': result['status'], 'views': len(nodes), 'windowOrigin': result['windowOrigin'],
    'chains': [[{'class': row['class'], 'identity': row['identity'],
       **{key: value for key, value in row['properties'].items() if key in
          ('layout:left', 'layout:top', 'layout:right', 'layout:bottom', 'scrolling:scrollX',
           'scrolling:scrollY', 'drawing:translationX', 'drawing:translationY', 'misc:visibility')}}
          for row in chain] for chain in chains]}))
