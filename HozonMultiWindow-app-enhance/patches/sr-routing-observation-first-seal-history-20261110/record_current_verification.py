"""Run the accepted verifier read-only and save its actual new output only here."""
from pathlib import Path
import subprocess,sys,json
sys.dont_write_bytecode=True
B=Path(__file__).resolve().parent;S=B.parent/'sr-routing-observation-next-20261110'
args=[sys.executable,'-X','utf8','-B',str(S/'verify_delivery.py'),'--manifest-sha256','3fa96c5be0fa45423bdff7493536f9fd97003a9f173e25cad676eeaed5730849']
r=subprocess.run(args,cwd=B,capture_output=True)
(B/'current-accepted-r2-verification.stdout.txt').write_bytes(r.stdout)
(B/'current-accepted-r2-verification.stderr.txt').write_bytes(r.stderr)
(B/'current-accepted-r2-verification-command.json').write_text(json.dumps(dict(argv=args,exitCode=r.returncode,
 stdout='current-accepted-r2-verification.stdout.txt',stderr='current-accepted-r2-verification.stderr.txt',
 candidateWrites=False,scope='read-only verification of the unchanged accepted candidate'),indent=2)+'\n',encoding='utf-8')
assert r.returncode==0,r.stderr.decode('utf-8','replace')
print(r.stdout.decode('utf-8'),end='')
