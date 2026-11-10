"""Actual isolated javac/D8/smali generation. No APK, app, tests or device execution."""
from pathlib import Path
import os,sys,json,hashlib,subprocess,datetime,re,zipfile,shutil
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent; A=B.parents[1]
sys.path.insert(0,str(B/'inputs/scripts'))
from smali_static_checks import definition,check
cfg=json.loads((B/'inputs/patches/sr-position-observer-candidate-20261110-r2/inputs/metadata/local-tools.json').read_text('utf-8'))
J=Path(cfg['jdk']); ANDROID=Path(cfg['androidJar']); D8=Path(cfg['sdk'])/'build-tools'/cfg['buildTools']/'lib/d8.jar'; APK=A/cfg['apktoolJar']
def sha(raw):return hashlib.sha256(raw).hexdigest()
def dump(path,value):path.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def main():
    N=1
    while (B/('build-r%d'%N)).exists():N+=1
    W=B/('build-r%d'%N);W.mkdir()
    for name in ['tmp','home','empty-sourcepath','logs','stub-src','stub-classes','classes','driver','dex']: (W/name).mkdir()
    env=os.environ.copy()
    for name in ['TMP','TEMP','TMPDIR']:env[name]=str(W/'tmp')
    env['PYTHONDONTWRITEBYTECODE']='1'
    sourcefiles=[B/'build.py',B/'make_candidate.py',B/'observation-writer.java.txt',*sorted((B/'candidate').rglob('*.java')),*sorted((B/'candidate').rglob('*.smali'))]
    dump(W/'BUILD-SOURCES.json',[dict(path=p.relative_to(B).as_posix(),bytes=p.stat().st_size,sha256=sha(p.read_bytes())) for p in sourcefiles])
    commands=[]
    def run(label,args):
        args=list(map(str,args));start=datetime.datetime.now(datetime.timezone.utc).isoformat()
        p=subprocess.run(args,cwd=W,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
        out=W/'logs'/f'{len(commands)+1:02d}-{label}.stdout.txt';err=out.with_name(out.name.replace('stdout','stderr'))
        out.write_bytes(p.stdout);err.write_bytes(p.stderr)
        commands.append(dict(label=label,argv=args,cwd=str(W),start=start,end=datetime.datetime.now(datetime.timezone.utc).isoformat(),exit=p.returncode,stdout=out.relative_to(B).as_posix(),stderr=err.relative_to(B).as_posix()))
        dump(W/'COMMANDS.json',commands)
        print(label,'exit',p.returncode,flush=True)
        if p.returncode:raise RuntimeError(p.stderr.decode('utf-8','replace')[:7000])
        return p
    java=[J/'bin/java.exe','-XX:-UsePerfData','-Djava.io.tmpdir='+str(W/'tmp'),'-Duser.home='+str(W/'home')]
    javac=[J/'bin/javac.exe','-J-XX:-UsePerfData','-J-Djava.io.tmpdir='+str(W/'tmp'),'-J-Duser.home='+str(W/'home'),'-encoding','UTF-8','--release','8','-proc:none']
    toolpaths={k:J/('bin/'+k+'.exe') for k in ['java','javac','javap']}
    toolpaths.update(modules=J/'lib/modules',release=J/'release',**{'ct.sym':J/'lib/ct.sym','android':ANDROID,'d8':D8,'apktool':APK,'python':Path(sys.executable)})
    actual={k:dict(path=str(v),bytes=v.stat().st_size,sha256=sha(v.read_bytes())) for k,v in toolpaths.items()}
    ref=(B/'inputs/scripts/regenerate_logging.py').read_text('utf-8')
    for k,v in re.findall(r'"([^"\n]+)": "([0-9a-f]{64})"',ref[ref.index('TOOL_HASHES ='):ref.index('def require')]):assert actual[k]['sha256']==v,k
    dump(W/'TOOLS.json',actual)
    run('java-version',java+['-version']);run('javac-version',[J/'bin/javac.exe','-J-XX:-UsePerfData','-version'])
    # Stubs expose only actual public host members. Never supplied to D8 as program inputs.
    specs=[
      ('android.car.hardware.CarPropertyValue','smali/android/car/hardware/CarPropertyValue.smali',[],[
        ('getPropertyId()I','public int getPropertyId(){return 0;}'),('getAreaId()I','public int getAreaId(){return 0;}'),
        ('getStatus()I','public int getStatus(){return 0;}'),('getTimestamp()J','public long getTimestamp(){return 0;}'),('getValue()Ljava/lang/Object;','public Object getValue(){return null;}')]),
      ('com.hozonauto.bridge.bean.CarMapData','smali_classes2/com/hozonauto/bridge/bean/CarMapData.smali',[
        ('action:Ljava/lang/String;','public String action;'),('activityState:Ljava/lang/String;','public String activityState;'),('viewState:Ljava/lang/String;','public String viewState;'),('canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;','public com.hozonauto.sr.unity.data.CarAdasValue canData;')],[]),
      ('com.hozonauto.bridge.bean.CarSettingData','smali_classes2/com/hozonauto/bridge/bean/CarSettingData.smali',[
        ('action:Ljava/lang/String;','public String action;'),('value:Ljava/lang/String;','public String value;')],[]),
      ('com.hozonauto.sr.unity.data.CarAdasValue','smali_classes3/com/hozonauto/sr/unity/data/CarAdasValue.smali',[
        ('mPropertyId:I','public int mPropertyId;'),('mAreaId:I','public int mAreaId;'),('mStatus:I','public int mStatus;'),('mTimestamp:J','public long mTimestamp;'),('mValue:Ljava/lang/String;','public String mValue;')],[]),
      ('com.hozonauto.multiwindow.roadtest.RoadTestLog','smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestLog.smali',[],[
        ('ssLog(Ljava/lang/String;Ljava/lang/String;)V','public static void ssLog(String tag,String message){}'),('ssDiagnosticCounters()[J','public static long[] ssDiagnosticCounters(){return null;}')])]
    abi=[];stubfiles=[];collection={}
    for cls,rel,fields,methods in specs:
        path=B/'inputs/target/decoded'/rel;d=definition(path.read_bytes());collection[d['owner']]=d
        for member,source in fields:
            assert member in d['fields'] and 'public' in d['fields'][member].split(),member
        for member,source in methods:
            assert member in d['methods'] and 'public' in d['methods'][member]['declaration'].split(),member
            assert ('static' in source.split())==('static' in d['methods'][member]['declaration'].split()),member
        package,name=cls.rsplit('.',1);stub=W/'stub-src'/Path(cls.replace('.','/')+'.java');stub.parent.mkdir(parents=True,exist_ok=True)
        stub.write_text('package '+package+'; public class '+name+' {\n'+'\n'.join(s for _,s in fields+methods)+'\n}\n',encoding='utf-8');stubfiles.append(stub)
        abi.append(dict(host=rel,sha256=sha(path.read_bytes()),className=cls,fields=[f for f,_ in fields],methods=[m for m,_ in methods],stubSha256=sha(stub.read_bytes())))
    dump(W/'HOST-ABI.json',abi)
    run('compile-host-stubs',javac+['-sourcepath',W/'empty-sourcepath','-cp',ANDROID,'-d',W/'stub-classes']+stubfiles)
    sources=sorted((B/'candidate/target/java').rglob('*.java'))
    run('compile-turn-diagnostics',javac+['-sourcepath',W/'empty-sourcepath','-cp',os.pathsep.join(map(str,[ANDROID,W/'stub-classes'])),'-d',W/'classes']+sources)
    classes=sorted((W/'classes').rglob('*.class'));assert classes
    run('d8',java+['-cp',D8,'com.android.tools.r8.D8','--min-api','28','--lib',ANDROID,'--classpath',W/'stub-classes','--output',W/'dex']+classes)
    import zlib,struct
    def verify_dex(path):
        data=path.read_bytes()
        assert hashlib.sha1(data[32:]).digest()==data[12:32],str(path)+' SHA1'
        assert zlib.adler32(data[12:]) & 0xffffffff==struct.unpack_from('<I',data,8)[0],str(path)+' Adler32'
    verify_dex(W/'dex/classes.dex')
    driver=B/'inputs/.tools/app-enhance/scripts/RuntimeDex.java'
    # Preserve the pinned reader exactly. API availability was checked against this jar.
    shutil.copyfile(driver,W/'RuntimeDex.java')
    (W/'Assemble.java').write_text('''import java.io.File;
import brut.androlib.src.SmaliBuilder;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.stream.Collectors;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;
public class Assemble { public static void main(String[] args) throws Exception {
  File root = new File(args[0]);
  SmaliBuilder assembler = new SmaliBuilder(root, 28);
  DexBuilder dex = new DexBuilder(new Opcodes(28, -1));
  List<Path> paths;
  try (java.util.stream.Stream<Path> stream = Files.walk(root.toPath())) {
    paths = stream.filter(p -> p.toString().endsWith(".smali")).sorted().collect(Collectors.toList());
  }
  for (Path path : paths) assembler.buildFile(root.toPath().relativize(path).toString().replace(File.separatorChar, '/'), dex);
  FileDataStore out = new FileDataStore(new File(args[1]));
  try { dex.writeTo(out); } finally { out.raf.close(); }
  System.out.println("assembled_sources=" + paths.size());
} }
''',encoding='utf-8')
    run('javap-assembler',[J/'bin/javap.exe','-J-XX:-UsePerfData','-classpath',APK,'brut.androlib.src.SmaliBuilder','com.android.tools.smali.dexlib2.Opcodes','com.android.tools.smali.dexlib2.writer.builder.DexBuilder','com.android.tools.smali.dexlib2.writer.io.FileDataStore'])
    run('compile-drivers',javac+['-cp',APK,'-d',W/'driver',W/'RuntimeDex.java',W/'Assemble.java'])
    cp=os.pathsep.join(map(str,[W/'driver',APK]))
    run('disassemble-generated',java+['-cp',cp,'RuntimeDex',W/'dex/classes.dex',W/'generated'])
    generated=sorted((W/'generated').rglob('*.smali'))
    assert all(p.name.startswith(('TurnDiagnostics','SrSurfacePositionDiagnostics','SrRoutingDiagnostics')) for p in generated)
    expected={'L'+p.relative_to(W/'classes').as_posix()[:-6]+';' for p in classes}
    observed={definition(p.read_bytes())['owner'] for p in generated}
    assert expected==observed,(expected-observed,observed-expected)
    combined=W/'combined';combined.mkdir()
    for path in generated:
        dst=combined/'generated'/path.relative_to(W/'generated');dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(path,dst)
    hosts=sorted((B/'candidate/target/decoded').rglob('*.smali'))
    for path in hosts:
        dst=combined/'hosts'/path.relative_to(B/'candidate/target/decoded');dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(path,dst)
    run('assemble-combined',java+['-cp',cp,'Assemble',combined,W/'combined.dex'])
    verify_dex(W/'combined.dex')
    run('disassemble-combined',java+['-cp',cp,'RuntimeDex',W/'combined.dex',W/'roundtrip'])
    run('assemble-roundtrip',java+['-cp',cp,'Assemble',W/'roundtrip',W/'roundtrip.dex'])
    verify_dex(W/'roundtrip.dex')
    run('disassemble-roundtrip',java+['-cp',cp,'RuntimeDex',W/'roundtrip.dex',W/'roundtrip2'])
    one={p.relative_to(W/'roundtrip').as_posix():p.read_bytes() for p in (W/'roundtrip').rglob('*.smali')}
    two={p.relative_to(W/'roundtrip2').as_posix():p.read_bytes() for p in (W/'roundtrip2').rglob('*.smali')}
    assert one==two,'roundtrip text changed'
    expectedCombined=observed|{definition(p.read_bytes())['owner'] for p in hosts}
    assert {definition(raw)['owner'] for raw in one.values()}==expectedCombined,'assembly class closure differs'
    for input_path in (B/'inputs/target/decoded').rglob('*.smali'):
        d=definition(input_path.read_bytes());collection[d['owner']]=d
    checkset=set()
    for p in sorted(combined.rglob('*.smali')):
        d=definition(p.read_bytes());collection[d['owner']]=d;checkset.add(d['owner'])
    result=check(collection,{owner:None for owner in checkset})
    dump(W/'STATIC.json',result);assert not result['errors'],result['errors'][:12]
    dump(W/'RESULT.json',dict(status='PASS',classes=len(classes),generatedClasses=len(generated),hostClasses=len(hosts),roundtripClasses=len(one),roundtripEqual=True,hostStubsNotPackaged=True,unitTestsRun=False,deviceRun=False,apkProduced=False,reader='apktool2.12.1 new Opcodes(28,-1) BaksmaliOptions default one thread',runtimeDexSourceUnchanged=sha(driver.read_bytes())==sha((W/'RuntimeDex.java').read_bytes()),staticCounts=result['counts'],unresolved=len(result['unresolvedInheritedMembers'])))
    print(json.dumps(dict(status='PASS',build=W.name,classes=len(one))),flush=True)
if __name__=='__main__':main()
