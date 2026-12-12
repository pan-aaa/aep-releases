"""Run the existing verifier with explicit tool environment and isolated scratch."""
import hashlib
import json
import os
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[3] / 'HozonMultiWindow-app-enhance'
tools = json.loads((PROJECT / 'metadata/local-tools.json').read_text(encoding='utf-8'))
jdk = Path(tools['jdk']) / 'bin'
env = dict(os.environ, AEP_JAVAC=str(jdk / 'javac.exe'), AEP_JAVA=str(jdk / 'java.exe'),
           JAVA_TOOL_OPTIONS='-Dfile.encoding=UTF-8', PYTHONUTF8='1', PYTHONDONTWRITEBYTECODE='1')
scratch = HERE / 'verify-scratch'
scratch.mkdir(exist_ok=True)
aep = PROJECT / 'out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1110-1044.aep'
command = [tools['python'], '-X', 'utf8', '-B', str(PROJECT / '.tools/app-enhance/scripts/aep.py'),
           'verify', str(aep), '--mode', 'structure', '--include-header', '--work-dir', str(scratch)]
p = subprocess.run(command, cwd=PROJECT, env=env, capture_output=True, text=True,
                   encoding='utf-8', errors='replace', timeout=120)
(HERE / 'AEP-STRUCTURE-r2.stdout.json').write_text(p.stdout, encoding='utf-8')
(HERE / 'AEP-STRUCTURE-r2.stderr.txt').write_text(p.stderr, encoding='utf-8')
result = {'command': command, 'exitCode': p.returncode, 'explicitJdk': str(jdk),
          'scratch': str(scratch), 'bytes': aep.stat().st_size,
          'sha256': hashlib.file_digest(aep.open('rb'), 'sha256').hexdigest(),
          'reasonForRetry': 'First invocation lacked AEP_JAVAC; existing Crypto class requires AEP_JAVAC and AEP_JAVA.',
          'productionToolChanged': False, 'aepRebuilt': False, 'binaryUploaded': False}
assert result['bytes'] == 207247588
assert result['sha256'] == '755936ce629ef7049a2686445f83de1ca15126ae34ed5aa01081d3469d2e300a'
if p.returncode == 0:
    result['verifiedResult'] = json.loads(p.stdout)
(HERE / 'AEP-PREUPLOAD-r2-CHECK.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'exitCode': p.returncode, 'bytes': result['bytes'], 'sha256': result['sha256']}))
raise SystemExit(p.returncode)
