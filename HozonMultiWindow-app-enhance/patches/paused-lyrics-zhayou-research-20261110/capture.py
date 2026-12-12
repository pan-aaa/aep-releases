from pathlib import Path
import subprocess, json, hashlib, datetime

ROOT=Path(__file__).resolve().parent
RAW=ROOT/'.local'
RAW.mkdir(exist_ok=True)
ADB=r'C:/Users/W/AppData/Local/Android/Sdk/platform-tools/adb.exe'
SERIAL='10.66.40.10:35555'
commands=[]

def run(name,args,timeout=30):
    start=datetime.datetime.now().astimezone().isoformat()
    try:
        p=subprocess.run([ADB,'-s',SERIAL]+args,capture_output=True,timeout=timeout)
        data=p.stdout+p.stderr
        (RAW/(name+'.txt')).write_bytes(data)
        item={'name':name,'args':args,'started':start,'exit':p.returncode,'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()}
    except subprocess.TimeoutExpired as e:
        data=(e.stdout or b'')+(e.stderr or b'')
        (RAW/(name+'.txt')).write_bytes(data)
        item={'name':name,'args':args,'started':start,'exit':'TIMEOUT','bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()}
    commands.append(item)
    (ROOT/'DEVICE-COMMANDS.json').write_text(json.dumps(commands,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(item,ensure_ascii=False),flush=True)

run('state',['get-state'])
run('packages',['shell','pm','list','packages','-f','--user','0'])
run('media-session',['shell','dumpsys','media_session'])
run('host-package',['shell','dumpsys','package','com.hozonauto.multiwindow'])
run('host-path',['shell','pm','path','com.hozonauto.multiwindow'])
run('lyrics-logcat',['logcat','-d','-t','5000','-v','threadtime','LyricDiagnostics:V','McLyricEngine:V','OfflineMusicDiagnostics:V','MediaSessionService:I','MediaStatusManager:V','DockCardMediaHolder:V','*:S'])
