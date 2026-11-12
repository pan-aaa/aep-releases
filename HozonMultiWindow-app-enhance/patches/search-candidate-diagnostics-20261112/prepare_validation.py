"""Prepare full Java closure compilation in an isolated source tree, never install outputs."""
from pathlib import Path
import hashlib
import json
import shutil

P=Path(__file__).resolve().parent
R=P.parent.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
inputs={}
for path in sorted((R/'target/java').rglob('*.java')):
    rel=path.relative_to(R)
    dest=P/'compile-input'/rel
    dest.parent.mkdir(parents=True,exist_ok=True)
    assert not dest.exists()
    shutil.copyfile(path,dest)
    inputs[rel.as_posix()]=sha(path)
for path in (P/'candidate/target/java').rglob('*.java'):
    shutil.copyfile(path,P/'compile-input'/path.relative_to(P/'candidate'))
original=R/'scripts/regenerate_features.py'
source=original.read_text(encoding='utf-8')
old='src_root = ROOT / "target/java"'
assert source.count(old)==1
source=source.replace(old,'src_root = ROOT / "patches/search-candidate-diagnostics-20261112/compile-input/target/java"',1)
old='dir=ROOT / ".work"'
assert source.count(old)==1
source=source.replace(old,'dir=ROOT / "patches/search-candidate-diagnostics-20261112"',1)
assert source.count('    args = parser.parse_args()')==1
source=source.replace('    args = parser.parse_args()','    args = parser.parse_args()\n    require(not args.install, "Isolated candidate cannot install")',1)
source='import sys\nfrom pathlib import Path\nsys.path.insert(0,str(Path(__file__).resolve().parents[2]/"scripts"))\n'+source
compile(source,str(P/'generate_candidate.py'),'exec')
with (P/'generate_candidate.py').open('x',encoding='utf-8',newline='\n') as stream:stream.write(source)
with (P/'COMPILE-INPUTS.json').open('x',encoding='utf-8',newline='\n') as stream:
    json.dump(dict(inputs=inputs,generatorSha256=sha(original),generatorAdaptation='Isolated Java input and work directories only; install explicitly forbidden. All tool, stub, closure and smali checks retained.'),stream,indent=2);stream.write('\n')

source=(R/'scripts/offline_music_export.py').read_text(encoding='utf-8')
assert source.count('from neta_control_export import export as export_neta_control')==1
source=source.replace('from neta_control_export import export as export_neta_control',
    'from neta_control_export import export as export_neta_control\nfrom search_candidate_export import export as export_search_candidates, identifiable as candidate_identifiable',1)
anchor="     if observation_identifiable(line):\n"
assert source.count(anchor)==1
source=source.replace(anchor,"     if candidate_identifiable(line):continue\n"+anchor,1)
anchor=' export_neta_control(a.logs,a.out)'
assert source.count(anchor)==1
source=source.replace(anchor,anchor+'\n export_search_candidates(a.logs,a.out)',1)
dest=P/'candidate/scripts/offline_music_export.py'
with dest.open('x',encoding='utf-8',newline='\n') as stream:stream.write(source)
print(json.dumps({'sources':len(inputs),'isolatedGenerator':str(P/'generate_candidate.py')}))
