"""Re-run the cumulative checker while retaining the sealed lifecycle host selection."""
from pathlib import Path
import hashlib

HERE = Path(__file__).resolve().parent
source = HERE.parent/'lifecycle-next-20261109/verify_combined.py'
data = source.read_bytes()
expected = '34c39acfbed19ecf0f23dd98e7feb6fc2ca70b28c55cb52091fc18271a2eef98'
if hashlib.sha256(data).hexdigest() != expected:
    raise ValueError('Lifecycle checker changed')
code = data.decode('utf-8')
anchor = "read_json(HERE/'RECEPTION.json')"
if code.count(anchor) != 1:
    raise ValueError('Unexpected lifecycle receipt anchor')
code = code.replace(anchor, "read_json(HERE.parent/'lifecycle-next-20261109/RECEPTION.json')")
anchor = "for host in read_json(candidate/'CHECK.json')['hosts']:"
if code.count(anchor) != 1:
    raise ValueError('Unexpected candidate selection anchor')
code = code.replace(anchor, """for relative, expected in read_json(candidate/'SHA256.json').items():
    require(sha(candidate/relative) == expected, 'Lifecycle sealed evidence changed: ' + relative)
for host in read_json(candidate/'CHECK.json')['hosts']:""")
anchor = "    paths.add(relative)\n'''"
if code.count(anchor) != 1:
    raise ValueError('Unexpected lifecycle selection end')
methods = """
relative='target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper.smali'
path=ROOT/relative
owner=definition(path.read_bytes())['owner']
selected.setdefault(owner,set()).update({'showIconView(ZZZ)V','showCurIcon(I)V','getNextSourceName(I)Ljava/lang/String;','setHasNetEaseSource(Z)V','initSoundIconView()V','initSoundIconPics()V','soundItemSelect(I)V'})
paths.add(relative)
"""
code=code.replace(anchor, "    paths.add(relative)\n" + methods + "'''")
exec(compile(code, str(__file__), 'exec'))
