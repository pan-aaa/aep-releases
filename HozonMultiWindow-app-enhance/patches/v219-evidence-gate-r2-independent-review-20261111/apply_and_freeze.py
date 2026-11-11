"""Mainline-only exact dd2e->c78a application. Default --check is read-only; never runs release."""
import argparse
import json
import os
from datetime import datetime
from review_lib import (ROOT, HERE, OUT, CAND, BASE, R1, BUILD, LOGICAL, BEFORE, AFTER, INPUT_SHA,
                        sha, load, require, write_new, inventory, digest_map, merged)
from verify_review import verify


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=('check', 'apply'))
    parser.add_argument('--expected-manifest-sha256', required=True)
    parser.add_argument('--expected-seal-sha256', required=True)
    args = parser.parse_args()
    require(not OUT.exists(), 'R2 execution directory already exists; inspect prior execution, do not retry')
    result, evidence, proposed, contract, build = verify(args.expected_manifest_sha256,
                                                       args.expected_seal_sha256)
    require(not OUT.exists(), 'R2 execution directory appeared during preflight')
    if args.mode == 'check':
        print(json.dumps(dict(status='ready-for-mainline-exact-application',
              proposedInputSetSha256=INPUT_SHA, wouldChange=[LOGICAL],
              futureFreezePath=(OUT / 'FREEZE.json').relative_to(ROOT).as_posix(),
              beforeSha256=BEFORE, afterSha256=AFTER, completePreflightRun=False,
              candidateApplied=False, productionWrites=False, releaseAccepted=False, readOnly=True), indent=2), flush=True)
        return
    # All review, candidate, actual source, protected bytes, evidence and four signed products
    # have been checked above. Only mainline invokes this branch, after accepting the seal.
    before = inventory()
    require(before == load(ROOT / R1['path'])['inputs'], 'Production changed before mutation')
    replacement = (CAND / 'candidate' / LOGICAL).read_bytes()
    require(sha(ROOT / LOGICAL) == BEFORE and __import__('hashlib').sha256(replacement).hexdigest() == AFTER,
            'Exact source preimage/candidate changed')
    OUT.mkdir()
    write_new(OUT / 'APPLICATION-STARTED.json', dict(at=datetime.now().astimezone().isoformat(),
              mode='mainline-authorized-exact-r2-application', intendedChanges=contract['incrementalChanges'],
              acceptedReviewManifestSha256=args.expected_manifest_sha256,
              acceptedReviewSealSha256=args.expected_seal_sha256, releaseAccepted=False))
    try:
        with (OUT / 'reverify_release.py.before').open('xb') as stream:
            stream.write((ROOT / LOGICAL).read_bytes())
        staged = OUT / 'reverify_release.py.staged'
        with staged.open('xb') as stream:
            stream.write(replacement)
            stream.flush()
            os.fsync(stream.fileno())
        require(sha(OUT / 'reverify_release.py.before') == BEFORE and sha(staged) == AFTER
                and sha(ROOT / LOGICAL) == BEFORE, 'Exact bytes changed at mutation boundary')
        os.replace(staged, ROOT / LOGICAL)
        after = inventory()
        require(after == proposed and digest_map(after) == INPUT_SHA
                and {p for p in before.keys() | after.keys() if before.get(p) != after.get(p)} == {LOGICAL},
                'Production post-application inventory differs')
        # Nothing in the sealed review is written during application; actual execution facts live here.
        application = dict(at=datetime.now().astimezone().isoformat(), status='exact-r2-reverify-applied',
              incrementalChanges=contract['incrementalChanges'], overallChanges=contract['changes'],
              inputs=len(after), inputSetSha256=INPUT_SHA, productionChangedPaths=[LOGICAL],
              candidateManifest=load(HERE / 'REVIEW.json')['candidateManifest'],
              independentReview={'path': (HERE / 'REVIEW.json').relative_to(ROOT).as_posix(),
                                 'sha256': sha(HERE / 'REVIEW.json')},
              fullValidateRun=False, fullFinalVerifierRun=False, newBuildStarted=False, releaseAccepted=False)
        write_new(OUT / 'APPLICATION.json', application)
        for name in ('APPLICATION-STARTED.json', 'APPLICATION.json', 'reverify_release.py.before'):
            path = OUT / name
            evidence = merged(evidence, {path.relative_to(ROOT).as_posix(): sha(path)})
        require(not evidence.keys() & after.keys(), 'New freeze evidence overlaps production')
        review = load(HERE / 'REVIEW.json')
        freeze = dict(schemaVersion=1, frozen=True, scope='verification-only', revision='V2.0.19',
              baseFreeze=BASE, preservedR1Freeze=R1, failedPrecheck=contract['failedPrecheck'],
              buildId=BUILD, originalAudit='.work/release-20261111T022726137',
              originalAuditTree=load(ROOT / R1['path'])['originalAuditTree'],
              inputs=after, inputSetSha256=INPUT_SHA, changes=contract['changes'],
              historicalEvidenceBindings=contract['historicalEvidenceBindings'],
              artifacts=build['artifacts'], candidateManifest=review['candidateManifest'],
              independentReview=application['independentReview'], evidence=evidence,
              releaseAccepted=False, fullValidateRun=False)
        for key in ('inputs', 'baseFreeze', 'preservedR1Freeze', 'failedPrecheck', 'candidateManifest',
                    'buildId', 'changes', 'historicalEvidenceBindings'):
            require(freeze[key] == review[key], 'New freeze/review field differs: ' + key)
        require(inventory() == after, 'Production drift before freeze')
        write_new(OUT / 'FREEZE.json', freeze)
        print(json.dumps(dict(status='applied-and-frozen-awaiting-actual-complete-preflight',
              changed=[LOGICAL], inputs=len(after), inputSetSha256=INPUT_SHA,
              freezePath=(OUT / 'FREEZE.json').relative_to(ROOT).as_posix(),
              freezeSha256=sha(OUT / 'FREEZE.json'), actualCompletePreflightRun=False,
              fullFinalVerifierRun=False, releaseAccepted=False), ensure_ascii=False, indent=2), flush=True)
    except Exception as error:
        # Preserve exact failure evidence. Never overwrite a new source or pretend a rollback succeeded.
        write_new(OUT / 'APPLICATION-FAILED.json', dict(at=datetime.now().astimezone().isoformat(),
              status='failed', error=str(error), currentReverifySha256=sha(ROOT / LOGICAL),
              freezeExists=(OUT / 'FREEZE.json').exists(), automaticRetryAllowed=False, releaseAccepted=False))
        raise


if __name__ == '__main__':
    main()
