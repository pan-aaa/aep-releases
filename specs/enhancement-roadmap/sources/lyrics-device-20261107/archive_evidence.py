from pathlib import Path
import datetime, hashlib, json, re

work = Path(__file__).resolve().parent
repo = work.parents[2]
dest = repo / 'specs/enhancement-roadmap/sources/lyrics-device-20261107'
dest.mkdir(exist_ok=False)
sha = lambda data: hashlib.sha256(data).hexdigest()
inventory = json.loads((work/'inventory.json').read_text(encoding='utf-8'))
result = {
    'schema': 'lyrics-device-interface-evidence-v1',
    'createdAt': datetime.datetime.now().astimezone().isoformat(),
    'observationStartedAt': inventory['time'],
    'authorization': '用户选择严格防串词，并授权连接指定车机寻找网易、QQ、汽水和风火轮的接口。只读包信息、媒体会话、APK拉取与本地分析。',
    'serial': inventory['serial'],
    'localEvidenceRoot': str(work),
    'baselineCommit': '78a1d3f7f74b84a525a44961a1117b5d6a600ce0',
    'productionChanged': False,
    'deviceOperations': {'install': False, 'broadcast': False, 'launchOrPlayback': False, 'privateAppDataRead': False, 'rootOrEscalation': False},
    'deviceHashRecheck': {'status': '未验证', 'reason': '复核时ADB设备已不在列表；重新连接超时10060。没有取得远端摘要，先前deviceHashMatches=False是缺设备导致，不能解释成文件摘要不一致。'},
    'consoleObservations': {
        'boundary': '以下来自成功ADB命令的会话工具输出，未保存原始dump文件；不是复取的运行证据。',
        'api': 30,
        'abiList': 'arm64-v8a,armeabi-v7a,armeabi',
        'hostUid': 1000,
        'hostGrantedPermissions': ['android.permission.MEDIA_CONTENT_CONTROL', 'android.permission.INTERACT_ACROSS_USERS', 'android.permission.INTERACT_ACROSS_USERS_FULL'],
        'musicSessions': [
            {'package': 'com.netease.cloudmusic.iot', 'userId': 0, 'state': None, 'metadataPresent': False},
            {'package': 'com.tencent.qqmusiccar', 'userId': 0, 'state': 0, 'metadataSize': 11},
            {'package': 'com.tencent.qqmusiccar', 'userId': 10, 'state': 0, 'metadataPresent': False},
            {'package': 'com.fenghuolun.audio.player', 'userId': 0, 'state': 2, 'metadataSize': 5}],
        'lunaSessionSeen': False,
        'meaning': '瞬时会话列表；active不等于正在播放，不证明歌词字段、同步、切歌或任一视觉效果。'} ,
    'packages': [], 'methodEvidence': [], 'tools': [],
    'limitations': ['关键词选择反汇编不是所有代码/动态加载/native审计', 'QQ含SwordProxy动态替换入口，离线DEX不是当前运行分支证明', '没有实际调用歌词API或注册监听', '未取得各播放器的运行歌词样本', '没有单元测试、设备注入或压力测试']
}
for item in inventory['packages']:
    pkg=item['package']; folder=work/pkg
    report=json.loads((folder/'inspection.json').read_text(encoding='utf-8'))
    badging=(folder/'badging.txt').read_text(encoding='utf-8').splitlines()[0]
    version=re.search(r"versionCode='([^']*)'.*versionName='([^']*)'",badging)
    cert=re.findall(r'certificate SHA-256 digest: ([0-9a-f]{64})',(folder/'signature.txt').read_text(encoding='utf-8'))
    assert len(cert)==1 and version
    apk=folder/'base.apk'
    assert sha(apk.read_bytes())==report['apkSha256']
    record={'package':pkg,'versionCode':int(version[1]),'versionName':version[2],
            'installedApkPath':item['apkPaths'][0], 'localApkPath':str(apk),
            'size':report['apkSize'],'sha256':report['apkSha256'],
            'signerSha256':cert[0],'signatureVerificationExit':0,'pullExit':0,
            'dexes':report['dexes']}
    result['packages'].append(record)
    sub=dest/pkg; sub.mkdir()
    for name in ['paths.txt','pull-0.txt','inspection.json']:
        raw=(folder/name).read_bytes(); (sub/name).write_bytes(raw)
    (sub/'identity.json').write_text(json.dumps(record,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')

selected=[
 ('oem-qq-request-callback','of.mediaserver.hz/smali/classes/of/mediaserver/hz/qqmusic/QPlayControl$7.smali',r'onReturn\('),
 ('oem-native-lyric-forward','of.mediaserver.hz/smali/classes/of/mediaserver/hz/service/MediaService$1.smali',r'lyric|Lyric'),
 ('qq-api-bind','com.tencent.qqmusiccar/api-smali/classes3/com/tencent/qqmusiccar/third/api/QQMusicApiService.smali',r'onBind\('),
 ('qq-api-permission','com.tencent.qqmusiccar/api-smali/classes3/com/tencent/qqmusiccar/third/api/QQMusicApiImpl.smali',r'private final j\(|private final m\('),
 ('qq-lyric-lookup','com.tencent.qqmusiccar/api-smali/classes3/com/tencent/qqmusiccar/third/api/apiImpl/OpenApiMethodsImpl$DefaultImpls.smali',r'public static [gh]\('),
 ('netease-lyric-publish','com.netease.cloudmusic.iot/smali/classes2/vc/g.smali',r'private final L\(|public final U\('),
 ('netease-lyric-listener','com.netease.cloudmusic.iot/smali/classes2/vc/g$e.smali',r'public [ab]\('),
 ('netease-async-load','com.netease.cloudmusic.iot/smali/classes2/vc/j.smali',r'public c\(|private final p\('),
 ('netease-main-queue','com.netease.cloudmusic.iot/upstream-smali/classes2/com/netease/cloudmusic/common/e.smali',r'public static d\('),
 ('netease-queued-callback','com.netease.cloudmusic.iot/upstream-smali/classes2/vc/j$h.smali',r'public final invoke\('),
 ('netease-default-directive','com.netease.cloudmusic.iot/smali/classes2/com/netease/cloudmusic/iot/common/CarCommonServer.smali',r'public sendDirective\(Ljava/lang/String;Ljava/util/Map;\)'),
 ('luna-metadata','com.luna.music.car/smali/classes3/com/luna/player/impl/remotecontrol/CoreRemoteControl.smali',r'public update\(.*MediaMetadataCompat'),
 ('fenghuolun-metadata','com.fenghuolun.audio.player/smali/classes2/com/fenghuolun/audio/player/service/MusicMediaService$Companion.smali',r'public final updateMediaSessionMetadata\('),
 ('fenghuolun-bridge','com.fenghuolun.audio.player/smali/classes2/com/fenghuolun/audio/player/floatwindow/FloatBridgeService.smali',r'private final handleCommand\(|private final registerCommandReceiver\('),
 ('fenghuolun-react-lyric','com.fenghuolun.audio.player/smali/classes2/com/fenghuolun/audio/player/floatwindow/FloatWindowModule.smali',r'public final updateLyricFull\('),
]
for key,relative,needle in selected:
    source=work/relative; raw=source.read_bytes()
    matches=[m for m in re.finditer(rb'^\.method[^\r\n]*\r?\n.*?^\.end method[^\r\n]*(?:\r?\n|$)',raw,re.M|re.S)
             if re.search(needle,m[0].splitlines()[0].decode('utf-8'))]
    assert matches, relative
    for i,m in enumerate(matches):
        path=dest/(key+('-'+str(i+1) if len(matches)>1 else '')+'.smali')
        path.write_bytes(m[0])
        result['methodEvidence'].append({'key':key,'sourcePath':str(source),'sourceSha256':sha(raw),
            'method':m[0].splitlines()[0].decode('utf-8'),'sourceLine':raw[:m.start()].count(b'\n')+1,
            'archive':path.relative_to(repo).as_posix(),'sha256':sha(m[0]),'size':len(m[0])})
for name in ['InspectMediaDex.java','inspect_apks.py','read_methods.py','archive_evidence.py']:
    raw=(work/name).read_bytes(); (dest/name).write_bytes(raw)
    result['tools'].append({'archive':(dest/name).relative_to(repo).as_posix(),'sha256':sha(raw)})
result['toolFailures']=[
    {'step':'baksmali CLI','reason':'官方2.12.1内嵌Main无静态main入口','resolution':'改用工程已有公开dexlib2/baksmali API，只读编译检查器'},
    {'step':'检查器首次编译','reason':'ClassDef未提供getMethods且Iterable没有泛型','resolution':'javap确认真实API后分别遍历direct/virtual方法并显式转换，编译exit0'},
    {'step':'QQ及后续APK检查进程','reason':'续接时原handle缺失且系统无该Java/Python进程；仅前四DEX有完整终态','resolution':'复用完整DEX终态，从QQ第五DEX续做，五包16DEX均有inspection.json'},
    {'step':'远端SHA复核','reason':'设备不在ADB列表、重连10060','resolution':'记为未验证；已拉取APK验签全部exit0，未声称远端SHA一致'}]
(repo/'specs/enhancement-roadmap/evidence/lyrics-device-interfaces.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
print('packages',len(result['packages']),'dexes',sum(len(p['dexes']) for p in result['packages']),'methods',len(result['methodEvidence']))
print(dest)
