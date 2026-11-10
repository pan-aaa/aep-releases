"""Deterministic guarded, precise host edits. Does not touch production inputs."""
from pathlib import Path
import re,sys,json,hashlib,shutil
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent
sys.path.insert(0,str(B/'inputs/scripts'))
from smali_static_checks import definition
D='Lcom/hozonauto/sr/util/SrRoutingDiagnostics;'
def sha(data):return hashlib.sha256(data).hexdigest()
def dump(p,v):p.write_text(json.dumps(v,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def helper(name,args,result,method):
    n=len(re.findall(r'(?:\[*L[^;]+;|\[*[ZBSCIFJD])',args))
    regs=', '.join('p'+str(i) for i in range(n))
    invoke=f'    invoke-static {{{regs}}}, {D}->{method}({args}){result}\n'
    success='    return-void\n' if result=='V' else '    move-result-object v0\n    return-object v0\n'
    fail='    return-void\n' if result=='V' else ('    return-object p0\n' if result=='Ljava/lang/Runnable;' else '    const/4 v0, 0x0\n    return-object v0\n')
    return f'\n.method private static {name}({args}){result}\n    .locals 1\n    :sr_try\n'+invoke+success+'    :sr_end\n    .catch Ljava/lang/Throwable; {:sr_try .. :sr_end} :sr_catch\n    :sr_catch\n    move-exception v0\n'+fail+'.end method\n'
H={
 'wrap':helper('sRouteWrap','Ljava/lang/Runnable;Ljava/lang/Object;III','Ljava/lang/Runnable;','wrap'),
 'dispatch':helper('sRouteDispatched','Ljava/lang/Runnable;I','V','dispatched'),
 'enter':helper('sRouteEnter','Ljava/lang/Object;III','Ljava/lang/Object;','enter'),
 'exit':helper('sRouteExit','Ljava/lang/Object;I','V','exit'),
 'point':helper('sRoutePoint','II','V','point'),
 'page':helper('sRoutePage','Ljava/lang/Object;II','V','page')}

def main():
    candidates=B/'candidate/target'
    copied='java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java'
    dst=candidates/copied;dst.parent.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(B/'inputs/target'/copied,dst)
    turn='java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java'
    raw=(B/'inputs/target'/turn).read_bytes().decode('utf-8');nl='\r\n' if '\r\n' in raw else '\n'
    writer=(B/'observation-writer.java.txt').read_text('utf-8').replace('\n',nl)
    anchor='        int positionOperations; // sr_position field'+nl+'        int ownerSequence;'
    assert raw.count(anchor)==1
    changed=raw.replace(anchor,'        int observationAttempts, observationOutstanding; // sr_observation candidate'+nl+anchor)
    pos=changed.rfind('}');changed=changed[:pos]+writer+nl+changed[pos:]
    path=candidates/turn;path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(changed.encode('utf-8'))
    assert changed.replace('        int observationAttempts, observationOutstanding; // sr_observation candidate'+nl,'',1).replace(writer+nl,'',1)==raw
    names=['MainActivity','MainActivity$10','MainActivity$12','map/nav/view/CardScrollLayout']
    edits=[];exits=[]
    for name in names:
        rel='decoded/smali_classes2/com/hozonauto/multiwindow/'+name+'.smali'
        before=(B/'inputs/target'/rel).read_bytes(); text=before.decode('utf-8')
        owner,methods=definition(before)['owner'],definition(before)['methods']
        nl='\r\n' if '\r\n' in text else '\n'; changedMethods=[];needed=set()
        def block(code):return ('    # sr_route_candidate_begin\n'+code.rstrip('\n')+'\n    # sr_route_candidate_end\n').replace('\n',nl)
        def apply(sig,body):
            nonlocal text
            old=methods[sig]['text'];assert text.count(old)==1
            stripped=re.sub(r'    # sr_route_candidate_begin\r?\n.*?    # sr_route_candidate_end\r?\n','',body,flags=re.S)
            originalLocals=re.search(r'    \.locals \d+',old)[0]
            stripped=re.sub(r'    \.locals \d+',originalLocals,stripped,count=1)
            assert stripped==old,('original selected-method bytes changed',name,sig)
            text=text.replace(old,body,1);changedMethods.append(sig)
            edits.append(dict(file=rel,method=sig,beforeSha256=sha(old.encode()),afterSha256=sha(body.encode()),originalInstructionsAndMetadataPreserved=True))
        if name in ('MainActivity$10','MainActivity$12'):
            callbacks=[('onSrCardSwitch(Z)V',1,'v0','v1','v2','p1','v2')] if name.endswith('$10') else [
                ('showFaultCard(ZZ)V',2,'v1','v2','v2','p1','p2'),
                ('showSmallFaultCard(Z)V',3,'v1','v2','v2','p1','v3')]
            for sig,source,runnable,sourceReg,zero,a,b in callbacks:
                old=methods[sig]['text'];body=re.sub(r'    \.locals \d+','    .locals 4',old,count=1)
                dispatch=re.search(r'^    invoke-(?:static|virtual) \{[^\r\n]+(?:runOnMainThread|runOnUiThread)\(Ljava/lang/Runnable;\)V\r?\n',body,re.M)
                assert dispatch
                prep=f'    const/4 {sourceReg}, {source}\n'
                if b in ('v2','v3'): prep+=f'    const/4 {b}, -0x1\n'
                prep+=f'    invoke-static {{{runnable}, p0, {sourceReg}, {a}, {b}}}, {owner}->sRouteWrap(Ljava/lang/Runnable;Ljava/lang/Object;III)Ljava/lang/Runnable;\n    move-result-object {runnable}\n    :sr_dispatch_start\n'
                tail=f'''    :sr_dispatch_end
    .catchall {{:sr_dispatch_start .. :sr_dispatch_end}} :sr_dispatch_throw
    const/4 v2, 0x0
    invoke-static {{{runnable}, v2}}, {owner}->sRouteDispatched(Ljava/lang/Runnable;I)V
    goto :sr_dispatch_done
    :sr_dispatch_throw
    move-exception v3
    const/4 v2, 0x1
    invoke-static {{{runnable}, v2}}, {owner}->sRouteDispatched(Ljava/lang/Runnable;I)V
    throw v3
    :sr_dispatch_done
'''
                body=body[:dispatch.start()]+block(prep)+dispatch[0]+block(tail)+body[dispatch.end():]
                apply(sig,body);needed.update(['wrap','dispatch'])
            if name.endswith('$10'):
                sig='lambda$onSrCardSwitch$0$MainActivity$10(Z)V';body=methods[sig]['text']
                # Same original evaluated predicates as existing diagnostics; no reevaluation.
                matches=list(re.finditer(r'^    invoke-static \{(v5, v0|v0, p1)\}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card\(II\)V\r?\n',body,re.M))
                for m in reversed(matches):body=body[:m.end()]+block(f'    invoke-static {{{m[1]}}}, {owner}->sRoutePoint(II)V\n')+body[m.end():]
                returns=list(re.finditer(r'^    return-void\r?\n',body,re.M))
                for i,m in reversed(list(enumerate(returns,1))):
                    code=f'    const/16 v5, {100+i}\n    const/4 v0, -0x1\n    invoke-static {{v5, v0}}, {owner}->sRoutePoint(II)V\n'
                    body=body[:m.start()]+block(code)+body[m.start():]
                    exits.append(dict(file=rel,method=sig,exitSite=i,code=100+i,precedingOriginalText=methods[sig]['text'].split('    return-void')[i-1][-550:]))
                apply(sig,body);needed.add('point')
        if name in ('MainActivity','map/nav/view/CardScrollLayout'):
            scopes=[('updateFaultState(ZZ)V',4),('refreshAdapter(Lcom/hozonauto/commonbase/bean/RefrehAdapterBean;)V',6),('refreshCard40(Lcom/hozonauto/commonbase/bean/CardSizeChange40Bean;)V',7)] if name=='MainActivity' else [('setOverridePage(IZ)V',5)]
            for sig,source in scopes:
                old=methods[sig]['text'];n=int(re.search(r'    \.locals (\d+)',old)[1]);token=f'v{n}';tmp=f'v{n+1}'
                assert n+2+(3 if source in (4,5) else 2)<=16
                body=old.replace(f'    .locals {n}',f'    .locals {n+2}',1)
                a,b=('p1','p2') if source in (4,5) else ('v0','v0')
                prep=f'    const/16 {tmp}, {source}\n'
                if source in (6,7):prep+='    const/4 v0, -0x1\n'
                prep+=f'    invoke-static {{p0, {tmp}, {a}, {b}}}, {owner}->sRouteEnter(Ljava/lang/Object;III)Ljava/lang/Object;\n    move-result-object {token}\n    :sr_business_start\n'
                # Method annotations precede executable instructions. Insert after them.
                at=body.index('    .line ')
                if source==5:at=body.index('    # sr_display_037_begin')
                body=body[:at]+block(prep)+body[at:]
                if source==5:
                    for field,stage in [('iget-boolean p2, p0, '+owner+'->isMoveFromUser:Z',10),('iget p2, p0, '+owner+'->currentPage:I',11)]:
                        anchor=re.search(r'^    '+re.escape(field)+r'\r?\n',body,re.M)[0]
                        body=body.replace(anchor,anchor+block(f'    const/16 {tmp}, {stage}\n    invoke-static {{{token}, {tmp}, p2}}, {owner}->sRoutePage(Ljava/lang/Object;II)V\n'),1)
                    anchor=re.search(r'^    '+re.escape(f'iput p1, p0, {owner}->currentPage:I')+r'\r?\n',body,re.M)[0];assert body.count(anchor)==1
                    body=body.replace(anchor,anchor+block(f'    const/16 {tmp}, 12\n    invoke-static {{{token}, {tmp}, p1}}, {owner}->sRoutePage(Ljava/lang/Object;II)V\n    const/4 {tmp}, 0x1\n    invoke-direct {{p0, {token}, {tmp}}}, {owner}->sRouteCapture(Ljava/lang/Object;I)V\n'),1)
                    needed.add('page')
                returns=list(re.finditer(r'^    return-void\r?\n',body,re.M))
                for i,m in reversed(list(enumerate(returns,1))):
                    body=body[:m.start()]+block(f'    const/16 {tmp}, {i}\n    invoke-static {{{token}, {tmp}}}, {owner}->sRouteExit(Ljava/lang/Object;I)V\n')+body[m.start():]
                    exits.append(dict(file=rel,method=sig,exitSite=i,source=source,precedingOriginalText=old.split('    return-void')[i-1][-650:]))
                tail=f'''    :sr_business_end
    .catchall {{:sr_business_start .. :sr_business_end}} :sr_business_throw
    :sr_business_throw
    move-exception {tmp}
    const/4 v0, -0x1
    invoke-static {{{token}, v0}}, {owner}->sRouteExit(Ljava/lang/Object;I)V
    throw {tmp}
'''
                body=body.replace('.end method',block(tail)+'.end method',1)
                apply(sig,body);needed.update(['enter','exit'])
            if source==5:
                sig='onLayout(ZIIII)V';body=methods[sig]['text'];anchor=re.search(r'^    return-void\r?\n',body,re.M)[0]
                assert body.count(anchor)==1
                body=body.replace(anchor,block(f'    invoke-direct {{p0}}, {owner}->sRouteLayout()V\n')+anchor,1);apply(sig,body)
                custom=f'''
.method private sRouteCapture(Ljava/lang/Object;I)V
    .locals 1
    :sr_try
    iget-object v0, p0, {owner}->fl_unity_frame:Landroid/widget/FrameLayout;
    invoke-static {{p1, p0, v0, p2}}, {D}->capture(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;I)V
    :sr_end
    .catch Ljava/lang/Throwable; {{:sr_try .. :sr_end}} :sr_catch
    return-void
    :sr_catch
    move-exception v0
    return-void
.end method

.method private sRouteLayout()V
    .locals 2
    :sr_try
    const/4 v0, 0x0
    const/4 v1, 0x2
    invoke-direct {{p0, v0, v1}}, {owner}->sRouteCapture(Ljava/lang/Object;I)V
    :sr_end
    .catch Ljava/lang/Throwable; {{:sr_try .. :sr_end}} :sr_catch
    return-void
    :sr_catch
    move-exception v0
    return-void
.end method
'''
                text+=custom.replace('\n',nl)
        for key in sorted(needed):text+=H[key].replace('\n',nl)
        after=text.encode('utf-8');d=definition(after)
        for sig,m in methods.items():
            if sig not in changedMethods:assert d['methods'][sig]['text']==m['text'],('unselected method changed',name,sig)
        dst=candidates/rel;dst.parent.mkdir(parents=True,exist_ok=True);dst.write_bytes(after)
    dump(B/'EDITS.json',edits);dump(B/'EXIT-SITES.json',exits)
    print(json.dumps(dict(editedMethods=len(edits),exitSites=len(exits),hostClasses=4,originalSelectedBytesRecoverable=True)))
if __name__=='__main__':main()
