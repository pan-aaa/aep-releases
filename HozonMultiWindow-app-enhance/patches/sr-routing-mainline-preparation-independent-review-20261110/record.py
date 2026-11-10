"""Record actual read-only Python invocations within this review directory."""
from pathlib import Path
import datetime
import hashlib
import json
import subprocess
import sys

HERE=Path(__file__).resolve().parent
label=sys.argv[1]
assert label and '/' not in label and '\\' not in label and label not in {'.','..'}
folder=HERE/'commands'/label
folder.mkdir(parents=True,exist_ok=False)
argv=['E:/WorkBuddy/resources/vendor/python/python.exe','-X','utf8','-B',*sys.argv[2:]]
row=dict(argv=argv,cwd=str(HERE),startedAt=datetime.datetime.now(datetime.timezone.utc).isoformat())
result=subprocess.run(argv,cwd=HERE,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
row.update(endedAt=datetime.datetime.now(datetime.timezone.utc).isoformat(),exitCode=result.returncode)
for name in ['stdout','stderr']:
    raw=getattr(result,name);path=folder/(name+'.txt');path.write_bytes(raw)
    row[name]=dict(path=path.relative_to(HERE).as_posix(),bytes=len(raw),sha256=hashlib.sha256(raw).hexdigest())
(folder/'COMMAND.json').write_text(json.dumps(row,indent=2)+'\n',encoding='utf-8')
print(json.dumps(row))
print(result.stdout.decode('utf-8','replace'))
print(result.stderr.decode('utf-8','replace'))
sys.exit(result.returncode)
