"""Create r2 from sealed diagnostic candidate; isolate diagnostic class-load/report failures."""
from pathlib import Path
import hashlib
import json
import shutil

P=Path(__file__).resolve().parent
R=P.parent.parent
O=R/'patches/search-candidate-diagnostics-20261112'
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
assert sha(O/'MANIFEST.json')=='2e994a95f01bbeedfb3c59fa057945d652445fc0958e4b095b3ea90c127817a2'
assert sha(O/'SEAL.json')=='da46355afdbe65de6048a452a8ec2fb9c9c31b8968379c5732cdb122408d1c54'
manifest=json.loads((O/'MANIFEST.json').read_bytes())
assert all(sha(O/name)==digest for name,digest in manifest['files'].items())
inputs=json.loads((O/'INPUTS.json').read_bytes())
assert all(sha(R/name)==digest for name,digest in inputs['inputs'].items())
for directory in ['before','candidate']:
    shutil.copytree(O/directory,P/directory)
exporter=P/'candidate/scripts/offline_music_export.py'
source=exporter.read_text(encoding='utf-8')
old="      while line and (len(line)>65536 or not line.endswith('\\n')):line=stream.readline(65537)"
new="      while line and not line.endswith('\\n'):line=stream.readline(65537)"
assert source.count(old)==1
exporter.write_text(source.replace(old,new,1),encoding='utf-8',newline='\n')
base=P/'candidate/target/java/com/hozonauto/netahome/dockcard/media'
path=base/'HistoricalLyricsClient.java'
source=path.read_text(encoding='utf-8')
old='        } finally { SearchCandidateDiagnostics.record(trace, songs, track, observation[18]); }'
new='''        } finally {
            try { SearchCandidateDiagnostics.record(trace, songs, track, observation[18]); }
            catch (Throwable diagnosticUnavailable) { /* Preserve the original return or failure, including first class load. */ }
        }'''
assert source.count(old)==1
path.write_text(source.replace(old,new,1),encoding='utf-8',newline='\n')
path=base/'SearchCandidateDiagnostics.java'
source=path.read_text(encoding='utf-8')
old='        } catch(Throwable ignored) { LyricDiagnosticStore.captureFailure(); }'
new='''        } catch(Throwable ignored) {
            try { LyricDiagnosticStore.captureFailure(); }
            catch(Throwable diagnosticUnavailable) { /* Diagnostics must not escape to search. */ }
        }'''
assert source.count(old)==1
path.write_text(source.replace(old,new,1),encoding='utf-8',newline='\n')
compile_inputs={}
for path in sorted((R/'target/java').rglob('*.java')):
    rel=path.relative_to(R);dest=P/'compile-input'/rel
    dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(path,dest)
    compile_inputs[rel.as_posix()]=sha(path)
for path in (P/'candidate/target/java').rglob('*.java'):
    shutil.copyfile(path,P/'compile-input'/path.relative_to(P/'candidate'))
source=(R/'scripts/regenerate_features.py').read_text(encoding='utf-8')
old='src_root = ROOT / "target/java"'
assert source.count(old)==1
source=source.replace(old,'src_root = ROOT / "patches/search-candidate-diagnostics-r2-20261112/compile-input/target/java"',1)
old='    args = parser.parse_args()'
assert source.count(old)==1
source=source.replace(old,old+'\n    require(not args.install, "Isolated candidate cannot install")',1)
source='import sys\nfrom pathlib import Path\nsys.path.insert(0,str(Path(__file__).resolve().parents[2]/"scripts"))\n'+source
with (P/'generate_candidate.py').open('x',encoding='utf-8',newline='\n') as stream:stream.write(source)
shutil.copyfile(O/'validate_exports.py',P/'validate_exports.py')
with (P/'INPUTS.json').open('x',encoding='utf-8',newline='\n') as stream:
    json.dump(dict(inputs=inputs['inputs'],allJavaInputs=compile_inputs,
        previousSeal=sha(O/'SEAL.json'),productionWrites=False,
        changes=['Protect full diagnostic invocation including new-class initialization','Protect failure counter callback inside record']),stream,indent=2);stream.write('\n')
print('Prepared isolated r2; original sealed candidate and production unchanged.')
