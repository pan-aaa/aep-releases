"""Root reception of both fixed independent reviews, without candidate/production writes."""
from pathlib import Path
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parent.parent
SEAL = '91d91de35bf62dba0946b3ae8e31410744d0e3e661c8674159952a9dd0f557c7'
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
def pin(path):
    return dict(path=path.relative_to(R).as_posix(), bytes=path.stat().st_size, sha256=sha(path))
files, axes, context_appends = [], [], []
for axis, expected in [('standards', '3e09744e42c3e92555542f5d6f44d171bdbc1dc7f4e830e8c9509a32d0130d02'),
                       ('spec', '2b5a32f4940c909d7b5ab12800e37fc70c9c905dff83e7afbaf1722311719d2b')]:
    directory = R / ('patches/pause-boundary-' + axis + '-review-20261115')
    result_path = directory / 'RESULT.json'
    assert sha(result_path) == expected, axis
    result = json.loads(result_path.read_bytes())
    assert result['candidateSealSha256'] == SEAL
    assert result['approvedForStaticIntegration'] and result['openP1P2'] == 0
    assert result['tooling']['approvedForStaticIntegration']
    counts = result['findingCounts'] if axis == 'standards' else result['counts']
    assert counts == dict(P1=0, P2=0, P3=0)
    if axis == 'standards':
        tools = result['tooling']['files']
        manifest_path = Path(result['inputHashManifest']['path'])
    else:
        tools = [dict(path=str(P / name), **row) for name, row in result['tooling']['pins'].items()]
        manifest_path = R / result['artifacts']['REVIEW-INPUTS.json']['path']
    for row in tools:
        path = Path(row['path'])
        assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], path
    manifest = json.loads(manifest_path.read_bytes())['files']
    rows = manifest if isinstance(manifest, list) else [dict(path=name, **value) for name, value in manifest.items()]
    drift = []
    for row in rows:
        path = Path(row['path'])
        if not path.exists() or path.stat().st_size != row['bytes'] or sha(path) != row['sha256']:
            # Root appended review progress after the Spec reader pinned this requirements record.
            # Its complete reviewed prefix must remain byte-exact; no source/tool/candidate exception.
            status_path = R / 'patches/v225-static-closure-dispatch-20261115/STATUS.md'
            if axis == 'spec' and path == status_path:
                data = path.read_bytes()
                original = data[:row['bytes']]
                assert hashlib.sha256(original).hexdigest() == row['sha256']
                assert data[row['bytes']:].startswith(b'\n## 23:08')
                snapshot = P / 'STATUS-AS-REVIEWED.md'
                snapshot.write_bytes(original)
                context_appends.append(dict(axis=axis, reviewedPrefix=pin(snapshot), current=pin(path),
                    reason='Root progress-only appended section; reviewed requirements prefix byte-identical.'))
            else:
                drift.append(row['path'])
    assert not drift, drift
    # Keep all review output pins; inputs are rehashed above and need not be copied.
    for path in directory.iterdir():
        if path.is_file():
            files.append(pin(path))
    axes.append(dict(axis=axis, result=pin(result_path), inputFilesChecked=len(rows), counts=counts))
receipt = dict(status='accepted', candidateSealSha256=SEAL, approvedForStaticIntegration=True,
    openP1P2=0, axes=axes, reviewFiles=files, contextOnlyAppends=context_appends,
    releaseApproved=False, runtimeVerified=False)
with (P / 'REVIEW-RECEPTION.json').open('x', encoding='utf-8') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(status='accepted', axes=axes, reviewFiles=len(files)), ensure_ascii=False))
