"""Read only: check SR method preimages against sealed follower+cover inputs."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
A = P.parents[1]
sys.path.insert(0, str(A / 'scripts'))
from smali_static_checks import definition

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def load(path):
    return json.loads(path.read_bytes())

sr = A / 'patches/v216-sr-display-isolated-20261110'
cover = A / 'patches/v216-health-follow-cover-isolated-20261110'
assert digest(sr/'SHA256.json') == '1a00bff4cbfa3c76379c3a4d27080ce48a44bb45e69435179cb5ceb22e997078'
assert digest(cover/'SHA256.json') == 'fddd1beca322edad9bb8a721217d16cb5774c1ea7e095723c218920c7e3a84be'
app = load(sr/'APPLICATION.json')
rows = []
for host in app['hosts']:
    target = cover/'candidate/project'/host['path']
    assert digest(target) == host['beforeSha256'], host['path']
    methods = definition(target.read_bytes())['methods']
    for method in host['existingMethods']:
        assert method['signature'] in methods
        assert method['preimageMatched'] is True
    for method in host['addedMethods']:
        signature = method if isinstance(method, str) else method['signature']
        assert signature not in methods, signature
    rows.append(dict(path=host['path'],sha256=digest(target),
                     existingMethods=len(host['existingMethods']),
                     addedMethods=len(host['addedMethods']),
                     completeHostPreimageEqual=True))
sr_config = load(sr/'candidate/project/metadata/feature-generation.json')
cover_config = load(cover/'candidate/project/metadata/feature-generation.json')
result = dict(status='passed-readonly-sr-on-follower-cover-host-preflight',
              hosts=rows,existingMethods=sum(x['existingMethods'] for x in rows),
              addedMethods=sum(x['addedMethods'] for x in rows),
              srApplicationSha256=digest(sr/'APPLICATION.json'),
              coverApplicationSha256=digest(cover/'APPLICATION.json'),
              configurationRequiresSemanticMerge=sr_config != cover_config,
              checksDoNotProveCumulativeCompilation=True,
              productionWrites=False,runtimeVerified=False,pixelVerified=False)
output = P/'SR-ON-FOLLOW-COVER-PREFLIGHT.json'
assert not output.exists(), 'Preserve existing receipt'
output.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status=result['status'],hosts=len(rows),existingMethods=result['existingMethods'],addedMethods=result['addedMethods'])))
