from pathlib import Path
import json,re,hashlib,difflib
B=Path(__file__).resolve().parent
I=B/'inputs/target/decoded'; O=B/'candidate/target/decoded'
C='Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;'
F=C[:-1]+'$FlingRunnable;'
T='Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;'
V='Lcom/hozonauto/sr/view/UnityViewHelper;'
D='Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;'
blocks=[];hosts=[]
assert not (B/'EDITS.json').exists()
def marked(code):
 name='sr_position_%03d'%(len(blocks)+1)
 blocks.append(dict(id=name,restore=''))
 return '    # '+name+'_begin\n'+code+'    # '+name+'_end\n'
def method(text,sig,fn):
 found=list(re.finditer(r'^\.method [^\n]*'+re.escape(sig)+r'\n.*?^\.end method\n',text,re.M|re.S));assert len(found)==1,sig
 m=found[0];return text[:m.start()]+fn(m[0])+text[m.end():]
def after(t,anchor,code):
 assert t.count(anchor)==1,anchor
 return t.replace(anchor,anchor+marked(code),1)
def returns(t,code):
 return re.sub(r'^    return-void\n',lambda m:marked(code)+m[0],t,flags=re.M)
def helper(sig,locals_,body,access='private'):
 return '\n.method '+access+' '+sig+'\n    .locals '+str(locals_)+'\n    :try_start_position\n'+body+'    :try_end_position\n    .catch Ljava/lang/Throwable; {:try_start_position .. :try_end_position} :catch_position\n    return-void\n    :catch_position\n    move-exception v0\n    return-void\n.end method\n'
def save(rel,t):
 old=(I/rel).read_text(encoding='utf-8');erased=t
 for b in blocks:
  a='    # '+b['id']+'_begin\n';z='    # '+b['id']+'_end\n'
  if a in erased:
   start=erased.index(a);end=erased.index(z,start)+len(z);erased=erased[:start]+erased[end:]
 assert erased==old,rel
 p=O/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_text(t,encoding='utf-8',newline='\n')
 d=B/'diffs'/Path(rel).name;d.parent.mkdir(exist_ok=True)
 d.write_text(''.join(difflib.unified_diff(old.splitlines(True),t.splitlines(True),fromfile='snapshot/'+rel,tofile='candidate/'+rel)),encoding='utf-8')
 # Every modified/new method is explicit; unaffected methods remain identical.
 def parsed(s):return {m[1]:m[0] for m in re.finditer(r'^\.method [^\n]*?([^\s]+\([^\n]+)\n.*?^\.end method\n',s,re.M|re.S)}
 before=parsed(old);changed=[k for k,v in parsed(t).items() if before.get(k)!=v]
 hosts.append(dict(path=rel,sourceSha256=hashlib.sha256((I/rel).read_bytes()).hexdigest(),candidateSha256=hashlib.sha256(p.read_bytes()).hexdigest(),methods=changed,erasureRestoresOriginal=True))

rel='smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout.smali';t=(I/rel).read_text(encoding='utf-8')
t=method(t,'setOverridePage(IZ)V',lambda m:after(m,f'    iput p1, p0, {C}->currentPage:I\n',f'    invoke-direct {{p0}}, {C}->sPositionRequest()V\n'))
t=method(t,'onLayout(ZIIII)V',lambda m:returns(m,f'    invoke-direct {{p0}}, {C}->sPositionLayout()V\n'))
t=method(t,'onDetachedFromWindow()V',lambda m:returns(m,f'    invoke-direct {{p0}}, {C}->sPositionDetach()V\n'))
body=(f'    invoke-static {{}}, {D}->isUiThread()Z\n    move-result v0\n    if-eqz v0, :position_done\n'
      f'    move-object v0, p0\n    iget-object v1, p0, {C}->fl_unity_frame:Landroid/widget/FrameLayout;\n'
      f'    move v2, p1\n    iget v3, p0, {C}->currentPage:I\n    iget v4, p0, {C}->overridePage:I\n'
      f'    invoke-direct {{p0}}, {C}->isMoving()Z\n    move-result v5\n'
      f'    iget-object v6, p0, {C}->mFlingRunnable:{F}\n    if-eqz v6, :position_no_fling\n'
      f'    invoke-virtual {{v6}}, {F}->isFinished()Z\n    move-result v6\n    goto :position_fling_ready\n'
      '    :position_no_fling\n    const/4 v6, -0x1\n    :position_fling_ready\n'
      f'    invoke-static/range {{v0 .. v6}}, {D}->card(Landroid/view/View;Landroid/view/View;IIIII)V\n    :position_done\n')
