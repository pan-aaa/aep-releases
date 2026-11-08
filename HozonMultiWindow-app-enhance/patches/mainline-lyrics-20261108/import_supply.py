"""Import the fixed historical source candidate into previously absent production classes."""
from pathlib import Path
import json, sys
HERE=Path(__file__).resolve().parent
PROJECT=HERE.parents[1]
sys.path.insert(0,str(PROJECT/'scripts'))
from release_contract import require,sha
SOURCE=PROJECT.parent/'specs/enhancement-roadmap/parallel-20261107/lyrics-incident-20261108/historical-owner/supply-candidate-20261108'
manifest=SOURCE/'CANDIDATE-MANIFEST.json'
data=json.loads(manifest.read_text(encoding='utf-8'))
compile_path=SOURCE/'COMPILE-ABI-CHECK.json'
compiled=json.loads(compile_path.read_text(encoding='utf-8'))
require(all(item['exitCode']==0 for item in compiled['commands']) and len(compiled['commands'])==5,'Supply compile not complete')
items=[]
for item in data['files']:
    candidate=Path(item['candidate'])
    require(sha(candidate)==item['sha256'],'Supply candidate changed')
    if item['base']:
        require(sha(Path(item['base']))==item['baseSha256'],'Supply base changed')
    dest=PROJECT/'target/java'/candidate.relative_to(SOURCE/'candidate/java')
    require(not dest.exists(),'Do not overwrite a production Java class')
    items.append((candidate,dest,item['sha256']))
require(len(items)==8,'Expected eight historical source files')
for candidate,dest,_ in items:
    dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(candidate.read_bytes())
receipt={'profile':'historical','strictProfileRegistered':False,'manifest':str(manifest),'manifestSha256':sha(manifest),
         'compile':str(compile_path),'compileSha256':sha(compile_path),
         'files':[{'source':str(source),'destination':dest.relative_to(PROJECT).as_posix(),'importSha256':digest} for source,dest,digest in items],
         'boundary':'Original metadata-search behavior; anonymous native events remain unable to prove source identity. Runtime unverified.'}
(HERE/'supply-import.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'sources':len(items),'profile':'historical'}))
