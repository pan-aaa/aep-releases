"""Independent, read-only review of exact prepared source/method/closure composition.

Only evidence snapshots and derived metadata are written beside this script.
No preparation rerun, imports of candidate code, generation or target execution.
"""
from pathlib import Path
import collections
import datetime
import difflib
import hashlib
import json
import re

HERE=Path(__file__).resolve().parent
APP=HERE.parents[1]
PREP=APP/'patches/sr-routing-mainline-preparation-20261110'
INTEGRATION=APP/'patches/sr-routing-observation-integration-manifest-20261110'
R2=APP/'patches/sr-routing-observation-r2-20261110'
R2_REVIEW=APP/'patches/sr-routing-observation-r2-independent-review-20261110'
MANIFEST_PIN='ae97740b59b35bc919097eceeeee7b608cdc0d6ec468df09d24abdd8cbd94736'
R2_PIN='63494254ffb12777a982db7b836a55308f7c53d47e50263c784e97aecf3b33f9'
REVIEW_PIN='6ddc8fdb952a82ac8c5fddea5e68c33782196698b189f1a0d9332a080fee8296'
BASE_PIN='3fa96c5be0fa45423bdff7493536f9fd97003a9f173e25cad676eeaed5730849'
def sha(raw):return hashlib.sha256(raw).hexdigest()
def meta(raw):return dict(bytes=len(raw),sha256=sha(raw))
def load(p):return json.loads(p.read_text('utf-8'))
def dump(name,v):(HERE/name).write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
pins={}
def snapshot(src,rel):
    src=Path(src);raw=src.read_bytes();dst=HERE/'inputs'/rel
    dst.parent.mkdir(parents=True,exist_ok=True)
    if dst.exists():assert dst.read_bytes()==raw,rel
    else:dst.write_bytes(raw)
    row=dict(source=str(src),snapshot=dst.relative_to(HERE).as_posix(),**meta(raw))
    if str(src) in pins:assert pins[str(src)]['sha256']==row['sha256'],str(src)
    else:pins[str(src)]=row
    return raw
def verify_fixed(root,fixed):
    raw=(root/'SHA256.json').read_bytes();assert sha(raw)==fixed,str(root)
    rows=json.loads(raw)['files']
    actual={p.relative_to(root).as_posix():p for p in root.rglob('*') if p.is_file() and p.relative_to(root).as_posix() not in {'SHA256.json','SEAL.json'}}
    assert set(actual)==set(rows),str(root)
    for rel,p in actual.items():assert meta(p.read_bytes())==rows[rel],str(p)
    if (root/'SEAL.json').is_file():assert load(root/'SEAL.json')['manifestSha256']==fixed
    return rows
def parse(raw):
    text=raw.decode('utf-8')
    owners=re.findall(r'^\ufeff?\.class\s+[^\r\n]*?(L[^\s;]+;)\s*$',text,re.M)
    assert len(owners)==1
    matches=list(re.finditer(r'^\.method [^\r\n]+\r?\n.*?^\.end method(?:\r?\n|$)',text,re.M|re.S))
    methods={}
    for m in matches:
        signature=m[0].splitlines()[0].split()[-1];assert signature not in methods
        methods[signature]=dict(text=m[0],start=m.start(),end=m.end(),sha256=sha(m[0].encode('utf-8')))
    return owners[0],text,methods
def declarations(text,methods):
    for m in sorted(methods.values(),key=lambda x:x['start'],reverse=True):text=text[:m['start']]+text[m['end']:]
    return text

integration_rows=verify_fixed(INTEGRATION,MANIFEST_PIN)
r2_rows=verify_fixed(R2,R2_PIN)
review_rows=verify_fixed(R2_REVIEW,REVIEW_PIN)
for rel in [*integration_rows,'SHA256.json']:
    snapshot(INTEGRATION/rel,'integration/'+rel)
