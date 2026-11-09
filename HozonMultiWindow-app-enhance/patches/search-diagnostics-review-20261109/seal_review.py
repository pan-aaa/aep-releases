"""Close the review and seal only review artifacts; production is a dated observation."""
from datetime import datetime, timezone, timedelta
import json
from pathlib import Path
import subprocess
import sys
from capture_inputs import HERE, ROOT, CANDIDATE, HOST, read, sha, write, tree, digest

assert not sys.flags.optimize and sys.dont_write_bytecode
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
audit = read(HERE / 'INPUT-AUDIT.json')
assert tree(CANDIDATE) == audit['candidateFiles']
assert tree(HOST) == audit['hostFiles']
assert all(sha(Path(item['path'])) == item['sha256'] for item in audit['tools'].values())
assert all(sha(Path(path)) == item['sha256'] for path, item in audit['support'].items())
assert all(sha(ROOT / rel / name) == item['sha256'] for rel, files in audit['compileDependencies'].items()
           for name, item in files.items())
before = read(HERE / 'PRODUCTION-AT-START.json')
production = {}
for rel in ['target', 'metadata', 'scripts']:
    for path in sorted((ROOT / rel).rglob('*')):
        if path.is_file() and not any(p in {'build', 'dist', '__pycache__'} for p in path.relative_to(ROOT / rel).parts):
            production[path.relative_to(ROOT).as_posix()] = sha(path)
assert production == before['files'], 'Production changed during review; stop before sealing'
static = read(HERE / 'STATIC-VERIFICATION.json')
exports = read(HERE / 'EXPORT-VERIFICATION.json')
finding = read(HERE / 'EXPORT-STATIC-REVIEW.json')
assert static['status'] == 'passed-independent-static-review-checks'
assert exports['fourOldOutputs'] and exports['records'] == 1840 and exports['rejected'] == 0
assert finding['findingId'] == 'SPEC-01' and finding['invalidV4SharedRejectIncrementLine'] == 89

def git(*args):
    return subprocess.check_output(['git', '--no-optional-locks', *args], cwd=ROOT).decode('utf-8').strip()

closing_git = {'head': git('rev-parse', 'HEAD'), 'indexSha256': sha(Path(audit['git']['indexPath']))}
closing_git['headMovedDuringReview'] = closing_git['head'] != audit['git']['head']
closing_git['indexMovedDuringReview'] = closing_git['indexSha256'] != audit['git']['indexSha256']
closing_git['reviewExecutedGitMutationCommands'] = False
closing_git['concurrentCommitSubjects'] = git('log', '--format=%H %s', audit['git']['head'] + '..' + closing_git['head']).splitlines()
write('PRODUCTION-AT-CLOSE.json', {'capturedAt': datetime.now(timezone(timedelta(hours=8))).isoformat(),
      'scope': before['scope'], 'files': production, 'unchangedDuringReview': True,
      'gitObservation': closing_git,
      'boundary': 'Dated production and shared Git observation only. Future production/HEAD/index changes do not invalidate immutable review artifacts. This review issued no Git mutation commands.'})

own_evidence = tree(HERE)
assert 'REVIEW.json' not in own_evidence and 'OUTPUT-SHA256.json' not in own_evidence
immutable = {}
for base, files in [(CANDIDATE, audit['candidateFiles']), (HOST, audit['hostFiles']), (HERE, own_evidence)]:
    for rel, row in files.items():
        path = (base / rel).resolve()
        assert path.is_relative_to(ROOT.resolve())
        relative = path.relative_to(ROOT).as_posix()
        assert relative.startswith('patches/'), relative
        immutable[relative] = row
