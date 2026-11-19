from pathlib import Path
import hashlib,json,sys
P=Path(__file__).resolve().parent;R=P.parents[2]
sys.dont_write_bytecode=True;sys.path.insert(0,str(R/'scripts'))
from smali_static_checks import definition
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
base='target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/'
H='Lcom/hozonauto/netahome/dockcard/media/'
Q='Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;'
G='Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;'
contracts=[
 (P/'candidate'/(base+'MediaStatusManager.smali'),H+'MediaStatusManager;',[
  ('getInstance()'+H+'MediaStatusManager;','public static'),('runOnThread(Ljava/lang/Runnable;)V','private'),
  ('recoverConnectedSource('+Q+')V','public'),('syncConnectedState('+G+')V','public')],[
  'mediaConnected:Z','mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;',
  'mIAudioSourceCallback:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;','mCurrentPlaySource:I',
  'mBtConnectState:I','mUsbConnectState:I','usbRepeatMode:I','qqRepeatMode:I','netEaseRepeatMode:I']),
 (R/(base+'MediaManager.smali'),H+'MediaManager;',[
  ('getInstance()'+H+'MediaManager;','public static')],['mCurrentMode:Ljava/lang/Integer;']),
 (R/'target/decoded/smali_classes2/of/mediaserver/hz/IAudioSourceInfoCallbackInterface.smali','Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;',[
  ('onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V','public abstract')],[]),
]
# Locate the actual callback contract by descriptor instead of assuming a dex partition.
callback=contracts[-1][0]
if not callback.exists():
 found=list((R/'target/decoded').glob('smali*/of/mediaserver/hz/IAudioSourceInfoCallbackInterface.smali'));assert len(found)==1
 last=contracts[-1];contracts[-1]=(found[0],last[1],last[2],last[3])
rows=[]
for path,owner,methods,fields in contracts:
 item=definition(path.read_bytes());assert item['owner']==owner
 for method,flags in methods:
  assert method in item['methods'],method
  declaration=item['methods'][method]['declaration']
  assert set(flags.split())<=set(declaration.split()),(method,declaration)
 for field in fields:assert field in item['fields'],field
 rows.append(dict(path=path.relative_to(R).as_posix(),sha256=sha(path),owner=owner,
  methods=[dict(descriptor=m,declaration=item['methods'][m]['declaration']) for m,f in methods],
  fields=[dict(descriptor=f,declaration=item['fields'][f]) for f in fields]))
out=dict(status='passed',reflectionOnly=True,actualHostDescriptorsChecked=True,contracts=rows,productionWrites=False,executedApplication=False)
(P/'REFLECTION-CONTRACTS.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='passed',contracts=len(rows),sha256=sha(P/'REFLECTION-CONTRACTS.json'))))
