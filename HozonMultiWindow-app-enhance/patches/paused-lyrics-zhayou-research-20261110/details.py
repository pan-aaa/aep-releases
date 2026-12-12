from pathlib import Path
import subprocess,json,hashlib,datetime,zipfile,shutil,re
ROOT=Path(__file__).resolve().parent
APP=ROOT.parents[1]
RAW=ROOT/'.local'
ADB=r'C:/Users/W/AppData/Local/Android/Sdk/platform-tools/adb.exe'
AAPT=r'C:/Users/W/AppData/Local/Android/Sdk/build-tools/36.1.0/aapt2.exe'
JAVA=r'C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin/java.exe'
JAR=APP/'patches/strict-source-next-20261109/input/prior/input/v215/tools/apktool-2.12.1.jar'
commands=[]
inputs=[]
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def run(name,args,timeout=40):
    p=subprocess.run(list(map(str,args)),capture_output=True,timeout=timeout)
    out=RAW/(name+'.txt');out.write_bytes(p.stdout+p.stderr)
    item={'name':name,'args':list(map(str,args)),'exit':p.returncode,'bytes':out.stat().st_size,'sha256':sha(out),'at':datetime.datetime.now().astimezone().isoformat()}
    commands.append(item)
    (ROOT/'DETAIL-COMMANDS.json').write_text(json.dumps(commands,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps({k:v for k,v in item.items() if k!='args'},ensure_ascii=False),flush=True)
    return p.stdout.decode('utf-8','replace'),p.returncode
def adb(name,*args): return run(name,[ADB,'-s','10.66.40.10:35555',*args])
def snapshot(p):
    rel=p.relative_to(APP); dst=ROOT/'inputs'/rel
    dst.parent.mkdir(parents=True,exist_ok=True); shutil.copyfile(p,dst)
    row={'path':str(p),'snapshot':dst.relative_to(ROOT).as_posix(),'bytes':p.stat().st_size,'sha256':sha(p)}
    assert sha(dst)==row['sha256'];inputs.append(row)

for folder,patterns in [('target/java/com/hozonauto/netahome/dockcard/media',['*.java','sources/*.java']),('target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media',['MediaManager*.smali','MediaStatusManager*.smali','DockCardMediaHolder.smali'])]:
    for pattern in patterns:
        for p in sorted((APP/folder).glob(pattern)): snapshot(p)
for p in [APP/'patches/v215-final-mainline-reception-20261109/RECEPTION.json',APP/'patches/v216-health-release-20261110-r1/RELEASE-RECEIPT.json',APP/'patches/v216-health-release-20261110-r1/DELIVERY.md']:
    snapshot(p)
(ROOT/'INPUTS.json').write_text(json.dumps(inputs,ensure_ascii=False,indent=2),encoding='utf-8')
adb('host-sha','shell','sha256sum','/system/priv-app/HozonMultiWindow/HozonMultiWindow.apk')
adb('uptime','shell','cat','/proc/uptime')
for pkg in ['io.neta.music','com.mytv.mymusic']:
    adb(pkg+'-package','shell','dumpsys','package',pkg)
    text,code=adb(pkg+'-path','shell','pm','path',pkg)
    paths=[x.removeprefix('package:').strip() for x in text.splitlines() if x.startswith('package:')]
    if code==0 and len(paths)==1:
        remote=paths[0]
        adb(pkg+'-sha','shell','sha256sum',remote)
        dest=RAW/(pkg+'.apk')
        if not dest.exists(): adb(pkg+'-pull','pull',remote,str(dest))
        if dest.exists():
            run(pkg+'-badging',[AAPT,'dump','badging',dest])
            run(pkg+'-manifest',[AAPT,'dump','xmltree',dest,'--file','AndroidManifest.xml'])
            print('APK',pkg,sha(dest),flush=True)
            inputs.append({'path':'device:'+remote,'local':str(dest.relative_to(ROOT)),'sha256':sha(dest),'bytes':dest.stat().st_size})
adb('log-dir','shell','ls','-l','/storage/emulated/0/Download/zq-log/Mutwindown')
with zipfile.ZipFile(JAR) as z:
    print('JAR_MAIN',[n for n in z.namelist() if 'baksmali' in n and n.endswith('/Main.class')],flush=True)
for version,filename in [('v215','multiwindow-05.33.33-20261109-165052822.apk'),('v216','multiwindow-05.33.33-20261110-104404634.apk'),('v213','multiwindow-05.33.33-20261109-114613430.apk')]:
    p=APP/'out'/filename
    row={'version':version,'path':str(p),'bytes':p.stat().st_size,'sha256':sha(p),'dex':{}}
    dest=RAW/version;dest.mkdir(exist_ok=True)
    with zipfile.ZipFile(p) as z:
        for name in z.namelist():
            if re.fullmatch(r'classes\d*\.dex',name):
                data=z.read(name);(dest/name).write_bytes(data);row['dex'][name]=hashlib.sha256(data).hexdigest()
    inputs.append(row)
    print(json.dumps(row),flush=True)
(ROOT/'INPUTS.json').write_text(json.dumps(inputs,ensure_ascii=False,indent=2),encoding='utf-8')
