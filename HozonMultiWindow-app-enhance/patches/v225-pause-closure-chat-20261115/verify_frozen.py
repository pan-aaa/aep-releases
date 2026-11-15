"""Read-only verification of the complete frozen candidate directory."""
from pathlib import Path
import argparse
import hashlib
import json

P=Path(__file__).resolve().parent

def digest(path):
    data=path.read_bytes()
    return dict(bytes=len(data),sha256=hashlib.sha256(data).hexdigest())

args=argparse.ArgumentParser(description=__doc__)
args.add_argument('--production',action='store_true',help='Also require current production inputs to equal original baseline.')
options=args.parse_args()
seal=json.loads((P/'FROZEN-SEAL.json').read_bytes())
manifest=P/'FROZEN-MANIFEST.json'
assert digest(manifest)==seal['manifest'], 'manifest_drift'
expected=json.loads(manifest.read_bytes())['files']
actual={path.relative_to(P).as_posix():digest(path) for path in P.rglob('*')
        if path.is_file() and path.name not in ['FROZEN-MANIFEST.json','FROZEN-SEAL.json']}
assert actual==expected, 'frozen_file_set_or_content_drift'
if options.production:
    baseline=json.loads((P/'CANDIDATE-BASELINE.json').read_bytes())
    assert all(digest(P.parent.parent/name)==pin for name,pin in baseline.items()), 'production_input_drift'
print(json.dumps(dict(status='frozen_verified',files=len(actual),
    manifestSha256=seal['manifest']['sha256'],sealSha256=digest(P/'FROZEN-SEAL.json')['sha256'],
    productionBaselineChecked=options.production,runtimeVerified=False)))
