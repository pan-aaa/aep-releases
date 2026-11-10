"""Adapt the prior independent review's local integrity entries to this new r2 review."""
from pathlib import Path

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'sr-routing-release-tools-independent-review-20261111'
source = (PRIOR / 'verify_review.py').read_text('utf-8')
source = source.replace("['SOURCE-PINS.json', 'SUPPLEMENT-SOURCE-PINS.json']",
                        "['SOURCE-PINS.json', 'SUPPLEMENT-SOURCE-PINS.json', 'CHAIN-SOURCE-PINS.json']")
source = source.replace("'SR-TOOLS-001'", "'SR-TOOLS-002'")
source = source.replace('264cc9ee91e56ee3f32ccc1f56d8e9a65631bf72fcb80b4c901f90ca4eed5f4c',
                        '516f9f2047c62adc1c7d54db5cebf8b92d8e2203cb31cf82a5bd0ead4b8d612a')
source = source.replace("'inputs/patches/sr-routing-release-tools-preparation-20261111'",
                        "'inputs/patches/sr-routing-release-tools-preparation-r2-20261111'")
start = source.index("    freeze_text = (candidate / 'freeze_inputs.py').read_text('utf-8')")
end = source.index("    audit = read(HERE / 'AUDIT-RESULT.json')", start)
replacement = '''    proof = read(HERE / 'LOCAL-SCOPE-PROOF.json')
    need(proof['callLines'] == [24] and proof['localStoreLines'] == [53]
         and proof['isLocal'] and proof['isAssigned'] and not proof['isGlobal'], 'Scope proof differs')
    need(sha((candidate / 'finalize_production.py').read_bytes()) == proof['sha256'], 'Finding source changed')
    need(review['priorFindings']['SR-TOOLS-001']['closed'] is False, 'Prior finding acceptance changed')
    revision = read(HERE / 'REVISION-RESULT.json')
    need(revision['blockingFinding'] == 'SR-TOOLS-002' and not revision['prior001Closed']
         and not revision['newCandidateAccepted'], 'Revision decision changed')
'''
source = source[:start] + replacement + source[end:]
source = source.replace("'binaryDexVerified'", "'v219BinaryDexVerified'")
with (HERE / 'verify_review.py').open('x', encoding='utf-8', newline='\n') as output:
    output.write(source)
source = (PRIOR / 'seal_review.py').read_text('utf-8')
with (HERE / 'seal_review.py').open('x', encoding='utf-8', newline='\n') as output:
    output.write(source)
source = (PRIOR / 'finish_review.py').read_text('utf-8')
source = source.replace("['SOURCE-PINS.json', 'SUPPLEMENT-SOURCE-PINS.json']",
                        "['SOURCE-PINS.json', 'SUPPLEMENT-SOURCE-PINS.json', 'CHAIN-SOURCE-PINS.json']")
source = source.replace("'SR-TOOLS-001' in report", "'SR-TOOLS-002' in report")
source = source.replace("verify_payload(CANDIDATE, FIXED, exact=True)",
                        "verify_payload(CANDIDATE, FIXED, exact=True)\nfor name, value in read(CANDIDATE / 'PINS.json')['sourceSeals'].items():\n    verify_payload((ROOT / name).parent, value)")
with (HERE / 'finish_review.py').open('x', encoding='utf-8', newline='\n') as output:
    output.write(source)
print('Prepared r2 independent review sealing and read-only verification entries')