spec=load(INTEGRATION/'INTEGRATION.json')
assert spec['status']=='manifest-ready-await-mainline-integration'
assert spec['independentAcceptance']['status']=='pass_static_revision'
assert spec['independentAcceptance']['sha256']=='4912d1bba47b02ae123d8856e42b9c2702140099746a6d290cb47502401d6bf8'
for row in load(INTEGRATION/'SOURCE-PINS.json')['files']:
    raw=Path(row['path']).read_bytes();assert meta(raw)=={k:row[k] for k in ['bytes','sha256']},row['path']
for root,label in [(R2,'r2'),(R2_REVIEW,'r2-review')]:
    for name in ['SHA256.json','SEAL.json','REVIEW.json','REVISION.json','CONTRACT-r2.json','INDEPENDENT-RESULT.json','REPORT.md']:
        if (root/name).is_file():snapshot(root/name,label+'/'+name)
assert load(R2_REVIEW/'REVIEW.json')['status']=='pass_static_revision'
assert sha((R2/'inputs/base/SHA256.json').read_bytes())==BASE_PIN
for row in spec['anchors']:
    assert meta(Path(row['path']).read_bytes())=={k:row[k] for k in ['bytes','sha256']}
prep_set={p.relative_to(PREP).as_posix():meta(p.read_bytes()) for p in PREP.rglob('*') if p.is_file()}
for name,row in prep_set.items():assert meta(snapshot(PREP/name,'preparation/'+name))==row
dump('PREPARATION-PINS.json',dict(source=str(PREP),files=prep_set))
prep=load(PREP/'PREPARATION.json')
assert prep['status']=='prepared-not-applied' and prep['sourceManifestSha256']==MANIFEST_PIN
assert (prep['directTargets'],prep['hostFiles'],prep['hostMethods'],prep['generatedClosureCount'])==(8,4,21,21)
assert not prep['productionChanged'] and prep['generatedClassesMustBeRegenerated']
assert not prep['runtimeVerified'] and not prep['srRecoveryProven']
scope=spec['hostScope'];selected=scope['selectedMethods'];added=scope['addedHelpers']
assert len(selected)==9 and len(added)==12
assert {r['target'] for r in prep['rows']}=={r['productionPath'] for r in spec['productionFiles']}
rows={r['target']:r for r in prep['rows']}
expected_prep_files={'prepare_application.py','PREPARATION.json'}
host_evidence=[];absences=[];live_pins={};direct_targets=[]
for row in spec['productionFiles']:
    rel=row['productionPath'];pr=rows[rel];target=APP/rel
    assert str(target.resolve())==str(Path(row['absoluteProductionPath']).resolve())
    candidate=Path(row['candidateArtifact']);raw=snapshot(candidate,'candidate/'+rel)
    assert meta(raw)==dict(bytes=row['candidateBytes'],sha256=row['candidateSha256'])
    before=target.read_bytes() if target.exists() else None
    assert (None if before is None else sha(before))==row['beforeSha256']==pr['beforeSha256'],rel
    if before is None:
        assert row['newPathRequiresAbsent'] and not (PREP/'before'/rel).exists()
        absences.append(rel)
    else:
        assert not row['newPathRequiresAbsent']
        assert before==snapshot(PREP/'before'/rel,'before/'+rel)
        snapshot(target,'production-before/'+rel)
        live_pins[rel]=meta(before)
        expected_prep_files.add('before/'+rel)
    proposed=snapshot(PREP/'proposed'/rel,'proposed/'+rel)
    assert sha(proposed)==pr['afterSha256']
    if row['role']=='host-smali':
        old_owner,old_text,old_methods=parse(before)
        owner,prop_text,prop_methods=parse(proposed)
        candidate_owner,candidate_text,candidate_methods=parse(raw)
        assert old_owner==owner==candidate_owner
        file_selected=[r for r in selected if r['productionPath']==rel]
        file_added=[r for r in added if r['productionPath']==rel]
        wanted={r['method'] for r in file_selected+file_added}
        actual={sig for sig in set(old_methods)|set(prop_methods) if old_methods.get(sig,{}).get('sha256')!=prop_methods.get(sig,{}).get('sha256')}
        assert actual==wanted=={r['signature'] for r in pr['methods']}
        assert not (set(old_methods)-set(prop_methods))
        assert set(prop_methods)-set(old_methods)=={r['method'] for r in file_added}
        for sig,body in old_methods.items():
            if sig not in wanted:assert prop_methods[sig]['text']==body['text'],(rel,sig)
        for r in file_selected:
            sig=r['method'];body=prop_methods[sig]['text'];original=old_methods[sig]['text']
            assert sha(original.encode())==r['beforeSha256'] and sha(body.encode())==r['afterSha256']
            assert body==candidate_methods[sig]['text']
            erased=re.sub(r'    # sr_route_candidate_begin\r?\n.*?    # sr_route_candidate_end\r?\n','',body,flags=re.S)
            original_locals=re.search(r'^    \.locals \d+',original,re.M)[0]
            erased=re.sub(r'^    \.locals \d+',original_locals,erased,count=1,flags=re.M)
            assert erased==original,(rel,sig,'original instruction/metadata change')
        for r in file_added:
            sig=r['method'];assert prop_methods[sig]['text']==candidate_methods[sig]['text']
            assert prop_methods[sig]['sha256']==r['candidateSha256']
        # Reconstruct via original byte spans rather than importing the preparer's parser.
        rebuilt=old_text
        for sig in sorted((r['method'] for r in file_selected),key=lambda s:old_methods[s]['start'],reverse=True):
            m=old_methods[sig];rebuilt=rebuilt[:m['start']]+candidate_methods[sig]['text']+rebuilt[m['end']:]
        for sig in sorted(r['method'] for r in file_added):rebuilt+='\n'+candidate_methods[sig]['text']
        assert rebuilt.encode('utf-8')==proposed,(rel,'reconstruction')
        outside_old=declarations(old_text,old_methods)
        outside_new=declarations(prop_text,prop_methods)
        assert outside_new==outside_old+'\n'*len(file_added),(rel,'outside-method bytes beyond helper separators')
        # Candidate and prepared method sets/text are identical; only helper ordering/separators differ.
        assert set(candidate_methods)==set(prop_methods)
        assert all(candidate_methods[s]['text']==prop_methods[s]['text'] for s in prop_methods)
        host_evidence.append(dict(path=rel,owner=owner,selectedMethods=[r['method'] for r in file_selected],addedHelpers=[r['method'] for r in file_added],
            untouchedMethods=len(old_methods)-len(file_selected),originalErasedBytesEqual=True,allCandidateMethodBytesEqual=True,
            outsideOriginalBytesPreserved=True,addedHelperSeparatingLF=len(file_added),preparedWholeFileDiffersFromCandidate=proposed!=raw,
            beforeSha256=sha(before),proposedSha256=sha(proposed),candidateSha256=sha(raw)))
    else:
        assert proposed==raw,rel
        assert pr['methods'] is None
    expected_diff=''.join(difflib.unified_diff([] if before is None else before.decode('utf-8').splitlines(True),proposed.decode('utf-8').splitlines(True),fromfile='current/'+rel,tofile='proposed/'+rel))
    actual_diff=snapshot(PREP/'diffs'/(rel+'.diff'),'diffs/'+rel+'.diff')
    assert actual_diff==expected_diff.encode('utf-8'),rel
    expected_prep_files.update({'proposed/'+rel,'diffs/'+rel+'.diff'})
    direct_targets.append(dict(path=rel,beforeSha256=None if before is None else sha(before),proposedSha256=sha(proposed),candidateSha256=sha(raw)))
