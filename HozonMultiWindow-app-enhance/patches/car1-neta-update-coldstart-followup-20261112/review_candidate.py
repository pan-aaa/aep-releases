from pathlib import Path
import difflib, hashlib, json, re

OUT=Path(__file__).resolve().parent
PROJECT=OUT/'candidate/project'
BEFORE=OUT/'baseline/target/java'
AFTER=PROJECT/'target/java'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def write(name,data):
    p=OUT/name; p.parent.mkdir(parents=True,exist_ok=True)
    p.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n','utf-8')
def strict_calls(text): return re.findall(r'StrictAppSelectionOwner\.[A-Za-z]+\([^;]*;',text)
def method_units(text):
    # Source has no multiline strings/comments containing brace literals. Conservative lexical
    # scanner uses top-level class member depth and records declarations with their complete body.
    lines=text.splitlines(keepends=True)
    units=[]; start=0; depth=0; in_block=False
    for i,line in enumerate(lines):
        cleaned=re.sub(r'"(?:\\.|[^"\\])*"', '""', line)
        cleaned=re.sub(r'//.*','',cleaned)
        if in_block:
            end=cleaned.find('*/')
            if end<0: continue
            cleaned=cleaned[end+2:]; in_block=False
        while '/*' in cleaned:
            begin=cleaned.index('/*'); end=cleaned.find('*/',begin+2)
            if end<0: cleaned=cleaned[:begin]; in_block=True; break
            cleaned=cleaned[:begin]+cleaned[end+2:]
        prior=depth
        depth+=cleaned.count('{')-cleaned.count('}')
        if prior==1 and depth>1: start=i
        if prior>1 and depth==1:
            body=''.join(lines[start:i+1])
            head=body.split('{',1)[0].strip()
            units.append((head,body,start+1))
    return units
def main():
    changed=[]; patches=[]; methods=[]; strict=[]
    before_files={p.relative_to(BEFORE) for p in BEFORE.rglob('*.java')}
    after_files={p.relative_to(AFTER) for p in AFTER.rglob('*.java')}
    assert before_files==after_files
    for rel in sorted(before_files):
        b=BEFORE/rel; a=AFTER/rel
        bt=b.read_text('utf-8'); at=a.read_text('utf-8')
        if bt==at: continue
        path='target/java/'+rel.as_posix()
        changed.append({'path':path,'beforeSha256':sha(b),'afterSha256':sha(a)})
        patches.extend(difflib.unified_diff(bt.splitlines(True),at.splitlines(True),fromfile='a/'+path,tofile='b/'+path))
        bu=method_units(bt); au=method_units(at)
        # Head changes (constructors) are matched by ordinal member only when exact head not found.
        for index,(head,body,line) in enumerate(au):
            matched=next((x for x in bu if x[0]==head),None)
            if matched is not None and matched[1]==body: continue
            methods.append({'path':path,'declaration':head,'candidateLine':line,
                            'beforeBodySha256':hashlib.sha256(matched[1].encode()).hexdigest() if matched else None,
                            'afterBodySha256':hashlib.sha256(body.encode()).hexdigest()})
        old=strict_calls(bt); new=strict_calls(at)
        assert old==new, 'StrictApp calls changed: '+path
        strict.append({'path':path,'before':old,'after':new,'exactOrderedCallsPreserved':True})
    assert [Path(x['path']).name for x in changed]==sorted(['BrowserSession.java','FollowDiagnostics.java','PlaybackSourceFollower.java','SelectedObservationOwner.java','SourceRuntime.java'])
    (OUT/'CURRENT-TO-CANDIDATE.patch').write_text(''.join(patches),'utf-8')
    write('CHANGES.json',changed)
    write('validation/methods.json',methods)
    write('validation/strict-owner-preservation.json',strict)
    # Static invariants across the actual candidate and frozen current r3.
    src=AFTER/'com/hozonauto/netahome/dockcard/media/sources'
    owner=(src/'SelectedObservationOwner.java').read_text('utf-8')
    recheck=next(body for head,body,line in method_units(owner) if head=='private boolean recheckPackage()')
    assert 'anchor(' not in recheck and 'expectedUid=' not in recheck and 'expectedInstalled=' not in recheck
    assert recheck.index('invalidate(4,false)')<recheck.index('expectedUpdated=updated')
    assert owner.count('packageRecheck=true')==1
    assert 'packageRecheck=true' in next(body for head,body,line in method_units(owner) if head=='void packagesChanged(String pkg)')
    read=next(body for head,body,line in method_units(owner) if head=='private Scan read(boolean global, MediaSession.Token continuation)')
    assert 'recheckPackage' not in read and 'anchor(' not in read
    baseline_owner=(BEFORE/'com/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner.java').read_text('utf-8')
    baseline_read=next(body for head,body,line in method_units(baseline_owner) if head=='private Scan read(boolean global, MediaSession.Token continuation)')
    assert baseline_read==read, 'Global read/arbitration changed'
    assert sha(src/'StrictAppSelectionOwner.java')==sha(BEFORE/'com/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner.java')
    assert sha(AFTER/'com/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics.java')==sha(BEFORE/'com/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics.java')
    write('validation/static-invariants.json',{'packageChangeOnlyArming':True,'noAnchorInRecheck':True,
        'uidAndFirstInstallNeverRotatedByRecheck':True,'revokeBeforeUpdatedRotation':True,
        'pureReadBodyUnchanged':True,'strictOwnerSourceUnchanged':True,'offlineStagesUnchanged':True,
        'scope':'Static assertions against frozen source; not runtime acceptance.'})
    print(json.dumps({'changedJava':len(changed),'changedOrAddedMembers':len(methods),'strictCallsPreserved':True}))
if __name__=='__main__': main()