review = {
    'schemaVersion': 1,
    'status': 'changes-requested',
    'reviewComplete': True,
    'subject': {'candidateCommit': audit['candidateCommit'], 'candidateDirectory': CANDIDATE.relative_to(ROOT).as_posix(),
                'candidateSealSha256': audit['candidateSealSha256'], 'hostCommit': audit['hostCommit'],
                'hostReport': {'path': (HOST / 'REPORT.json').relative_to(ROOT).as_posix(), **audit['hostFiles']['REPORT.json']}},
    'axes': {
        'standards': {'status': 'passed', 'findings': [], 'count': 0, 'report': 'STANDARDS.md'},
        'spec': {'status': 'changes-requested', 'count': 1, 'highestSeverity': 'P2', 'report': 'SPEC.md',
                 'findings': [{'id': 'SPEC-01', 'severity': 'P2', 'path': (CANDIDATE / 'scripts/offline_music_export.py').relative_to(ROOT).as_posix(),
                               'method': 'main()', 'line': 89, 'relatedLines': [87, 122, 130, 135],
                               'title': 'Invalid v4 rows increment both legacy summaries rejected_or_truncated',
                               'requirement': '导出器单独search_diagnostics.csv和summary，不污染旧计数',
                               'minimumFix': 'Isolate identifiable v4 validation rejections and report them in search_diagnostics_summary.json; preserve legacy rejection counts and existing global truncation/input-fault meaning.',
                               'evidence': 'EXPORT-STATIC-REVIEW.json', 'runtimeReproductionPerformed': False}]}
    },
    'verificationSummary': {'candidateFilesVerified': len(audit['candidateFiles']), 'hostFilesVerified': len(audit['hostFiles']),
                            'toolFilesVerified': len(audit['tools']), 'classes': static['candidateClasses'],
                            'staticCounts': static['staticChecks']['counts'], 'errors': 0, 'unresolved': 0,
                            'freshReadbackClasses': len(static['freshReadbackEqual']),
                            'compileD8Assembly': static['compileD8Assembly'], 'historicalReplayRows': 1840,
                            'historicalReplayRejected': 0, 'fourLegacyOutputsByteEqual': True,
                            'realV4Rows': 0, 'runtimeVerified': False, 'ARTVerified': False},
    'method': {'reviewer': 'single independent review chat', 'axesPerformedSeparately': True,
               'subagentsUsed': False, 'reason': 'Explicit user prohibition on new chats/subagents',
               'comparison': 'Fixed five candidate files versus INPUT.json-bound production preimages; all candidate and host bytes also compared with their fixed Git commits.',
               'newTestsWrittenOrRun': False, 'networkRequests': 0, 'deviceActions': 0, 'releasePackagesBuilt': 0,
               'candidateOrProductionEdits': False, 'gitMutationCommands': False,
               'writeScope': HERE.relative_to(ROOT).as_posix()},
    'productionObservation': {'atStart': {'path': (HERE / 'PRODUCTION-AT-START.json').relative_to(ROOT).as_posix(),
                                         'sha256': sha(HERE / 'PRODUCTION-AT-START.json')},
                              'atClose': {'path': (HERE / 'PRODUCTION-AT-CLOSE.json').relative_to(ROOT).as_posix(),
                                          'sha256': sha(HERE / 'PRODUCTION-AT-CLOSE.json')},
                              'files': len(production), 'unchangedDuringReview': True,
                              'sharedGitMovedDuringReview': closing_git['headMovedDuringReview'] or closing_git['indexMovedDuringReview'],
                              'boundary': 'Production files are mutable context captured in dated snapshot files, not permanent immutable artifacts. No blanket claim that the shared Git index/HEAD remained unchanged.'},
    'immutableArtifacts': dict(sorted(immutable.items())),
    'remainingRuntimeValidation': ['Real v4 generation and mixed-log export after fix',
                                  'Cancellation, delayed old requests, retries and cache paths',
                                  'Exceptions, Unicode shape observations, queue and local I/O behavior',
                                  'ART and device behavior; lyric availability and visible rendering'],
    'nextAction': 'Mainline prepares a corrected immutable exporter candidate; re-review SPEC-01 before production adoption.'
}
write('REVIEW.json', review)
sealed = tree(HERE)
write('OUTPUT-SHA256.json', {'schemaVersion': 1, 'files': sealed,
      'reviewSha256': sha(HERE / 'REVIEW.json'), 'status': 'sealed-changes-requested',
      'boundary': 'This manifest seals this review directory only, excluding itself. Candidate and host immutable bindings are in REVIEW.json; dated production snapshots are not future production constraints.'})
print(json.dumps({'status': 'sealed-changes-requested', 'standardsFindings': 0, 'specFindings': 1, 'highestSeverity': 'P2',
                  'reviewSha256': sha(HERE / 'REVIEW.json'), 'sealSha256': sha(HERE / 'OUTPUT-SHA256.json'),
                  'sealedReviewFiles': len(sealed), 'productionFiles': len(production), 'productionUnchanged': True}))
