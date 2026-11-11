"""Create the independent review seal once; does not create an approval freeze."""
import ast
import json
from review_lib import (ROOT, HERE, CAND, BASE, R1, BUILD, CAND_SHA, INPUT_SHA, sha,
                        load, require, write_new, fixed_sources)


if __name__ == '__main__':
    require(not (HERE / 'REVIEW.json').exists() and not (HERE / 'SHA256.json').exists()
            and not (HERE / 'SEAL.json').exists(), 'Review already generated')
    contract, _, _ = fixed_sources()
    actual = load(HERE / 'ACTUAL-MAPS.json')
    require(actual['status'] == 'passed' and actual['evidenceBytesChecked']
            and actual['historicalLogicalRows'] == actual['historicalPhysicalRows'] == 1253
            and actual['proposedInputSetSha256'] == INPUT_SHA
            and len(actual['completeEvidenceProtectedIntersections']) == 14, 'Incomplete independent actual inspection')
    inputs = load(HERE / 'PROPOSED-INPUTS.json')['inputs']
    artifacts = load(HERE / 'ARTIFACTS.json')
    for path in HERE.rglob('*'):
        require(not path.is_symlink(), 'Linked review file')
        if path.is_file():
            if path.suffix == '.py':
                ast.parse(path.read_bytes())
            relative = path.relative_to(ROOT).as_posix()
            require(relative not in artifacts or artifacts[relative] == sha(path), 'Review artifact conflict')
            artifacts[relative] = sha(path)
    review = dict(status='passed', verificationOnlyReview=True, revision='V2.0.19', finalReleaseReview=False,
          candidateRevision='r2', inputs=inputs, inputSetSha256=INPUT_SHA, baseFreeze=BASE,
          preservedR1Freeze=R1, failedPrecheck=contract['failedPrecheck'],
          candidateManifest={'path': (CAND / 'SHA256.json').relative_to(ROOT).as_posix(), 'sha256': CAND_SHA},
          buildId=BUILD, changes=contract['changes'], historicalEvidenceBindings=contract['historicalEvidenceBindings'],
          standards={'status': 'passed', 'findingCount': 0, 'findings': []},
          spec={'status': 'passed', 'findingCount': 0, 'findings': []},
          tools={'status': 'passed', 'findingCount': 0, 'findings': []}, artifacts=artifacts,
          realInspectionCommand={'session': 87218, 'terminalChunk': '36703e', 'exitCode': 0},
          fullValidateRun=False, oldAuditTreeRehashed=False, candidateApplied=False,
          productionWrites=False, unitTestsAddedOrRun=False, releaseAccepted=False)
    write_new(HERE / 'REVIEW.json', review)
    files = {p.relative_to(ROOT).as_posix(): {'sha256': sha(p), 'sizeBytes': p.stat().st_size}
             for p in sorted(HERE.rglob('*')) if p.is_file()}
    write_new(HERE / 'SHA256.json', dict(schemaVersion=1, scope='independent-verification-only-review',
              revision='V2.0.19', candidateRevision='r2', files=files, productionWrites=False, releaseAccepted=False))
    seal = dict(schemaVersion=1, scope='independent-verification-only-review',
          manifestSha256=sha(HERE / 'SHA256.json'), reviewSha256=sha(HERE / 'REVIEW.json'),
          payloadFiles=len(files), payloadBytes=sum(r['sizeBytes'] for r in files.values()),
          candidateManifestSha256=CAND_SHA, productionWrites=False, releaseAccepted=False)
    write_new(HERE / 'SEAL.json', seal)
    print(json.dumps(dict(status='sealed-independent-r2-review',
          manifestSha256=sha(HERE / 'SHA256.json'), sealSha256=sha(HERE / 'SEAL.json'),
          reviewSha256=sha(HERE / 'REVIEW.json'), payloadFiles=len(files),
          payloadBytes=seal['payloadBytes'], releaseAccepted=False), indent=2), flush=True)
