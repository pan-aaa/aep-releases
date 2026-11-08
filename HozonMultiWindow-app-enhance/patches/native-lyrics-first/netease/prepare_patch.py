"""Build exact method patches against the already extracted installed NetEase DEX evidence."""
from pathlib import Path
import difflib, hashlib, json, re, sys
ROOT=Path(__file__).resolve().parent
PROJECT=ROOT.parents[2]
EVIDENCE=PROJECT/'.work/lyrics-device-20261107T141239/com.netease.cloudmusic.iot'
sys.path.insert(0,str(PROJECT/'scripts'))
from smali_overlay import parse
from release_contract import method_delta, outside_methods
PREFIX='Lcom/netamade/lyrics/NeteaseLyricBridge;->'
def sha(b): return hashlib.sha256(b).hexdigest()
changes={}
def edit(path, signature, transform):
    source=EVIDENCE/path
    raw=source.read_bytes()
    before= parse(raw)[1][signature].encode('utf-8')
    newline='\r\n' if b'\r\n' in before else '\n'
    after=transform(before.decode().replace('\r\n','\n')).replace('\n',newline).encode('utf-8')
    assert before!=after
    assert re.search(rb'^\s*\.(registers|locals) .*$',before,re.M).group()==re.search(rb'^\s*\.(registers|locals) .*$',after,re.M).group()
    if path not in changes: changes[path]={'raw':raw,'candidate':raw,'methods':[]}
    item=changes[path]
    assert item['candidate'].count(before)==1
    item['candidate']=item['candidate'].replace(before,after)
    folder=ROOT/'methods'/str(sum(len(x['methods']) for x in changes.values()))
    folder.mkdir(parents=True,exist_ok=True)
    (folder/'before.smali').write_bytes(before);(folder/'after.smali').write_bytes(after)
    (folder/'method.diff').write_text(''.join(difflib.unified_diff(before.decode().splitlines(True),after.decode().splitlines(True),
                                       fromfile=signature+' before',tofile=signature+' after')),encoding='utf-8',newline='\n')
    item['methods'].append({'signature':signature,'before':(folder/'before.smali').relative_to(ROOT).as_posix(),
                            'after':(folder/'after.smali').relative_to(ROOT).as_posix(),
                            'beforeSha256':sha(before),'afterSha256':sha(after)})
def one(text,old,new):
    assert text.count(old)==1,old
    return text.replace(old,new)
def entry(text,instruction):
    match=re.search(r'^    \.registers \d+\n',text,re.M)
    assert match
    return text[:match.end()]+'\n    '+instruction+'\n'+text[match.end():]

edit('observer-smali/classes2/wi/j0.smali','h0(Lcom/netease/cloudmusic/player/IAudioInfo;Lcom/netease/cloudmusic/player/IAudioInfo;ZI)V',
     lambda s:entry(s,'invoke-static/range {p0 .. p1}, '+PREFIX+'begin(Ljava/lang/Object;Lcom/netease/cloudmusic/player/IAudioInfo;)V'))
for signature in ['j(Z)V','reset()V']:
    edit('observer-smali/classes2/wi/j0.smali',signature,
         lambda s:entry(s,'invoke-static {p0}, '+PREFIX+'end(Ljava/lang/Object;)V'))
def request(s):
    s=one(s,'    invoke-virtual {v0, p0, p1}, Lui/a;->e(Lui/c;Ljava/lang/String;)Lui/a$a;',
          '    invoke-static {p0, p1}, '+PREFIX+'wrap(Lui/c;Ljava/lang/String;)Lui/c;\n\n'
          '    move-result-object v1\n\n'
          '    invoke-virtual {v0, v1, p1}, Lui/a;->e(Lui/c;Ljava/lang/String;)Lui/a$a;')
    call=s.index('    invoke-virtual {v0, v1, p1}, Lui/a;->e(Lui/c;Ljava/lang/String;)Lui/a$a;')
    result=s.index('    move-result-object p1\n',call)+len('    move-result-object p1\n')
    s=s[:result]+'\n    invoke-static {p1, v1}, '+PREFIX+'taskCreated(Ljava/lang/Object;Lui/c;)V\n'+s[result:]
    return s
edit('smali/classes2/vc/j.smali','t(Ljava/lang/String;)V',request)
edit('upstream-smali/classes2/ui/a$a.smali','c(Ljava/lang/String;)V',
     lambda s:entry(s,'invoke-static {p0}, '+PREFIX+'taskStarted(Ljava/lang/Object;)V'))
edit('upstream-smali/classes2/ui/a$a.smali','a()V',
     lambda s:one(s,'    if-eqz v2, :cond_6c\n','    if-eqz v2, :cond_6c\n\n'
                 '    invoke-static {p0}, '+PREFIX+'taskStarted(Ljava/lang/Object;)V\n'))

edit('upstream-smali/classes2/vc/g$b.smali','onCommand(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V',
     lambda s:entry(s,'invoke-static {p1, p2, p3}, '+PREFIX+'onCommand(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V'))

hosts=[]
for path,item in changes.items():
    assert outside_methods(item['raw'])==outside_methods(item['candidate'])
    delta=method_delta(item['raw'],item['candidate'])
    assert {x['signature'] for x in delta}=={x['signature'] for x in item['methods']}
    hosts.append({'source':str(EVIDENCE/path),'sourceSha256':sha(item['raw']),
                  'candidateSha256':sha(item['candidate']),'methods':item['methods'],'dex':'classes2.dex'})
stubs=[
 ('stubs/ui/c.java','upstream-smali/classes2/ui/c.smali'),
 ('stubs/com/netease/cloudmusic/player/IAudioInfo.java','native-player-smali/classes2/com/netease/cloudmusic/player/IAudioInfo.smali'),
 ('stubs/com/netease/cloudmusic/player/lyric/bean/LyricInfo.java','bridge-abi-smali/classes2/com/netease/cloudmusic/player/lyric/bean/LyricInfo.smali'),
 ('stubs/vc/g.java','upstream-smali/classes2/vc/g.smali'),
 ('stubs/android/support/v4/media/session/MediaSessionCompat.java','bridge-abi-smali/classes1/android/support/v4/media/session/MediaSessionCompat.smali')
]
out={'status':'local-candidate-only','package':'com.netease.cloudmusic.iot','versionName':'6.2.81','versionCode':6002081,
     'apkSha256':'c8c533e19f4e3f0481bb19feaf1ce71f2f86a08ce715a49213955d3d9f394121',
     'signerSha256':'54254d2be09daef48dedc2b4a4f497d153e14ed9d70814fc9c360ee9240827f7',
     'methodsChanged':sum(len(x['methods']) for x in hosts),'hosts':hosts,
     'compileOnlyStubs':[{'stub':a,'host':str(EVIDENCE/b),'hostSha256':sha((EVIDENCE/b).read_bytes())} for a,b in stubs],
     'installed':False,'playerApkBuilt':False,'positionStateImplemented':False,'productionIntegrated':False}
(ROOT/'patch.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'hosts':len(hosts),'methods':out['methodsChanged'],'productionIntegrated':False}))
