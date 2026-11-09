"""Build an exact-method receiver lifecycle candidate without touching production."""
from pathlib import Path
import difflib
import hashlib
import json
import os
import shutil
import subprocess
import sys
import zipfile

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[4]
PROJECT = REPO / 'HozonMultiWindow-app-enhance'
SUPPORT = REPO / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
sys.path[:0] = [str(PROJECT/'scripts'), str(SUPPORT)]
from smali_static_checks import definition, check
from platform_abi import contract
from regenerate_logging import TOOL_HASHES, dex_types

OWNER = 'Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;'
RECEIVER = 'smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestReceiver.smali'
ACTIVITY = 'smali_classes2/com/hozonauto/multiwindow/MainActivity.smali'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def replace_once(text, old, new):
    assert text.count(old) == 1, repr(old)
    return text.replace(old, new, 1)

def save(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(text.encode('utf-8'))

def main():
    cfg = json.loads((PROJECT/'metadata/local-tools.json').read_text('utf-8'))
    assert Path(sys.executable).resolve() == Path(cfg['python']).resolve()
    freeze = json.loads((PROJECT/'patches/theme-next-20261109/FREEZE.json').read_text('utf-8'))
    originals = {}
    for relative in [RECEIVER, ACTIVITY]:
        source = PROJECT/'target/decoded'/relative
        assert sha(source) == freeze['inputs']['target/decoded/'+relative], 'V212 input drift'
        originals[relative] = source.read_bytes()
        target = HERE/'before'/relative
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(originals[relative])
    text = originals[RECEIVER].decode('utf-8').replace('\r\n', '\n')
    text = replace_once(text, '.field public static mActivity:Landroid/app/Activity;',
        '.field public static mActivity:Landroid/app/Activity;\n\n.field private static sReceiver:'+OWNER)
    old = definition(originals[RECEIVER])['methods']['ssInit(Landroid/app/Activity;)V']['text'].replace('\r\n','\n')
    new = replace_once(old, '    sput-object p0, '+OWNER+'->mActivity:Landroid/app/Activity;',
        '    sget-object v0, '+OWNER+'->mActivity:Landroid/app/Activity;\n\n'
        '    invoke-static {v0}, '+OWNER+'->ssRelease(Landroid/app/Activity;)V')
    register = '    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;'
    new = replace_once(new, register, register+'\n\n'
        '    sput-object v0, '+OWNER+'->sReceiver:'+OWNER+'\n\n'
        '    sput-object p0, '+OWNER+'->mActivity:Landroid/app/Activity;')
    text = replace_once(text, old, new)
    release = '''.method public static ssRelease(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :release_done

    sget-object v0, OWNER->mActivity:Landroid/app/Activity;

    if-ne p0, v0, :release_done

    sget-object v1, OWNER->sReceiver:OWNER

    const/4 v2, 0x0

    sput-object v2, OWNER->sReceiver:OWNER

    sput-object v2, OWNER->mActivity:Landroid/app/Activity;

    if-eqz v1, :release_done

    :release_try_start
    invoke-virtual {p0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :release_try_end
    .catch Ljava/lang/RuntimeException; {:release_try_start .. :release_try_end} :release_failed

    const-string v0, "receiver_lifecycle"

    const-string v1, "unregistered"

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :release_failed
    move-exception v0

    const-string v1, "RoadTest"

    const-string v2, "receiver unregister failed; owner cleared"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v1, "receiver_lifecycle"

    const-string v2, "unregister_failed_owner_cleared"

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    :release_done
    return-void
.end method
'''.replace('OWNER', OWNER)
    text = replace_once(text, '.method public static ssModeCount()I', release+'\n.method public static ssModeCount()I')
    on_receive = definition(originals[RECEIVER])['methods']['onReceive(Landroid/content/Context;Landroid/content/Intent;)V']['text'].replace('\r\n','\n')
    guarded = replace_once(on_receive, '    .locals 3\n', '    .locals 3\n\n'
        '    sget-object v0, '+OWNER+'->sReceiver:'+OWNER+'\n\n'
        '    if-eq p0, v0, :receiver_current\n\n'
        '    return-void\n\n'
        '    :receiver_current\n')
    text = replace_once(text, on_receive, guarded)
    # Preserve the production file newline convention as well as every unselected method.
    if b'\r\n' in originals[RECEIVER]:
        text = text.replace('\n', '\r\n')
    save(HERE/'candidate'/RECEIVER, text)
    activity = originals[ACTIVITY].decode('utf-8')
    newline = '\r\n' if '\r\n' in activity else '\n'
    old_destroy = definition(originals[ACTIVITY])['methods']['onDestroy()V']['text']
    new_destroy = replace_once(old_destroy, '    .locals 3'+newline,
        '    .locals 3'+newline+newline+'    invoke-static {p0}, '+OWNER+'->ssRelease(Landroid/app/Activity;)V'+newline)
    save(HERE/'candidate'/ACTIVITY, replace_once(activity, old_destroy, new_destroy))
    report = {'status':'failed','productionWrites':False,'unitTestsRun':False,'runtimeVerified':False,'commands':[], 'hosts':[]}
    selected = {}
    for relative, allowed in [(RECEIVER, {'ssInit(Landroid/app/Activity;)V','ssRelease(Landroid/app/Activity;)V','onReceive(Landroid/content/Context;Landroid/content/Intent;)V'}), (ACTIVITY, {'onDestroy()V'})]:
        before = definition(originals[relative])
        path = HERE/'candidate'/relative
        after = definition(path.read_bytes())
        changed = {m for m in before['methods'].keys() | after['methods'].keys() if before['methods'].get(m, {}).get('text') != after['methods'].get(m, {}).get('text')}
        assert changed == allowed, (relative, changed)
        expected_fields = dict(before['fields'])
        if relative == RECEIVER:
            expected_fields['sReceiver:'+OWNER] = 'private static sReceiver:'+OWNER
        assert after['fields'] == expected_fields
        for key in ['owner','super','interfaces','declaration']:
            assert before[key] == after[key]
        selected[after['owner']] = allowed
        diff = ''.join(difflib.unified_diff(originals[relative].decode('utf-8').splitlines(True),path.read_bytes().decode('utf-8').splitlines(True),fromfile='before/'+relative,tofile='candidate/'+relative))
        save(HERE/'diff'/(Path(relative).name+'.diff'),diff)
        report['hosts'].append({'path':relative,'beforeSha256':sha(HERE/'before'/relative),'candidateSha256':sha(path),'changedMethods':sorted(changed),'unselectedMethodsByteIdentical':True})
    collection = {}
    for folder in (PROJECT/'target/decoded').glob('smali*'):
        for path in folder.rglob('*.smali'):
            item = definition(path.read_bytes())
            assert item['owner'] not in collection
            collection[item['owner']] = item
    android = Path(cfg['androidJar'])
    with zipfile.ZipFile(android) as archive:
        for name in archive.namelist():
            if name.endswith('.class'):
                item = contract(archive.read(name))
                collection.setdefault(item['owner'],item)
    for relative in [RECEIVER, ACTIVITY]:
        item = definition((HERE/'candidate'/relative).read_bytes())
        collection[item['owner']] = item
    report['staticChecks'] = check(collection, selected)
    assert not report['staticChecks']['errors'] and not report['staticChecks']['unresolvedInheritedMembers'], report['staticChecks']
    work = PROJECT/'.work/receiver-lifecycle-20261109'
    for name in ['driver','logs','tmp','home']:
        (work/name).mkdir(parents=True,exist_ok=True)
    java = Path(cfg['jdk'])/'bin/java.exe'
    javac = Path(cfg['jdk'])/'bin/javac.exe'
    apktool = PROJECT/cfg['apktoolJar']
    for name,path in [('java',java),('javac',javac),('android',android),('apktool',apktool)]:
        assert sha(path) == TOOL_HASHES[name], name
    env = os.environ.copy()
    for name in ['JAVA_TOOL_OPTIONS','_JAVA_OPTIONS','JDK_JAVA_OPTIONS','CLASSPATH']:
        env.pop(name,None)
    env['JAVA_TOOL_OPTIONS'] = '-Djava.io.tmpdir='+str(work/'tmp')+' -Duser.home='+str(work/'home')+' -XX:-UsePerfData'
    for label,args in [('compile-assembler',[javac,'--release','8','-encoding','UTF-8','-cp',apktool,'-d',work/'driver',SUPPORT/'CandidateAssembler.java']),('assemble-candidate',[java,'-cp',os.pathsep.join(map(str,[apktool,work/'driver'])),'CandidateAssembler',HERE/'candidate',work/'candidate.dex'])]:
        result = subprocess.run(list(map(str,args)),cwd=work,env=env,capture_output=True)
        for stream in ['stdout','stderr']:
            (work/'logs'/(label+'.'+stream+'.txt')).write_bytes(getattr(result,stream))
        report['commands'].append({'label':label,'argv':list(map(str,args)),'exitCode':result.returncode})
        assert result.returncode == 0, label
    assert dex_types(work/'candidate.dex')[0] == set(selected)
    report['assembledDexSha256'] = sha(work/'candidate.dex')
    report['productionUnchanged'] = all((PROJECT/'target/decoded'/p).read_bytes() == data for p,data in originals.items())
    assert report['productionUnchanged']
    report['status'] = 'passed'
    save(HERE/'CHECK.json',json.dumps(report,ensure_ascii=False,indent=2)+'\n')
    print(json.dumps({'status':report['status'],'report':str(HERE/'CHECK.json'),'sha256':sha(HERE/'CHECK.json')}))

if __name__ == '__main__':
    main()
