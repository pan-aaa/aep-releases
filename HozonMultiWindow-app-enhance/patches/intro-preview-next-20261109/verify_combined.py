from pathlib import Path
import hashlib,ast
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
source=ROOT/'patches/media-next-20261108/verify_combined.py'
data=source.read_bytes()
if hashlib.sha256(data).hexdigest()!='31cf21bf29e708bab9207813a77570ccabe6b8b53a32e406ddb15d6b41ee65aa':raise ValueError('Original checker drift')
code=data.decode('utf-8')
anchor="read_json(HERE/'NETEASE-INTEGRATION.json')"
assert code.count(anchor)==1
code=code.replace(anchor,"read_json(ROOT/'patches/media-next-20261108/NETEASE-INTEGRATION.json')")
lifecycle=ROOT/'patches/lifecycle-next-20261109/verify_combined.py'
raw=lifecycle.read_bytes()
assert hashlib.sha256(raw).hexdigest()=='34c39acfbed19ecf0f23dd98e7feb6fc2ca70b28c55cb52091fc18271a2eef98'
node=next(n for n in ast.parse(raw).body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='extra' for t in n.targets))
extra=ast.literal_eval(node.value).replace("read_json(HERE/'RECEPTION.json')","read_json(ROOT/'patches/lifecycle-next-20261109/RECEPTION.json')")
extra=extra.replace("for host in read_json(candidate/'CHECK.json')['hosts']:","for relative, expected in read_json(candidate/'SHA256.json').items():\n    require(sha(candidate/relative)==expected, 'Lifecycle evidence changed')\nfor host in read_json(candidate/'CHECK.json')['hosts']:")
extra+="""
relative='target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper.smali'
path=ROOT/relative
owner=definition(path.read_bytes())['owner']
selected.setdefault(owner,set()).update({'showIconView(ZZZ)V','showCurIcon(I)V','getNextSourceName(I)Ljava/lang/String;','setHasNetEaseSource(Z)V','initSoundIconView()V','initSoundIconPics()V','soundItemSelect(I)V'})
paths.add(relative)
"""
anchor='watched={p:sha(ROOT/p) for p in paths}'
assert code.count(anchor)==1
code=code.replace(anchor,extra+'\n'+anchor)
exec(compile(code,str(__file__),'exec'))