assert set(prep_set)==expected_prep_files
assert sum(r['untouchedMethods'] for r in host_evidence)==114
dump('HOST-MERGE-REVIEW.json',dict(status='PASS-static-method-bytes',hosts=host_evidence,selectedMethods=9,addedHelpers=12,untouchedMethods=114,controlFlowAndExceptionsIdenticalToAcceptedMethods=True))

# Match the selected production consumer with reviewed r2; schema stays evidence only.
revision=load(R2/'REVISION.json')
for row in spec['overlays']:
    r=next(x for x in revision['overlayFiles'] if x['path']==row['logicalCandidatePath'])
    assert row['afterSha256']==r['afterSha256'] and row['beforeSha256']==r['beforeSha256']
    snapshot(Path(row['replacementArtifact']),'contract/'+row['logicalCandidatePath'])
assert not spec['overlays'][1]['productionTarget'] and not spec['overlays'][2]['productionTarget']
assert (PREP/'proposed/scripts/offline_sr_observation_export.py').read_bytes()==(R2/'delta/candidate/scripts/offline_sr_observation_export.py').read_bytes()
assert (PREP/'proposed/target/java/com/hozonauto/sr/util/SrRoutingDiagnostics.java').read_bytes()==(R2/'inputs/base/candidate/target/java/com/hozonauto/sr/util/SrRoutingDiagnostics.java').read_bytes()
for row in spec['unchangedDependencies']:
    p=APP/row['productionPath'];raw=snapshot(p,'dependencies/'+row['productionPath'])
    assert sha(raw)==row['sha256'],row['productionPath']
    assert raw==Path(row['snapshot']).read_bytes()
    live_pins[row['productionPath']]=meta(raw)

