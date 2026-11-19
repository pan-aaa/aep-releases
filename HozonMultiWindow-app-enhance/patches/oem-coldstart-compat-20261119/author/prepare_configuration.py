from pathlib import Path
import difflib,hashlib,json
P=Path(__file__).resolve().parent;R=P.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
cfg=R/'metadata/feature-generation.json'
seal=json.loads((P/'SOURCE-SEAL.json').read_bytes())
inputs=json.loads((P/'INPUTS.json').read_bytes())
fixed=next(x for x in inputs['watchedFiles'] if x['path']=='metadata/feature-generation.json')
assert sha(cfg)==fixed['sha256']
before=cfg.read_text(encoding='utf-8');parsed=json.loads(before)
rows={x['productionPath']:x for x in seal['changedFiles'] if x['productionPath'].endswith('.smali')}
assert len(rows)==3
changes=[]
for index,item in enumerate(parsed['preservedHostClasses']):
 if item['path'] not in rows:continue
 row=rows[item['path']];assert item['sha256']==row['baselineSha256']
 changes.append(dict(jsonPath=f'preservedHostClasses[{index}].sha256',path=item['path'],before=item['sha256'],after=row['candidateSha256']))
 item['sha256']=row['candidateSha256']
for index,item in enumerate(parsed['compileOnlyStubs']):
 if item['hostPath'] not in rows:continue
 row=rows[item['hostPath']];assert item['hostSha256']==row['baselineSha256']
 changes.append(dict(jsonPath=f'compileOnlyStubs[{index}].hostSha256',path=item['hostPath'],before=item['hostSha256'],after=row['candidateSha256']))
 item['hostSha256']=row['candidateSha256']
assert len(changes)==4 and sum(x['jsonPath'].startswith('preservedHostClasses') for x in changes)==3
# Replace only quoted hash bytes; retain every unrelated byte and the existing JSON formatting.
after=before
for old in {x['before'] for x in changes}:
 subset=[x for x in changes if x['before']==old];assert len({x['after'] for x in subset})==1
 assert after.count('"'+old+'"')==len(subset)
 after=after.replace('"'+old+'"','"'+subset[0]['after']+'"')
assert json.loads(after)==parsed
dest=P/'candidate/metadata/feature-generation.json';assert not dest.exists();dest.parent.mkdir(parents=True,exist_ok=True)
dest.write_text(after,encoding='utf-8',newline='\n')
diff=''.join(difflib.unified_diff(before.splitlines(True),after.splitlines(True),fromfile='metadata/feature-generation.json',tofile=dest.relative_to(R).as_posix()))
(P/'CONFIGURATION.diff').write_text(diff,encoding='utf-8',newline='\n')
out=dict(productionConfiguration=dict(path='metadata/feature-generation.json',sha256=sha(cfg)),
 candidateConfiguration=dict(path=dest.relative_to(R).as_posix(),sha256=sha(dest)),changes=changes,changedValues=4,
 allOtherBytesRetained=True,compileOnlyStubBytesChanged=False,methodOrFieldListsChanged=False,generatorGuardsChanged=False,
 isolatedGeneration='Uses the unchanged production configuration and actual old host stub/preserved contracts. Candidate host classes are separately selected in the actual SDK/host ABI union and strict API28 locals readback. Root must apply these exact four hash bindings with the three host files before formal generation.',
 sourceSealSha256=sha(P/'SOURCE-SEAL.json'),diffSha256=sha(P/'CONFIGURATION.diff'),productionWrites=False)
(P/'CONFIGURATION-BINDING.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(changedValues=4,configurationSha256=sha(dest),bindingSha256=sha(P/'CONFIGURATION-BINDING.json'))))
