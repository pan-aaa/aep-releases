"""Static delta preservation and concrete actual-host declarations; no reflection execution."""
from pathlib import Path
import hashlib,json,re
OUT=Path(__file__).resolve().parent
ROOT=OUT.parent.parent
ROUTE=ROOT/'patches/cross-app-oem-follow-diagnostics-20261113'
R2=ROOT/'patches/cross-app-oem-follow-diagnostics-r2-20261113'
CORE=ROOT/'patches/car1-neta-update-coldstart-followup-20261112'
SOURCE='target/java/com/hozonauto/netahome/dockcard/media/sources/'
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def load(path):return json.loads(path.read_text(encoding='utf-8-sig'))
def text(path):return path.read_text(encoding='utf-8-sig')
def main():
    seals={CORE:'0d99259cdb5b5b5e0e1ed7ab44959474d7c774dc3bc9a2c831759a1bf5d0583a',
           ROUTE:'1ba7e1b7c0faddd61dbe2881ad5bcee8dba94c677767f5966f58de92337b75af',
           R2:'c08aa2454d68cb79e80b6c27a019a4a0762c85e14483b71f463d949d3519c354'}
    assert all(sha(p/'SEAL.json')==fixed for p,fixed in seals.items())
    car2_path=ROOT/'patches/car2-gap-production-independent-review-20261113/PRODUCTION-SNAPSHOT.json'
    assert sha(car2_path)=='ca44e05db60fa3688401242343520a9a5a6bffd126fff30a18673255f1cbbc42'
    car2=load(car2_path)['inputs']
    sources={name:CORE/'candidate/project'/SOURCE/name for name in ['BrowserSession.java','SelectedObservationOwner.java']}
    sources.update({name:ROUTE/'candidate/project'/SOURCE/name for name in ['FollowDiagnostics.java','SourceRuntime.java']})
    sources.update({name:R2/'candidate'/SOURCE/name for name in ['PlaybackSourceFollower.java','OemMetadataSnapshot.java']})
    expression=re.compile(r'Class\.forName|SourceDirectory\.(?:field|invoke|set)\(|get(?:Declared)?(?:Method|Constructor|Field)\(|\b(?:ingress|getter|method|empty)\.invoke\(')
    preserved=[]
    for name,path in sources.items():
        before=ROUTE/'frozen-production'/SOURCE/name
        old=[line.strip() for line in text(before).splitlines() if expression.search(line)]
        new=[line.strip() for line in text(path).splitlines() if expression.search(line)]
        assert old==new,(name,old,new)
        preserved.append({'path':SOURCE+name,'frozenSha256':sha(before),'finalSource':str(path),
                          'finalSha256':sha(path),'orderedReflectionLines':new,'unchanged':True})
    # Explicit getMethod requires public declarations; getDeclared/setAccessible declarations
    # are recorded without making a claim about runtime access policy.
    media='com/hozonauto/netahome/dockcard/media/'
    data='com/hozonauto/netahome/dockcard/databinding/'
    contracts={
      media+'MediaStatusManager':{
        'fields':['mIAudioSourceCallback:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;',
                  'mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;',
                  'mediaConnected:Z'],
        'publicMethods':['getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;','controlMediaPause(I)V']},
      media+'MediaManager':{'publicMethods':['getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;',
          'removeMediaInfo(I)V','getCurrentMode()I']},
      media+'DockCardMediaHolder':{'fields':['mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;'],
          'declaredMethods':['initMusicCardSize()V','initNetEaseSource()V','updateEmptyView(I)V']},
      data+'DockCardItemMediaBinding':{'publicMethods':['getRoot()Landroid/view/View;']},
      media+'voiceanim/SoundIconViewHelper':{'fields':['iconList:Ljava/util/ArrayList;','mHandler:Landroid/os/Handler;',
          'mDelayRunnable:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;']},
      media+'voiceanim/SoundIconViewHelper$DelayRunnable':{'declaredMethods':['<init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)V']},
      media+'voiceanim/SoundIconBean':{'publicMethods':['getMediaSource()I']},
      media+'McLyricEngine':{'publicMethods':['onMetadataRemoved(I)V','onSourceChanged(I)V']},
      'of/mediaserver/hz/HzMediaInfo':{'publicMethods':['getSourceType()I']},
      'of/mediaserver/hz/IAudioSourceInfoCallbackInterface':{'publicMethods':['onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V']},
      'of/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface':{'publicMethods':['getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;']}}
    members=[]
    for owner,contract in contracts.items():
        path=ROOT/'target/decoded/smali_classes3'/(owner+'.smali')
        rel=path.relative_to(ROOT).as_posix()
        assert sha(path)==car2[rel],rel
        raw=text(path);lines=raw.splitlines()
        assert re.search(r'(?m)^\.class[^\n]* L'+re.escape(owner)+r';\s*$',raw)
        rows=[]
        for kind,required in contract.items():
            for signature in required:
                prefix='.field ' if kind=='fields' else '.method '
                hits=[{'line':i+1,'text':line} for i,line in enumerate(lines) if line.startswith(prefix) and line.split()[-1]==signature]
                assert len(hits)==1,(owner,kind,signature,hits)
                if kind=='publicMethods':assert 'public' in hits[0]['text'].split()
                rows.append({'kind':kind,'signature':signature,**hits[0]})
        members.append({'path':rel,'sha256':sha(path),'class':'L'+owner+';','sameAsAcceptedCar2':True,'declarations':rows})
    result={'status':'passed-static-specific-declarations-and-delta-preservation',
        'sixJavaReflectionLinesUnchanged':preserved,'actualHostContracts':members,
        'actualClassesChecked':len(members),'actualDeclarationsChecked':sum(len(r['declarations']) for r in members),
        'notACompleteReflectionAbiOrRuntimeProof':True,'reflectionExecuted':False,
        'unknown':['runtime concrete receiver subclass versus declared lookup','reflective access policy','Binder service implementation',
                   'JNI/platform policy','ART verification and actual invocation','UI/vehicle behavior'],
        'boundary':'Specific retained host declarations exist and reflection expressions/names did not change; runtime type/access/liveness are not proved.'}
    (OUT/'REFLECTION-STATIC.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:result[k] for k in ['status','actualClassesChecked','actualDeclarationsChecked','reflectionExecuted']}))
if __name__=='__main__':main()
