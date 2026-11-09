"""Seal the combined static approval after immutable-subject and production checks."""
import json
import sys
from recheck_common import *

require_runtime()
prior, prior_seal = prior_payload()
repair = repair_payload()
audit = read(HERE / 'INPUT-AUDIT.json')
assert repair == audit['repairFiles']
assert sha(REPAIR / 'OUTPUT-SHA256.json') == audit['repairSealSha256']
assert sha(Path(sys.executable)) == audit['python']['sha256']
assert all(sha(CANDIDATE / relative) == row['sha256'] for relative, row in audit['unchangedFourJava'].items())
static = read(HERE / 'STATIC-RECHECK.json')
replay = read(HERE / 'REPLAY-RECHECK.json')
assert static['status'] == 'passed-independent-source-and-ast-review'
assert static['findingClosure']['id'] == 'SPEC-01' and static['findingClosure']['status'] == 'closed-static'
assert replay['records'] == 1840 and replay['searchRecords'] == replay['searchRejected'] == replay['legacyRejected'] == 0
before = read(HERE / 'PRODUCTION-AT-START.json')
production = current_production()
assert production == before['files'], 'Production drift during recheck'
index = Path(before['git']['indexPath'])
closing_git = {'head': git('rev-parse', 'HEAD'), 'indexSha256': sha(index), 'mutatingGitCommandsExecuted': False}
closing_git['headMoved'] = closing_git['head'] != before['git']['head']
closing_git['indexMoved'] = closing_git['indexSha256'] != before['git']['indexSha256']
write('PRODUCTION-AT-CLOSE.json', {'capturedAt': timestamp(), 'scope': before['scope'], 'files': production,
      'unchangedDuringRecheck': True, 'sharedGitObservation': closing_git,
      'boundary': 'Dated production and shared Git observation only; later mutable production or Git changes do not invalidate immutable review artifacts.'})

# Original strict verifier must work unchanged permanently. It is read-only and
# remains part of the separately sealed original review, not an import with side effects.
argv = [sys.executable, '-X', 'utf8', '-B', str(PRIOR / 'verify_seal.py')]
run = subprocess.run(argv, cwd=ROOT, capture_output=True)
with (HERE / 'original-seal.stdout.txt').open('xb') as stream:
    stream.write(run.stdout)
with (HERE / 'original-seal.stderr.txt').open('xb') as stream:
    stream.write(run.stderr)
assert run.returncode == 0
write('ORIGINAL-SEAL-RECHECK.json', {'argv': argv, 'exitCode': run.returncode,
      'result': json.loads(run.stdout), 'originalVerifierModified': False,
      'priorReviewSha256': EXPECTED_PRIOR_REVIEW, 'priorSealSha256': EXPECTED_PRIOR_SEAL})

combination = {}
for relative, row in audit['unchangedFourJava'].items():
    target = 'target/' + relative
    combination[target] = {'path': (CANDIDATE / relative).relative_to(ROOT).as_posix(), **row}
combination['scripts/offline_music_export.py'] = {
    'path': (REPAIR / 'scripts/offline_music_export.py').relative_to(ROOT).as_posix(),
    'sha256': EXPECTED_EXPORTER, 'size': (REPAIR / 'scripts/offline_music_export.py').stat().st_size}
assert len(combination) == 5
evidence = tree(HERE)
assert 'REVIEW.json' not in evidence and 'OUTPUT-SHA256.json' not in evidence
immutable = dict(prior['immutableArtifacts'])
immutable[(PRIOR / 'REVIEW.json').relative_to(ROOT).as_posix()] = {'sha256': EXPECTED_PRIOR_REVIEW, 'size': (PRIOR / 'REVIEW.json').stat().st_size}
immutable[(PRIOR / 'OUTPUT-SHA256.json').relative_to(ROOT).as_posix()] = {'sha256': EXPECTED_PRIOR_SEAL, 'size': (PRIOR / 'OUTPUT-SHA256.json').stat().st_size}
for base, files in [(REPAIR, repair), (HERE, evidence)]:
    for relative, row in files.items():
        path = (base / relative).resolve()
        assert path.is_relative_to(ROOT.resolve())
        key = path.relative_to(ROOT).as_posix()
        assert key.startswith('patches/'), key
        immutable[key] = row