closure=spec['generatedJavaClosure'];entries=closure['entries']
assert (closure['count'],closure['recordedBeforeImages'],closure['changedExisting'],closure['byteIdenticalExisting'],closure['newClasses'])==(21,13,4,9,8)
assert closure['completeFamilyRequired'] and not closure['completeDexReplacementAllowed']
assert len(entries)==21 and len({r['descriptor'] for r in entries})==21
assert {r['path'] for r in prep['closure']}=={r['productionPath'] for r in entries}
closure_rows={r['path']:r for r in prep['closure']}
expected_descriptors={r['descriptor'] for r in entries}
old_count=new_count=equal_count=changed_count=0
for row in entries:
    rel=row['productionPath'];cr=closure_rows[rel]
    raw=snapshot(Path(row['candidateArtifact']),'generated-candidate/'+rel)
    assert meta(raw)==dict(bytes=row['candidateBytes'],sha256=row['candidateSha256'])
    owner,_,_=parse(raw);assert owner==row['descriptor']
    before=(APP/rel).read_bytes() if (APP/rel).exists() else None
    assert (None if before is None else sha(before))==row['beforeSha256']==cr['beforeSha256']
    assert cr['candidateSha256']==sha(raw) and cr['descriptorPathUnique'] is True
    assert not (PREP/'proposed'/rel).exists(),rel
    if before is None:
        assert row['newPathRequiresAbsent'];new_count+=1;absences.append(rel)
    else:
        assert not row['newPathRequiresAbsent'];old_count+=1
        snapshot(APP/rel,'generated-before/'+rel);live_pins[rel]=meta(before)
        if before==raw:equal_count+=1
        else:changed_count+=1
assert (old_count,new_count,equal_count,changed_count)==(13,8,9,4)

# Scan actual current smali .class directives, not filenames; pin every scanned source.
scan_started=datetime.datetime.now(datetime.timezone.utc).isoformat()
scan=[];descriptors=collections.defaultdict(list);declaration_errors=[]
roots=sorted(p for p in (APP/'target/decoded').glob('smali*') if p.is_dir())
for root in roots:
    for p in sorted(root.rglob('*.smali')):
        raw=p.read_bytes();decls=re.findall(rb'^\xef\xbb\xbf?\.class[^\r\n]*',raw,re.M) if raw.startswith(b'\xef\xbb\xbf') else re.findall(rb'^\.class[^\r\n]*',raw,re.M)
        # Decode each complete declaration only; identifiers are UTF-8 in smali.
        ds=[]
        for line in decls:
            found=re.findall(rb'(L[^\s;]+;)\s*$',line)
            if len(found)==1:ds.append(found[0].decode('utf-8'))
        rel=p.relative_to(APP).as_posix()
        scan.append(dict(path=rel,**meta(raw),descriptors=ds,classDeclarations=len(decls)))
        if len(ds)!=1 or len(decls)!=1:declaration_errors.append(dict(path=rel,classDeclarations=len(decls),descriptors=ds))
        for d in ds:descriptors[d].append(rel)
