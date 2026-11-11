"""Read-only fixed review seal plus actual complete review/evidence map inspection."""
import argparse
import ast
import json
from review_lib import (ROOT, HERE, BASE, R1, CAND, CAND_SHA, BUILD, INPUT_SHA, AFTER,
                        LOGICAL, sha, load, located, require, inspect)


def verify_seal(expected_manifest, expected_seal):
    require(sha(HERE / 'SHA256.json') == expected_manifest and sha(HERE / 'SEAL.json') == expected_seal,
            'Independent fixed review seal differs')
    manifest, seal = load(HERE / 'SHA256.json'), load(HERE / 'SEAL.json')
    paths = {p.relative_to(ROOT).as_posix(): p for p in HERE.rglob('*') if p.is_file()
             and p.name not in ('SHA256.json', 'SEAL.json')}
    require(paths.keys() == manifest['files'].keys(), 'Independent review file set changed')
    for relative, path in paths.items():
        row = manifest['files'][relative]
        require(located(relative) == path and row['sizeBytes'] == path.stat().st_size
                and row['sha256'] == sha(path), 'Review payload changed: ' + relative)
        if path.suffix == '.py':
            ast.parse(path.read_bytes())
    require(seal['manifestSha256'] == expected_manifest and seal['payloadFiles'] == len(paths)
            and seal['payloadBytes'] == sum(p.stat().st_size for p in paths.values()), 'Review seal counts differ')
    return manifest, seal


def verify(expected_manifest, expected_seal, mode='before'):
    manifest, seal = verify_seal(expected_manifest, expected_seal)
    review = load(HERE / 'REVIEW.json')
    extras = {p: row['sha256'] for p, row in manifest['files'].items()}
    extras[(HERE / 'SHA256.json').relative_to(ROOT).as_posix()] = expected_manifest
    extras[(HERE / 'SEAL.json').relative_to(ROOT).as_posix()] = expected_seal
    final_extra = dict(review['artifacts'])
    for p, h in extras.items():
        require(p not in final_extra or final_extra[p] == h, 'Final review receipt conflict: ' + p)
        final_extra[p] = h
    result, artifacts, proposed, contract, build = inspect(mode, final_extra)
    require(review['status'] == 'passed' and review['verificationOnlyReview'] is True
            and review['revision'] == 'V2.0.19' and review['inputs'] == proposed
            and review['inputSetSha256'] == INPUT_SHA and review['baseFreeze'] == BASE
            and review['buildId'] == BUILD and review['changes'] == contract['changes']
            and review['candidateManifest'] == {'path': (CAND / 'SHA256.json').relative_to(ROOT).as_posix(), 'sha256': CAND_SHA}
            and review['preservedR1Freeze'] == R1 and review['failedPrecheck'] == contract['failedPrecheck']
            and review['historicalEvidenceBindings'] == contract['historicalEvidenceBindings'], 'R2 review contract differs')
    for axis in ('standards', 'spec', 'tools'):
        require(review[axis] == {'status': 'passed', 'findingCount': 0, 'findings': []}, 'Open review findings')
    require(review['fullValidateRun'] is False and review['releaseAccepted'] is False
            and review['productionWrites'] is False and result['currentAfterProtectedSha256'] == AFTER,
            'Review scope or current-after protection differs')
    # Every new sealed payload is added to the future receipt. Check this final, real set too.
    require(not extras.keys() & proposed.keys(), 'Sealed review overlaps production')
    for p, h in extras.items():
        require(p not in artifacts or artifacts[p] == h, 'Final review receipt conflict: ' + p)
        artifacts[p] = h
    result.update(reviewManifestSha256=expected_manifest, reviewSealSha256=expected_seal,
                  reviewSha256=sha(HERE / 'REVIEW.json'), finalReceiptEvidenceEntries=len(artifacts),
                  actualNewIndependentReviewChecked=True, plannedReceiptIsApproval=False, readOnly=True)
    return result, artifacts, proposed, contract, build


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--expected-manifest-sha256', required=True)
    parser.add_argument('--expected-seal-sha256', required=True)
    args = parser.parse_args()
    result, *_ = verify(args.expected_manifest_sha256, args.expected_seal_sha256)
    print(json.dumps({k: v for k, v in result.items() if k not in
          ('historicalCoverage', 'completeEvidenceProtectedIntersections')}, ensure_ascii=False, indent=2), flush=True)