helpers=helper('sPosition(I)V',7,body,access='final')
for name,stage in [('sPositionRequest',1),('sPositionLayout',3)]:
 helpers+=helper(name+'()V',1,f'    const/4 v0, {stage}\n    invoke-virtual {{p0, v0}}, {C}->sPosition(I)V\n')
helpers+=helper('sPositionDetach()V',1,f'    invoke-static {{p0}}, {D}->detach(Ljava/lang/Object;)V\n')
t+=marked(helpers);save(rel,t)

rel='smali_classes2/com/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable.smali';t=(I/rel).read_text(encoding='utf-8')
t=method(t,'run()V',lambda m:after(m,f'    invoke-virtual {{v0}}, {C}->requestLayout()V\n',f'    invoke-direct {{p0}}, {F}->sPositionTerminal()V\n'))
t+=marked(helper('sPositionTerminal()V',2,f'    iget-object v0, p0, {F}->this$0:{C}\n    const/4 v1, 2\n    invoke-virtual {{v0, v1}}, {C}->sPosition(I)V\n'))
save(rel,t)

for number in [9,11]:
 owner=T[:-1]+'$'+str(number)+';'
 rel='smali_classes2/com/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$'+str(number)+'.smali'
 t=(I/rel).read_text(encoding='utf-8')
 t=method(t,'onAnimationEnd(Landroid/animation/Animator;)V',lambda m:returns(m,f'    invoke-direct {{p0}}, {owner}->sPositionEnd()V\n'))
 t+=marked(helper('sPositionEnd()V',2,f'    iget-object v0, p0, {owner}->this$0:{T}\n    iget-object v1, v0, {T}->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;\n    invoke-static {{v0, v1}}, {D}->animationEnd(Ljava/lang/Object;Landroid/view/View;)V\n'))
 save(rel,t)

rel='smali_classes3/com/hozonauto/sr/view/UnityViewHelper.smali';t=(I/rel).read_text(encoding='utf-8')
t=method(t,'showSurfaceView()V',lambda m:after(m,'    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setVisibility(I)V\n',f'    invoke-direct {{p0, v0}}, {V}->sPositionShow(Landroid/view/SurfaceView;)V\n'))
t+=marked(helper('sPositionShow(Landroid/view/SurfaceView;)V',1,f'    invoke-static {{p0, p1}}, {D}->show(Ljava/lang/Object;Landroid/view/SurfaceView;)V\n'))
save(rel,t)

source=B/'inputs/target/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java'
old=source.read_text(encoding='utf-8');new=old
assert new.count('        int epoch, stateBits = -1;')==1
new=new.replace('        int epoch, stateBits = -1;', '        int positionOperations; // sr_position field\n        int epoch, stateBits = -1;',1)
assert new.count('        int ownerSequence;')==1
new=new.replace('        int ownerSequence;', '        int positionOperations; // sr_position field\n        int ownerSequence;',1)
extension=(B/'position-writer.java.txt').read_text(encoding='utf-8');pos=new.rfind('\n}')
new=new[:pos]+'\n'+extension+new[pos:]
erased=new.replace('\n'+extension,'',1).replace('        int positionOperations; // sr_position field\n','')
assert erased==old
dest=B/'candidate/target/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java';dest.parent.mkdir(parents=True,exist_ok=True);dest.write_text(new,encoding='utf-8',newline='\n')
(B/'diffs/TurnDiagnostics.java.diff').write_text(''.join(difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile='snapshot/TurnDiagnostics.java',tofile='candidate/TurnDiagnostics.java')),encoding='utf-8')
(B/'EDITS.json').write_text(json.dumps(dict(hosts=hosts,blocks=blocks,javaErasureRestoresOriginal=True),ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(hosts=len(hosts),blocks=len(blocks),javaErasureRestoresOriginal=True)))
