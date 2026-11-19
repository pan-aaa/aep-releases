from pathlib import Path
import hashlib,json,re

P=Path(__file__).resolve().parent;R=P.parents[2]
B=P/'candidate/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media'
M='Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;'
H='Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;'
Q='Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;'
G='Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;'
C='Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
i=json.loads((P/'INPUTS.json').read_bytes())
for x in i['hostInputs']:
    assert sha(R/x['path'])==x['sha256']
    assert sha(P/'candidate'/x['path'])==x['sha256'],'Host implementation script only accepts untouched candidate host'

def replace_method(text,signature,body):
    pattern=r'(?m)^\.method [^\n]* '+re.escape(signature)+r'\n.*?^\.end method'
    text,count=re.subn(pattern,lambda _:body.strip(),text,flags=re.S|re.M)
    assert count==1,signature
    return text

def add_entry(text,signature,instructions):
    pattern=r'(?m)(^\.method [^\n]* '+re.escape(signature)+r'\n    \.locals \d+\n)'
    text,count=re.subn(pattern,lambda m:m.group(1)+'\n'+instructions.rstrip()+'\n',text)
    assert count==1,signature
    return text

msm=(B/'MediaStatusManager.smali').read_text(encoding='utf-8')
msm=replace_method(msm,'onMediaServiceConnected()V',f'''
.method private onMediaServiceConnected()V
    .locals 1

    iget-object v0, p0, {M}->mIMediaSourceCommonCMDAidlInterface:{C}
    invoke-static {{p0, v0}}, {H}->connected(Ljava/lang/Object;Ljava/lang/Object;)V
    return-void
.end method
''')
msm=replace_method(msm,'lambda$onMediaServiceConnected$2$MediaStatusManager()V',f'''
.method public synthetic lambda$onMediaServiceConnected$2$MediaStatusManager()V
    .locals 0

    invoke-static {{p0}}, {H}->readOnlyRefresh(Ljava/lang/Object;)V
    return-void
.end method
''')
msm=add_entry(msm,'unBindMediaServer()V',f'    invoke-static {{p0}}, {H}->disconnected(Ljava/lang/Object;)V')

def gate(plan,done):
    return f'''    invoke-static {{p1, p0}}, {H}->{"currentGlobal" if plan==G else "current"}({plan}Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :{done}
'''

oem=f'''
.method public recoverConnectedSource({Q})V
    .locals 6

    :try_start_recovery
{gate(Q,'recovery_done')}
    iget-object v0, p1, {Q}->commonControl:Ljava/lang/Object;
    check-cast v0, {C}
    iget v1, p1, {Q}->source:I
    iget-boolean v2, p1, {Q}->allowReselect:Z
    if-eqz v2, :snapshot_only
{gate(Q,'recovery_done')}
    invoke-interface {{v0, v1}}, {C}->setMediaSource(I)V
    :snapshot_only
{gate(Q,'recovery_done')}
    const/4 v2, 0x0
    invoke-interface {{v0, v2, v1}}, {C}->getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;
    move-result-object v2
{gate(Q,'recovery_done')}
    invoke-static {{p1, v2}}, {H}->deliver({Q}Ljava/lang/Object;)V
    :try_end_recovery
    .catch Ljava/lang/Exception; {{:try_start_recovery .. :try_end_recovery}} :recovery_failed
    goto :recovery_done

    :recovery_failed
    move-exception v0
    const-string v1, "MediaStatusManager"
    const-string v2, "recoverConnectedSourceException"
    invoke-static {{v1, v2}}, Lcom/hozonauto/commonbase/utils/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V
    :recovery_done
    return-void
.end method
'''

