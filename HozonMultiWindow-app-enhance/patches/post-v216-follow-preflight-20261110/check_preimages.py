"""Read current preimages for the next isolated integration; never apply a patch."""
from pathlib import Path
import hashlib
import json
import re

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT / 'patches/playback-source-follow-20261109'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


manifest_path = CANDIDATE / 'SHA256.json'
manifest = json.loads(manifest_path.read_bytes())['files']
review_path = ROOT / 'patches/playback-follow-independent-review-20261109/REVIEW.json'
review = json.loads(review_path.read_bytes())
assert review['status'] == 'passed-static-review'
assert review['candidate']['sealSha256'] == sha(manifest_path)
for axis in ('Standards', 'Spec'):
    assert review['axes'][axis]['count'] == 0
    assert review['axes'][axis]['findings'] == []

bound = {}


def sealed(relative):
    path = CANDIDATE / relative
    expected = manifest[relative]
    assert path.stat().st_size == expected['size']
    assert sha(path) == expected['sha256'], relative
    bound[relative] = expected['sha256']
    return path


integration = json.loads(sealed('INTEGRATION.json').read_bytes())
sources = {}
for relative in integration['sourcesToReplace']:
    before = sealed('before/HozonMultiWindow-app-enhance/' + relative)
    current = ROOT / relative
    sources[relative] = dict(beforeSha256=sha(before), currentSha256=sha(current),
                             exactPreimage=current.read_bytes() == before.read_bytes())
    assert sources[relative]['exactPreimage'], relative
for relative in integration['sourcesToReplace'] + integration['sourcesToAddToFeatureGeneration']:
    sealed(relative.removeprefix('target/'))
for relative in integration['sourcesToAddToFeatureGeneration']:
    assert not (ROOT / relative).exists(), 'New source already present: ' + relative

host_manifest = json.loads(sealed('host-methods/manifest.json').read_bytes())
host = ROOT / host_manifest['path']
host_text = host.read_bytes().decode('utf-8')
methods = []
for row in host_manifest['methods']:
    signature = row['method']
    matches = list(re.finditer(r'(?ms)^\.method public ' + re.escape(signature)
                               + r'\r?\n.*?^\.end method', host_text))
    assert len(matches) == 1, signature
    old = matches[0][0].replace('\r\n', '\n')
    assert hashlib.sha256(old.encode()).hexdigest() == row['beforeSha256'], signature
    name = signature.split('(', 1)[0]
    before = sealed('host-methods/' + name + '.before.smali')
    after = sealed('host-methods/' + name + '.after.smali')
    assert old == before.read_text('utf-8').rstrip('\n'), signature
    methods.append(dict(method=signature, preimageSha256=row['beforeSha256'],
                        replacementSha256=sha(after), exactPreimage=True))

production_receipt = ROOT / 'patches/lyrics-health-r7-next-20261110/production-verification.json'
receipt = json.loads(production_receipt.read_bytes())
assert receipt['status'] == 'passed' and receipt['revision'] == 'V2.0.16'
report = dict(status='passed-preimage-only', productionWritesPerformed=False,
              productionVerificationSha256=sha(production_receipt),
              candidateSealSha256=sha(manifest_path), independentReviewSha256=sha(review_path),
              sources=sources, methods=methods, sealedFilesActuallyRehashed=bound,
              newSourceCount=len(integration['sourcesToAddToFeatureGeneration']),
              integrated=False, runtimeVerified=False, fullSignedApkVerified=False,
              next='After V216 final artifact reception, integrate on then-current inputs; regenerate and independently review the complete combined production scope.')
destination = HERE / 'PREFLIGHT.json'
assert not destination.exists(), 'Preserve previous observation; use a new directory for a later check'
destination.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(status=report['status'], sources=len(sources), methods=len(methods),
                      boundFiles=len(bound), productionWritesPerformed=False)))
