"""Produce reviewed binary resource hashes before freezing the one final release input."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess,sys,tempfile,zipfile
HERE=Path(__file__).resolve().parent;PROJECT=HERE.parents[1]
sys.path.insert(0,str(PROJECT/'scripts'))
from release_contract import require,sha
cfg=json.loads((PROJECT/'metadata/local-tools.json').read_text(encoding='utf-8'))
require(Path(sys.executable).resolve()==Path(cfg['python']).resolve(),'Pinned Python')
work=Path(tempfile.mkdtemp(prefix='resource-link-',dir=PROJECT/'.work'))
for name in ['input','driver','logs','tmp','home','framework']:(work/name).mkdir()
watched={}
for path in sorted((PROJECT/'target/decoded/res').rglob('*')):
    if path.is_file():
        relative=path.relative_to(PROJECT/'target/decoded');dest=work/'input'/relative
        dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(path,dest);watched[str(path)]=sha(path)
for name in ['AndroidManifest.xml','apktool.yml']:
    source=PROJECT/'target/decoded'/name;shutil.copyfile(source,work/'input'/name);watched[str(source)]=sha(source)
env=os.environ.copy()
for name in ['JAVA_TOOL_OPTIONS','_JAVA_OPTIONS','JDK_JAVA_OPTIONS','CLASSPATH']:env.pop(name,None)
env.update({'JAVA_TOOL_OPTIONS':'-Djava.io.tmpdir='+str(work/'tmp')+' -Duser.home='+str(work/'home')+' -XX:-UsePerfData',
            'TMP':str(work/'tmp'),'TEMP':str(work/'tmp')})
jdk=Path(cfg['jdk'])/'bin';jar=PROJECT/cfg['apktoolJar']
report={'status':'failed','work':str(work),'inputs':watched,'commands':[],'fullApkBuilt':False}
def run(label,args):
    argv=list(map(str,args));result=subprocess.run(argv,cwd=work,env=env,capture_output=True)
    (work/'logs'/(label+'.stdout.txt')).write_bytes(result.stdout);(work/'logs'/(label+'.stderr.txt')).write_bytes(result.stderr)
    report['commands'].append({'label':label,'argv':argv,'exitCode':result.returncode})
    require(result.returncode==0,label+' failed; '+str(work/'logs'))
try:
    run('compile-resource-driver',[jdk/'javac.exe','--release','8','-encoding','UTF-8','-proc:none','-cp',jar,'-d',work/'driver',HERE/'ResourcePreview.java'])
    run('link-resources',[jdk/'java.exe','-cp',os.pathsep.join(map(str,[jar,work/'driver'])),'ResourcePreview',work/'input',work/'linked',work/'framework'])
    previous=PROJECT/'out/multiwindow-05.33.33-20261107-132746239.apk'
    with zipfile.ZipFile(previous) as archive:
        changes=[]
        for p in sorted((work/'linked').rglob('*')):
            if not p.is_file():continue
            name=p.relative_to(work/'linked').as_posix()
            before=hashlib.sha256(archive.read(name)).hexdigest() if name in archive.namelist() else None
            after=sha(p)
            if before!=after:changes.append({'path':name,'beforeSha256':before,'afterSha256':after})
    # No values/IDs were added: only these compiled layouts change. The linked
    # resource table and Manifest must remain byte-identical to the prior APK.
    expected={'res/layout/dock_card_item_media.xml','res/layout/dock_card_media_cover_or_lyric.xml'}
    require({i['path'] for i in changes}==expected,'Resource link changed unexpected entries: '+str(changes))
    require(all(sha(Path(p))==s for p,s in watched.items()),'Resources changed during preview')
    report.update({'status':'passed','allowedArchiveChanges':changes,'inputsUnchanged':True})
finally:
    path=work/'report.json';path.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    (HERE/'resource-verification.json').write_text(json.dumps({'status':report['status'],'report':str(path),'sha256':sha(path)},indent=2)+'\n',encoding='utf-8')
    print(json.dumps({'status':report['status'],'report':str(path),'changes':report.get('allowedArchiveChanges')},ensure_ascii=False))