global_worker=f'''
.method public syncConnectedState({G})V
    .locals 6

    :try_start_global
{gate(G,'global_done')}
    iget-object v0, p1, {G}->commonControl:Ljava/lang/Object;
    check-cast v0, {C}
    const/4 v1, 0x0
    const/4 v2, 0x1
{gate(G,'global_done')}
    invoke-interface {{v0, v2, v1}}, {C}->getMediaSourceState(II)I
    move-result v3
{gate(G,'global_done')}
    const/4 v4, 0x0
    const/16 v2, 0x14
    if-eq v3, v2, :global_bt_ready
    const/4 v4, 0x1
    :global_bt_ready
    const/4 v2, 0x1
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$gEaox2g3GXvbOy0Uq1FOsHJUxFY;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$gEaox2g3GXvbOy0Uq1FOsHJUxFY;
    invoke-static {{p1, v2, v4, v3}}, {H}->state({G}IILjava/lang/Runnable;)V

    const/4 v2, 0x2
{gate(G,'global_done')}
    invoke-interface {{v0, v2, v1}}, {C}->getMediaSourceState(II)I
    move-result v3
{gate(G,'global_done')}
    const/4 v4, -0x1
    if-eq v3, v4, :global_usb_complete
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$fuqRp6TwVdyBQgfJKIJwAWmZo1o;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$fuqRp6TwVdyBQgfJKIJwAWmZo1o;
    invoke-static {{p1, v2, v3, v4}}, {H}->state({G}IILjava/lang/Runnable;)V
    :global_usb_complete
    const/16 v4, 0xe
    if-ne v3, v4, :global_repeat_others
{gate(G,'global_done')}
    invoke-direct {{p0, p1}}, {M}->syncUsbRepeatMode({G})V
    :global_repeat_others
{gate(G,'global_done')}
    invoke-direct {{p0, p1}}, {M}->syncQQRepeatMode({G})V
{gate(G,'global_done')}
    invoke-direct {{p0, p1}}, {M}->syncNetEaseRepeatMode({G})V
    :try_end_global
    .catch Ljava/lang/Exception; {{:try_start_global .. :try_end_global}} :global_failed
    goto :global_done

    :global_failed
    move-exception v0
    const-string v1, "MediaStatusManager"
    const-string v2, "syncConnectedStateException"
    invoke-static {{v1, v2}}, Lcom/hozonauto/commonbase/utils/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V
    :global_done
    return-void
.end method
'''

repeat=[]
for method,source,kind,lambda_name in [
    ('syncUsbRepeatMode',2,3,'6gFyBJDIq6vaJ27umLUK3zg2yBg'),
    ('syncQQRepeatMode',5,4,'7_38kNEl6jBbPhHPJ9rqEz-wwFY'),
    ('syncNetEaseRepeatMode',8,5,'mU2Qa4A_TXd0Ny_3CpyBlpRe8P0')]:
    typ=f'Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager${lambda_name};'
    repeat.append(f'''
.method private {method}({G})V
    .locals 6

    :try_start_repeat
{gate(G,'repeat_done')}
    iget-object v0, p1, {G}->commonControl:Ljava/lang/Object;
    check-cast v0, {C}
    const/4 v1, 0x0
    const/16 v2, 0x{source:x}
{gate(G,'repeat_done')}
    invoke-interface {{v0, v1, v2}}, {C}->getRepeatMode(II)I
    move-result v3
{gate(G,'repeat_done')}
    const/4 v1, 0x1
    if-eq v3, v1, :repeat_ready
    const/4 v1, 0x3
    if-eq v3, v1, :repeat_ready
    const/4 v3, 0x2
    :repeat_ready
    new-instance v4, {typ}
    invoke-direct {{v4, v3}}, {typ}-><init>(I)V
    const/4 v2, 0x{kind:x}
    invoke-static {{p1, v2, v3, v4}}, {H}->state({G}IILjava/lang/Runnable;)V
    :try_end_repeat
    .catch Ljava/lang/Exception; {{:try_start_repeat .. :try_end_repeat}} :repeat_failed
    goto :repeat_done

    :repeat_failed
    move-exception v0
    const-string v1, "MediaStatusManager"
    const-string v2, "{method}ConnectionException"
    invoke-static {{v1, v2}}, Lcom/hozonauto/commonbase/utils/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V
    :repeat_done
    return-void
.end method
''')
msm+='\n'+oem+'\n'+global_worker+'\n'+'\n'.join(repeat)
(B/'MediaStatusManager.smali').write_text(msm,encoding='utf-8',newline='\n')

service=(B/'MediaStatusManager$3.smali').read_text(encoding='utf-8')
for signature in ['onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V','onServiceDisconnected(Landroid/content/ComponentName;)V']:
    service=add_entry(service,signature,f'    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:{M}\n    invoke-static {{v0}}, {H}->disconnected(Ljava/lang/Object;)V')
(B/'MediaStatusManager$3.smali').write_text(service,encoding='utf-8',newline='\n')
death=(B/'MediaStatusManager$4.smali').read_text(encoding='utf-8')
death=add_entry(death,'binderDied()V',f'    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;->this$0:{M}\n    invoke-static {{v0}}, {H}->disconnected(Ljava/lang/Object;)V')
(B/'MediaStatusManager$4.smali').write_text(death,encoding='utf-8',newline='\n')
print(json.dumps(dict(hostClasses=3,globalReadOnlyIndependent=True,oemPlanWorker=True,productionWrites=False)))
