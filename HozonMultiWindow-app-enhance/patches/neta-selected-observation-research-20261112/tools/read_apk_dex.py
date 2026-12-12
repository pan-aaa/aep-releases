"""Run existing DEX disassembler only; no compilation, installation or app execution."""
from pathlib import Path
import subprocess,json,hashlib
ROOT=Path(__file__).resolve().parents[1]
JAVA=Path('C:/Program Files/Microsoft/jdk-17.0.18.8-hotspot/bin/java.exe')
JAR=ROOT.parents[1]/'.tools/apktool/apktool-2.12.1.jar'
receipts=[]
for kind in ('oem','zhayou'):
    for dex in sorted((ROOT/f'inputs/{kind}-dex').glob('*.dex')):
        out=ROOT/f'evidence/{kind}-smali/{dex.stem}'
        cmd=[str(JAVA),'-cp',str(ROOT/'inputs/tools')+';'+str(JAR),'RuntimeDex',str(dex),str(out)]
        run=subprocess.run(cmd,capture_output=True,text=True,encoding='utf-8',errors='replace')
        record={'cmd':cmd,'returncode':run.returncode,'stdout':run.stdout,'stderr':run.stderr,
                'dex_sha256':hashlib.sha256(dex.read_bytes()).hexdigest(),'output':out.relative_to(ROOT).as_posix()}
        receipts.append(record)
        print(kind,dex.name,run.returncode,run.stdout.strip(),flush=True)
        (ROOT/'evidence/DEX-READ-COMMANDS.json').write_text(json.dumps(receipts,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
        if run.returncode: raise SystemExit(run.returncode)
