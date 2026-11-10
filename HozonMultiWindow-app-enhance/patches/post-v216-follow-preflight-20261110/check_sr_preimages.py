"""Read current integration seams; never apply the reviewed candidate."""
from pathlib import Path
import datetime
import hashlib
import json
import re

HERE = Path(__file__).resolve().parent
APP = HERE.parents[1]
CANDIDATE = APP / 'patches/sr-java-display-lifecycle-candidate-20261110'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def method(text, signature):
    found = re.findall(r'^\.method [^\n]*' + re.escape(signature)
                       + r'\n.*?^\.end method\n', text, re.M | re.S)
    assert len(found) == 1, (signature, len(found))
    return found[0]


plan = json.loads((CANDIDATE / 'INTEGRATION.json').read_text('utf-8'))
manifest_raw = (CANDIDATE / 'SHA256.json').read_bytes()
seal = json.loads((CANDIDATE / 'SEAL-RECEIPT.json').read_text('utf-8'))
assert hashlib.sha256(manifest_raw).hexdigest() == seal['manifestSha256']
manifest = {row['path']: row for row in json.loads(manifest_raw)['files']}
rows = []
for host in plan['hosts']:
    relative = host['destination']
    before = CANDIDATE / 'inputs' / relative
    after = CANDIDATE / host['path']
    current = APP / relative
    for path in [before, after]:
        row = manifest[path.relative_to(CANDIDATE).as_posix()]
        assert digest(path) == row['sha256']
    old_text = before.read_text('utf-8')
    new_text = after.read_text('utf-8')
    live_text = current.read_text('utf-8')
    unchanged = [sig for sig in host['existingMethods']
                 if method(old_text, sig) == method(live_text, sig)]
    added_absent = all(not re.search(r'^\.method [^\n]*' + re.escape(sig)
                                    + r'\n', live_text, re.M)
                       for sig in host['addedMethods'])
    fields_absent = all(not re.search(r'^\.field [^\n]*\b' + re.escape(field)
                                     + r'(?:\s|$)', live_text, re.M)
                        for field in host['addedFields'])
    rows.append(dict(path=relative, currentSha256=digest(current),
                     originalSha256=digest(before), candidateSha256=digest(after),
                     wholeHostMatches=digest(current) == digest(before),
                     methodCount=len(host['existingMethods']),
                     matchedMethods=unchanged,
                     allMethodPreimagesMatch=len(unchanged) == len(host['existingMethods']),
                     addedMethodsAbsent=added_absent, addedFieldsAbsent=fields_absent))

relative = 'target/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java'
before = CANDIDATE / 'inputs' / relative
assert digest(before) == manifest['inputs/' + relative]['sha256']
java = dict(path=relative, currentSha256=digest(APP / relative),
            originalSha256=digest(before), matches=digest(APP / relative) == digest(before))
cfg = json.loads((APP / 'metadata/feature-generation.json').read_text('utf-8'))
abi = [row for row in cfg['compileOnlyStubs']
       if row['class'] in ['Lcom/hozonauto/bridge/bean/CarMapData;',
                           'Lcom/hozonauto/bridge/bean/CarSettingData;']]
result = dict(status='passed' if java['matches'] and all(
    row['allMethodPreimagesMatch'] and row['addedMethodsAbsent']
    and row['addedFieldsAbsent'] for row in rows) else 'conflict',
    observedAt=datetime.datetime.now(datetime.timezone.utc).isoformat(),
    candidateManifestSha256=seal['manifestSha256'], hosts=rows, java=java,
    currentCompileOnlyAbi=abi,
    remaining='Expand compile-only ABI and preserve per-method application; regenerate and verify complete current closure before production integration.',
    productionModified=False, integrationExecuted=False, runtimeVerified=False)
output = HERE / 'SR-CURRENT-PREIMAGES.json'
with output.open('x', encoding='utf-8') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(status=result['status'], hosts=len(rows),
                     methods=sum(row['methodCount'] for row in rows),
                     javaMatches=java['matches'], output=str(output))))
assert result['status'] == 'passed'
