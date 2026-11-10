"""Fix consumed author bytes and copy the exact verifier with its HERE dependencies."""
from pathlib import Path
import hashlib
import json
import shutil
import sys

sys.dont_write_bytecode = True
R = Path(__file__).resolve().parent
C = R.parent / 'logging-isolation-evidence-next-20261110'
SEAL = '34254d940987d045bec64c39ee5a12deac7ec74e93433a4f8a9f4c19656ea6ea'
RECEIPT = '493908632f9c9e8892c12a0e10802382ed813570a6501561b13d81ef28a3b370'
TOOL = 'ab924c9b02a337d8e10b9b0749c746c5b50235171c809d923b0063ec35e0a1f8'
def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def read(path): return json.loads(path.read_bytes())
def save(name, value):
    with (R / name).open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
assert not sys.flags.optimize
assert sha(C / 'SHA256.json') == SEAL and sha(C / 'RECEIPT.json') == RECEIPT
seal = read(C / 'SHA256.json')
assert seal['scope'] == 'explicit_payload_only'
listed = {x['path']: x for x in seal['files']}
assert len(listed) == seal['payload_files'] == 53
assert sum(x['size_bytes'] for x in listed.values()) == seal['payload_bytes'] == 361173
assert sha(C / 'verify_logging_evidence.py') == listed['verify_logging_evidence.py']['sha256'] == TOOL
input_rows = read(C / 'INPUTS.json')['inputs']
assert len(input_rows) == 6
copies = []
def capture(relative, target_relative):
    source, target = C / relative, R / target_relative
    data = source.read_bytes()
    expected = listed.get(relative)
    if relative == 'SHA256.json':
        assert hashlib.sha256(data).hexdigest() == SEAL
    else:
        assert expected and len(data) == expected['size_bytes'] and hashlib.sha256(data).hexdigest() == expected['sha256']
    target.parent.mkdir(parents=True, exist_ok=True)
    assert not target.exists()
    with target.open('xb') as stream:
        stream.write(data)
    assert sha(target) == sha(source)
    copies.append({'candidateRelative': relative, 'copy': target_relative, 'size_bytes': len(data), 'sha256': sha(target)})

for name in ('verify_logging_evidence.py', 'evidence.schema.json', 'CASES.json', 'INPUTS.json'):
    capture(name, 'tool/' + name)
for item in input_rows:
    assert listed[item['path']]['sha256'] == item['sha256'] and listed[item['path']]['size_bytes'] == item['size_bytes']
    capture(item['path'], 'tool/' + item['path'])
    capture(item['path'], 'bundle/' + item['path'])
capture('static-reference.evidence.json', 'bundle/static-reference.evidence.json')
for name in ('SHA256.json', 'RECEIPT.json', 'README.md', 'RESULT.md', 'REVIEW.md', 'SESSION-COMMANDS.json', 'CLI-ACCEPTANCE-R2.json', 'FINAL-CHECK.json', 'verify_seal.py', 'record_cli_acceptance.py'):
    capture(name, 'evidence/author/' + name)
assert sha(R / 'tool/verify_logging_evidence.py') == TOOL
cases = read(R / 'tool/CASES.json')
anchors = list(cases['common_anchors'])
for case in cases['cases']:
    anchors.extend(case['anchors'])
assert len(cases['cases']) == 9 and len(anchors) == 55
save('SOURCE-BINDINGS.json', {'candidate': C.as_posix(), 'candidateSealSha256': SEAL, 'candidateReceiptSha256': RECEIPT, 'verifierSha256': TOOL, 'sealScope': 'explicit_payload_only; unlisted additions not discovered by author verifier', 'authorListedPayloadFiles': 53, 'authorListedPayloadBytes': 361173, 'mainlineIntegrityAccepted': {'wholeCandidateFileSetEqualsListed53ExceptSeal': True, 'sixOriginalsAndSnapshotsMatched': True, 'basis': 'Trusted mainline delegation; this reviewer does not repeat broad original-source inventory.'}, 'fixedSourceDeclarations': input_rows, 'copies': copies, 'toolBase': (R / 'tool').as_posix(), 'explicitEvidenceRoot': (R / 'bundle').as_posix(), 'definitionDependencyLayoutPreserved': True, 'runtimeRuns': 0, 'timingSamples': 0})
save('ANCHORS.json', {'count': len(anchors), 'caseIds': [x['id'] for x in cases['cases']], 'anchors': anchors})
print(json.dumps({'status': 'fixed-consumed-bytes-and-copied', 'verifierSha256': TOOL, 'copyCount': len(copies), 'caseCount': 9, 'anchorCount': 55, 'originalSourcesReinventoried': False, 'productionWrites': False}))