review = {
    'schemaVersion': 1,
    'status': 'approved-static-combined-candidate',
    'reviewComplete': True,
    'approvalScope': 'The exact original four-Java candidate plus repaired exporter may enter mainline controlled integration and subsequent production/release gates.',
    'reviewedCombination': combination,
    'baseJavaCandidate': {'commit': prior['subject']['candidateCommit'],
                         'sealSha256': prior['subject']['candidateSealSha256'],
                         'hostReport': prior['subject']['hostReport'],
                         'unchanged': True},
    'exporterRepair': {'directory': REPAIR.relative_to(ROOT).as_posix(),
                       'sealSha256': audit['repairSealSha256'], 'exporterSha256': EXPECTED_EXPORTER,
                       'replacesOnly': 'patches/search-diagnostics-20261109/scripts/offline_music_export.py',
                       'oldExporterSha256': static['oldExporterSha256']},
    'priorReview': {'path': (PRIOR / 'REVIEW.json').relative_to(ROOT).as_posix(),
                    'sha256': EXPECTED_PRIOR_REVIEW, 'sealSha256': EXPECTED_PRIOR_SEAL,
                    'statusAtThatTime': 'changes-requested', 'preservedUnchanged': True,
                    'strictOriginalVerifierPassed': True,
                    'supersession': 'Only the SPEC-01 disposition and exporter selection are superseded by this combined review; original evidence and historical findings remain immutable.'},
    'axes': {'standards': {'status': 'passed', 'findings': [], 'count': 0, 'report': 'STANDARDS.md'},
             'spec': {'status': 'passed', 'findings': [], 'count': 0, 'report': 'SPEC.md'}},
    'closedFindings': [{'id': 'SPEC-01', 'formerSeverity': 'P2', 'status': 'closed-static',
                         'newSourceLine': 89, 'evidence': 'STATIC-RECHECK.json',
                         'reason': 'Identifiable invalid v4 increments only search_rejected; new summary and terminal expose it, old summaries retain rejected; global truncation unchanged.',
                         'runtimeReproduction': False}],
    'verificationSummary': {'exactDiff': {'allowedEdits': 5, 'hunks': 4, 'wholeFileInverseMatches': True},
                             'inheritedJavaStatic': audit['inheritedStaticVerification'],
                             'newJavaCompileD8AssemblyExecuted': False,
                             'historicalReplayRows': 1840, 'fourLegacyOutputsByteEqual': True,
                             'legacyRejected': 0, 'searchRows': 0, 'searchRejected': 0,
                             'realV4RuntimeVerified': False, 'ARTVerified': False},
    'method': {'independentReviewChat': True, 'axesPerformedSeparately': True, 'subagentsUsed': False,
                'unitTestsWrittenOrRun': False, 'generatedRuntimeRows': False,
                'networkRequests': 0, 'deviceActions': 0, 'releasePackagesBuilt': 0,
                'candidateOrProductionEdits': False, 'gitMutationCommands': False,
                'writeScope': HERE.relative_to(ROOT).as_posix()},
    'productionObservation': {'atStart': {'path': (HERE / 'PRODUCTION-AT-START.json').relative_to(ROOT).as_posix(),
                                         'sha256': sha(HERE / 'PRODUCTION-AT-START.json')},
                               'atClose': {'path': (HERE / 'PRODUCTION-AT-CLOSE.json').relative_to(ROOT).as_posix(),
                                           'sha256': sha(HERE / 'PRODUCTION-AT-CLOSE.json')},
                               'files': len(production), 'unchangedDuringRecheck': True,
                               'boundary': 'Only snapshot files are immutable artifacts. Future target/metadata/scripts, HEAD and index are mutable context and are not required to match this review forever.'},
    'immutableArtifacts': dict(sorted(immutable.items())),
    'remainingRuntimeValidation': prior['remainingRuntimeValidation'],
    'nextAction': 'Mainline may integrate this exact five-file combination with its other separately reviewed changes, then execute production integration and final artifact gates.'
}
write('REVIEW.json', review)
sealed = tree(HERE)
write('OUTPUT-SHA256.json', {'schemaVersion': 1, 'status': 'sealed-approved-static-combined-candidate',
      'files': sealed, 'reviewSha256': sha(HERE / 'REVIEW.json'),
      'boundary': 'This sibling recheck directory is sealed independently, excluding only this manifest itself. Original review exact tree remains unchanged.'})
print(json.dumps({'status': review['status'], 'standards': 0, 'specOpen': 0, 'closedFinding': 'SPEC-01',
                  'reviewSha256': sha(HERE / 'REVIEW.json'), 'sealSha256': sha(HERE / 'OUTPUT-SHA256.json'),
                  'sealedReviewFiles': len(sealed), 'productionUnchanged': True}))
