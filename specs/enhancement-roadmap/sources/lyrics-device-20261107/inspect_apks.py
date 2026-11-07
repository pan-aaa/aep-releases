from pathlib import Path
import json, subprocess, zipfile, hashlib, re, os, sys
root=Path(__file__).resolve().parent
project=root.parent.parent
jdk=Path(r'C:\Program Files\Microsoft\jdk-17.0.18.8-hotspot\bin')
jar=project/'.tools/apktool/apktool-2.12.1.jar'
aapt=Path(r'C:\Users\W\AppData\Local\Android\Sdk\build-tools\36.1.0\aapt.exe')
for pkg in sys.argv[1:]:
    folder=root/pkg
    apk=folder/'base.apk'
    with zipfile.ZipFile(apk) as z:
        dexes=sorted(n for n in z.namelist() if re.fullmatch(r'classes\d*\.dex', n))
        for n in dexes:
            (folder/n).write_bytes(z.read(n))
    for label,command in [('manifest',[str(aapt),'dump','xmltree',str(apk),'AndroidManifest.xml']),('badging',[str(aapt),'dump','badging',str(apk)])]:
        r=subprocess.run(command,capture_output=True,timeout=60)
        (folder/(label+'.txt')).write_bytes(r.stdout)
        (folder/(label+'.stderr')).write_bytes(r.stderr)
        if r.returncode: raise RuntimeError(label)
    report={'package':pkg,'apkSha256':hashlib.file_digest(apk.open('rb'),'sha256').hexdigest(),'apkSize':apk.stat().st_size,'dexes':[]}
    for n in dexes:
        output=folder/'smali'/n[:-4]
        previous=folder/(n+'.inspection.txt')
        if previous.exists() and re.fullmatch(r'classes=\d+ selected=\d+\s*',previous.read_text(encoding='utf-8')):
            report['dexes'].append({'name':n,'sha256':hashlib.file_digest((folder/n).open('rb'),'sha256').hexdigest(),'result':previous.read_text(encoding='utf-8').strip()})
            continue
        cmd=[str(jdk/'java.exe'),'-XX:-UsePerfData','-Dfile.encoding=UTF-8','-cp',str(root/'driver')+os.pathsep+str(jar),'InspectMediaDex',str(folder/n),str(output)]
        r=subprocess.run(cmd,capture_output=True,timeout=180)
        (folder/(n+'.inspection.txt')).write_bytes(r.stdout+r.stderr)
        if r.returncode: raise RuntimeError(n+' '+r.stderr.decode('utf-8','replace'))
        report['dexes'].append({'name':n,'sha256':hashlib.file_digest((folder/n).open('rb'),'sha256').hexdigest(),'result':r.stdout.decode('utf-8','replace').strip()})
        print(pkg,n,r.stdout.decode('utf-8','replace').strip(),flush=True)
    (folder/'inspection.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8',newline='\n')