family=lambda d:any(d==prefix+';' or d.startswith(prefix+'$') for prefix in ['Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics','Lcom/hozonauto/sr/util/SrRoutingDiagnostics','Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics'])
actual_family={d for d in descriptors if family(d)}
assert not actual_family-expected_descriptors,sorted(actual_family-expected_descriptors)
relevant=[]
for row in entries:
    hits=descriptors.get(row['descriptor'],[])
    assert hits==([] if row['newPathRequiresAbsent'] else [row['productionPath']]),(row['descriptor'],hits)
    relevant.append(dict(descriptor=row['descriptor'],expectedProductionPath=row['productionPath'],observedPaths=hits,newPathAbsent=row['newPathRequiresAbsent']))
# Host .class declarations also occur exactly once at their intended paths.
for row in host_evidence:assert descriptors[row['owner']]==[row['path']]
assert not declaration_errors,declaration_errors[:5]
scan_ended=datetime.datetime.now(datetime.timezone.utc).isoformat()
dump('SCANNED-SMALI-PINS.json',dict(startedAt=scan_started,endedAt=scan_ended,roots=[str(p) for p in roots],files=scan))
dump('DESCRIPTOR-CLOSURE-REVIEW.json',dict(status='PASS-current-source-descriptors',scanFiles=len(scan),scanRoots=len(roots),declarationErrors=declaration_errors,
    closureEntries=relevant,existingClassCount=13,newClassCount=8,byteIdenticalExisting=9,changedExisting=4,
    extraFamilyDescriptors=[],allRelevantDescriptorsUniqueOrAbsent=True,hostDescriptorsUnique=True,
    preparationClaimIsPathOnly=True,newEvidenceIsSmaliSourceClassOnly=True,binaryDEXDescriptorUniquenessVerified=False,
    generatedClassesNotCopiedOrRegenerated=True,finalGenerationAndReleasePending=True))

# Recheck exact live input hashes/absence and preparation set to detect drift during review.
for rel,row in live_pins.items():assert meta((APP/rel).read_bytes())==row,rel
for rel in absences:assert not (APP/rel).exists(),rel
after_set={p.relative_to(PREP).as_posix():meta(p.read_bytes()) for p in PREP.rglob('*') if p.is_file()}
assert after_set==prep_set,'preparation changed during review'
for source,row in pins.items():assert meta(Path(source).read_bytes())=={k:row[k] for k in ['bytes','sha256']},source
dump('LIVE-PREIMAGES.json',dict(files=live_pins,absentPaths=absences,recheckedAfterReview=True))
dump('SOURCE-PINS.json',list(pins.values()))
dump('INDEPENDENT-RESULT.json',dict(status='PASS-preparation-only',sourceManifestSha256=MANIFEST_PIN,r2ManifestSha256=R2_PIN,r2ReviewManifestSha256=REVIEW_PIN,
    preparationReceiptSha256=sha((PREP/'PREPARATION.json').read_bytes()),preparationPayloadFiles=len(prep_set),directTargets=8,hostFiles=4,hostMethods=21,selectedMethods=9,addedHelpers=12,untouchedMethods=114,
    generatedClosure=21,existingGenerated=13,newGenerated=8,changedExistingGenerated=4,identicalGenerated=9,
    smaliFilesScanned=len(scan),sourceClassDescriptorChecks=True,binaryDEXDescriptorChecks=False,
    sourceSnapshotCount=len(pins),schemaAndGeneratorRemainEvidenceOnly=True,productionApplied=False,generationPerformed=False,
    consumerExecuted=False,newCompilation=False,unitTests=0,deviceRuns=0,gitWrites=0,
    newFindings=0,finalAPKAccepted=False,runtimeVerified=False,srRootCauseProven=False,srRecoveryProven=False,realPositiveSamples=0))
print(json.dumps(load(HERE/'INDEPENDENT-RESULT.json')))
