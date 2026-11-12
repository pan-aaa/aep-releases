"""Verify the two diagnostic exception boundaries from generated smali, then SDK/API28 roundtrip."""
from pathlib import Path
import hashlib
import json
import re
import subprocess
import sys

P=Path(__file__).resolve().parent
R=P.parent.parent
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
gp=R/'.work/feature-generation-tziloyle/report.json'
assert sha(gp)=='11d318489cc30e311188a1ed7d30d4d327727b5c520559f494ea9d7191c9bda1'
generation=json.loads(gp.read_bytes())
generated={row['class']:R/row['generatedPath'] for row in generation['generated']}
observations=[]
for owner,target,expected in [
    ('HistoricalLyricsClient','Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->record(',2),
    ('SearchCandidateDiagnostics','Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->captureFailure()',1),
]:
    path=generated['Lcom/hozonauto/netahome/dockcard/media/'+owner+';']
    assert sha(path)==next(row['sha256'] for row in generation['generated'] if row['class'].endswith('/'+owner+';'))
    source=path.read_text(encoding='utf-8')
    total=0
    for block in re.finditer(r'(?ms)^\.method .*?^\.end method',source):
        method=block[0]
        if target not in method:continue
        lines=method.splitlines()
        labels={m[1]:i for i,line in enumerate(lines) if (m:=re.fullmatch(r'\s*(:\w+)\s*',line))}
        ranges=[]
        for line in lines:
            m=re.fullmatch(r'\s*(?:\.catch Ljava/lang/Throwable;|\.catchall) \{(:\w+) \.\. (:\w+)\} (:\w+)\s*',line)
            if m:ranges.append((labels[m[1]],labels[m[2]],m[3]))
        for i,line in enumerate(lines):
            if target not in line or not line.strip().startswith('invoke-'):continue
            covered=[handler for start,end,handler in ranges if start<i<end]
            assert covered,(owner,lines[0],i+1)
            total+=1
            observations.append(dict(owner=owner,method=lines[0],generatedPath=path.relative_to(R).as_posix(),
                line=source.count('\n',0,block.start())+i+1,protectedByThrowable=covered))
    assert total==expected,(owner,total)
with (P/'EXCEPTION-BOUNDARIES.json').open('x',encoding='utf-8',newline='\n') as stream:
    json.dump(dict(status='passed-static-try-range-coverage',calls=observations,runtimeVerified=False),stream,indent=2);stream.write('\n')
original=R/'patches/media-candidate-fusion-preflight-20261112-r2/validate_combined.py'
source=original.read_text(encoding='utf-8')
start=source.index('    candidates=[]\n');end=source.index('    definitions={};hostInputs={}\n',start)
replacement="""    gp=R/'.work/feature-generation-tziloyle/report.json'
    assert sha(gp)=='11d318489cc30e311188a1ed7d30d4d327727b5c520559f494ea9d7191c9bda1'
    generation=json.loads(gp.read_bytes())
    assert generation['status']=='passed' and not generation['installed']
    assert generation['inputsUnchanged'] and not generation['stubInDex']
    assert all(sha(R/row['path'])==row['sha256'] for row in generation['sources'])
    assert sha(R/generation['configuration']['path'])==generation['configuration']['sha256']
    selected={row['class']:R/row['generatedPath'] for row in generation['generated']}
    hostOwners=set()
"""
source=source[:start]+replacement+source[end:]
path=P/'validate_abi.py'
with path.open('x',encoding='utf-8',newline='\n') as stream:stream.write(source)
result=subprocess.run([sys.executable,'-X','utf8','-B',str(path)],cwd=R,capture_output=True,timeout=360)
(P/'abi.stdout.txt').write_bytes(result.stdout);(P/'abi.stderr.txt').write_bytes(result.stderr)
print(result.stdout.decode('utf-8',errors='replace'),end='');assert result.returncode==0
