"""Read-only binding of received review results and unchanged music controls."""
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
APP = HERE.parents[1]
receipt = json.loads((HERE / 'POST-V216-REVIEWS-RECEPTION.json').read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


for key, filenames in [
    ('coverR2', {'SHA256.json': 'manifestSha256', 'RECEIPT.json': 'receiptSha256',
                 'COMPLETION.json': 'completionSha256'}),
    ('srExporter', {'SHA256.json': 'manifestSha256', 'REVIEW.json': 'reviewSha256',
                    'SEAL-RECEIPT.json': 'receiptSha256'})]:
    item = receipt[key]
    for name, expected in filenames.items():
        assert sha(APP / item['directory'] / name) == item[expected], (key, name)
cover = json.loads((APP / receipt['coverR2']['directory'] / 'REVIEW.json').read_bytes())
exporter = json.loads((APP / receipt['srExporter']['directory'] / 'REVIEW.json').read_bytes())
assert cover['status'] == receipt['coverR2']['reviewOutcome']
assert cover['standards']['findingCount'] == cover['spec']['findingCount'] == 0
assert exporter['status'] == receipt['srExporter']['reviewOutcome'] == 'failed'
assert exporter['spec']['findingCount'] == 1
freeze = json.loads((APP / 'patches/lyrics-health-r7-next-20261110/FREEZE.json').read_bytes())
prefix = 'target/java/com/hozonauto/netahome/dockcard/media/sources/'
unchanged = [prefix + name for name in ['SourceCard.java', 'SourceRuntime.java', 'BrowserSession.java']]
for relative in unchanged:
    assert sha(APP / relative) == freeze['inputs'][relative], relative
print(json.dumps(dict(status='passed', reviewOutcomesBound=True,
    currentControlSourcesMatchV216=unchanged, thirdPartyLoopFavoriteImplemented=False,
    productionModified=False, runtimeVerified=False)))
