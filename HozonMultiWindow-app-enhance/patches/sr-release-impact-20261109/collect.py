"""Read-only authorized car1 logs, preserving raw bytes locally. No screenshot or device writes."""
from pathlib import Path
import subprocess, json, hashlib, datetime
HERE=Path(__file__).resolve().parent
OUT=HERE/'raw'
OUT.mkdir(exist_ok=False)
ADB='C:/Users/W/AppData/Local/Android/Sdk/platform-tools/adb.exe'
SERIAL='10.66.40.10:35555'
BASE='/storage/emulated/0/Download/zq-log/Mutwindown'
commands=[]
def run(name,args,timeout=45):
    command=[ADB,'-s',SERIAL,*args]
    result=subprocess.run(command,capture_output=True,timeout=timeout)
    (OUT/(name+'.stdout')).write_bytes(result.stdout)
    (OUT/(name+'.stderr')).write_bytes(result.stderr)
    commands.append(dict(name=name,command=command,exitCode=result.returncode))
    (HERE/'COMMANDS.json').write_text(json.dumps(commands,indent=2)+'\n',encoding='utf-8')
    assert result.returncode==0,name
    return result.stdout.decode('utf-8',errors='replace').strip()
run('mounted-apk',['shell','sha256sum','/system/priv-app/HozonMultiWindow/HozonMultiWindow.apk'])
pid=run('pid-before',['shell','pidof','com.hozonauto.multiwindow'])
run('device-time',['shell','date','+%Y-%m-%dT%H:%M:%S%z'])
listing=run('inventory-before',['shell',f'for f in {BASE}/nav-collection/navcollect-*.jsonl {BASE}/mutwindown-*.log; do if [ -f "$f" ]; then stat -c "%s|%Y|%n" "$f"; fi; done'])
files=[];budget=0
for line in listing.splitlines():
    size,mtime,remote=line.split('|',2);size=int(size)
    assert remote.startswith(BASE+'/') and '..' not in remote and size<=10000000
    budget+=size
    assert budget<=75000000 and len(files)<7
    destination=OUT/Path(remote).name
    run('pull-'+destination.name,['pull',remote,str(destination)],60)
    data=destination.read_bytes()
    files.append(dict(remote=remote,listedBytes=size,mtime=int(mtime),localBytes=len(data),sha256=hashlib.sha256(data).hexdigest(),path=str(destination.relative_to(HERE)),liveFileMayGrow=True))
run('pid-after',['shell','pidof','com.hozonauto.multiwindow'])
run('target-logcat',['shell',f'logcat -d -t 4000 --pid={pid} -v threadtime'],45)
(HERE/'COLLECTION.json').write_text(json.dumps(dict(status='read-only-existing-logs-collected',serial=SERIAL,files=files,budgetBytes=75000000,deviceWrites=False,screenCaptured=False),ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(files=len(files),bytes=sum(x['localBytes'] for x in files),pid=pid)))
