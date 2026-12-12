"""Static audit-tool compile and existing isolated DEX check; no app execution."""
from pathlib import Path
import subprocess,json,os
P=Path(__file__).resolve().parent;R=P.parents[1]
cfg=json.loads((R/'metadata/local-tools.json').read_bytes())
W=P/'generation/audit-tool-precheck2';W.mkdir(exist_ok=False)
jar=R/cfg['apktoolJar'];jdk=Path(cfg['jdk'])/'bin'
commands=[ [str(jdk/'javac.exe'),'--release','8','-encoding','UTF-8','-proc:none','-cp',str(jar),'-d',str(W),str(P/'HostHandlerAudit.java')],
 [str(jdk/'java.exe'),'-Xmx128m','-cp',str(jar)+os.pathsep+str(W),'HostHandlerAudit',str(P/'generation/validation-r2-elevated2/candidate.dex')]]
rows=[]
for i,cmd in enumerate(commands):
    run=subprocess.run(cmd,capture_output=True,creationflags=subprocess.CREATE_NO_WINDOW)
    (W/(str(i)+'.stdout.txt')).write_bytes(run.stdout);(W/(str(i)+'.stderr.txt')).write_bytes(run.stderr)
    rows.append(dict(argv=cmd,exitCode=run.returncode))
    (W/'REPORT.json').write_text(json.dumps(rows,indent=2)+'\n')
    print(json.dumps(dict(command=i,exitCode=run.returncode)),flush=True)
    assert run.returncode==0
