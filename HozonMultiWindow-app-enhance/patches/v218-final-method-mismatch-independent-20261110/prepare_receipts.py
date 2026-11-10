"""Prepare explicit projected review/freeze contracts without approval or application."""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from diagnose import HERE, ROOT, AUDIT, BUILD, sha, save, load


def main():
    rows = []
    parent = ROOT / 'patches/v218-sr-position-diagnostics-release-20261110'
    expected = {'ORIGINAL-AUDIT-TREE.json': '1466b4576c4f388f34f4f8b67409f35fceb80f0666a29e3ffda783b5ecbca228',
                'ORIGINAL-AUDIT-FILES.json': '334eaf9548fe6ad10a364b48be457ad220485f9821e35776a3d7b0669aaafb40'}
    for name, digest in expected.items():
        source = parent / name
        raw = source.read_bytes()
        assert sha(raw) == digest
        destination = HERE / 'sources' / source.relative_to(ROOT)
        destination.parent.mkdir(parents=True, exist_ok=True)
        with destination.open('xb') as stream:
            stream.write(raw)
        rows.append(dict(path=source.relative_to(ROOT).as_posix(), source=str(source),
                         snapshot=destination.relative_to(HERE).as_posix(), bytes=len(raw), sha256=digest))
    reverify = ROOT / 'scripts/reverify_release.py'
    snapshot = HERE / 'sources/scripts/reverify_release.py'
    assert reverify.read_bytes() == snapshot.read_bytes()
    rows.append(dict(path='scripts/reverify_release.py', source=str(reverify),
                     snapshot=snapshot.relative_to(HERE).as_posix(), bytes=snapshot.stat().st_size,
                     sha256=sha(snapshot.read_bytes())))
    tree = load(parent / 'ORIGINAL-AUDIT-TREE.json')
    file_map = load(parent / 'ORIGINAL-AUDIT-FILES.json')
    tree_digest = sha(json.dumps(file_map, sort_keys=True, separators=(',', ':')).encode())
    assert tree['originalAuditTree'] == {'sha256': tree_digest, 'files': len(file_map)}
    assert tree_digest == 'a287a12d751d62580451b19c026b6689e487208e06dfb92e3cada8448bd5c903'
    # Consume the builder's full-tree receipt; independently bind every diagnosis
    # input that came from that audit to its captured map, without another traversal.
    pins = load(HERE / 'SOURCE-PINS.json')['sources']
    prefix = AUDIT.relative_to(ROOT).as_posix() + '/'
    mapped = 0
    for row in pins:
        if row['path'].startswith(prefix):
            assert file_map[row['path'].removeprefix(prefix)] == row['sha256']
            mapped += 1
    candidate = load(HERE / 'CANDIDATE-r2.json')
    base = candidate['baseFreeze']
    freeze_raw = (ROOT / base['path']).read_bytes()
    assert sha(freeze_raw) == base['sha256']
    frozen = json.loads(freeze_raw)
    projected = dict(frozen['inputs'])
    changes = {}
    for target in candidate['targets']:
        path = target['target']
        assert sha((ROOT / path).read_bytes()) == target['beforeSha256'] == projected[path]
        assert sha((HERE / target['candidate']).read_bytes()) == target['afterSha256']
        projected[path] = target['afterSha256']
        changes[path] = {k: target[k] for k in ['beforeSha256', 'afterSha256']}
    projected = dict(sorted(projected.items()))
    save('PROJECTED-INPUTS.json', projected)
    required_fields = dict(revision='V2.0.18', verificationOnlyReview=True, baseFreeze=base,
                           buildId=BUILD, changes=changes,
                           inputSetSha256=sha(json.dumps(projected, sort_keys=True, separators=(',', ':')).encode()))
    save('REVIEW-CONTRACT.json', dict(status='pending-independent-review', expectedExactFields=required_fields,
                                     inputs='Use the full exact PROJECTED-INPUTS.json map, not its path or digest.',
                                     reviewStatusRequired='passed only after actual independent review',
                                     axesRequired=['standards', 'spec', 'tools'],
                                     passedAxisRequired=dict(status='passed', findingCount=0, findings=[]),
                                     artifactsRule='Nonempty project-relative immutable proof paths -> exact SHA256; no production input keys.',
                                     noApprovalSynthesized=True))
    build = load(AUDIT / 'build-result.json')
    draft = dict(schemaVersion=1, frozen=False, scope='verification-only',
                 baseFreeze=base, originalAudit=AUDIT.relative_to(ROOT).as_posix(),
                 originalAuditTree=tree['originalAuditTree'], buildId=BUILD, changes=changes,
                 inputs=projected, inputSetSha256=required_fields['inputSetSha256'],
                 artifacts=build['artifacts'], independentReview=None,
                 evidence={row['path']: row['sha256'] for row in rows if row['path'] != 'scripts/reverify_release.py'},
                 approvalPending=True, operationalFreeze=False)
    save('VERIFICATION-FREEZE-DRAFT.json', draft)
    save('SUPPLEMENT-SOURCE-PINS.json', dict(sources=rows))
    output = dict(status='prepared-unapproved-contracts', projectedInputs=len(projected), exactChangedTools=len(changes),
                  builderAuditMapEntries=len(file_map), diagnosisAuditSourcesBoundToMap=mapped,
                  fullAuditTreeTraversedAgain=False, originalAuditWritten=False,
                  newFreezeCreated=False, candidateApplied=False, independentReviewPending=True)
    save('RECEIPT-PREPARATION.json', output)
    print(json.dumps(output))


if __name__ == '__main__':
    main()
