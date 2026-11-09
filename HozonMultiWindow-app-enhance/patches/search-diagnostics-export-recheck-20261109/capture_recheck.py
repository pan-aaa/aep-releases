"""Capture prior/repair bindings and current production without editing them."""
import json
import sys
from pathlib import Path
from recheck_common import *

require_runtime()
prior, prior_seal = prior_payload()
repair = repair_payload()
original_audit = read(PRIOR / 'INPUT-AUDIT.json')
python_sha = sha(Path(sys.executable))
assert python_sha == original_audit['tools']['python']['sha256']
java = {relative: row for relative, row in original_audit['candidateFiles'].items() if relative.startswith('java/')}
assert len(java) == 4
assert all(sha(CANDIDATE / relative) == row['sha256'] for relative, row in java.items())
index_path = Path(git('rev-parse', '--path-format=absolute', '--git-path', 'index'))
production = current_production()
write('PRODUCTION-AT-START.json', {'capturedAt': timestamp(), 'files': production,
      'scope': 'Read-only current target/metadata/scripts, excludes build/dist/__pycache__',
      'git': {'head': git('rev-parse', 'HEAD'), 'indexPath': str(index_path), 'indexSha256': sha(index_path)}})
write('INPUT-AUDIT.json', {'status': 'passed-input-binding',
      'priorReviewSha256': EXPECTED_PRIOR_REVIEW, 'priorSealSha256': EXPECTED_PRIOR_SEAL,
      'priorStrictSealVerifierPassedAfterMoveToSibling': True,
      'priorStrictVerifierResult': {'status': 'verified-sealed-changes-requested', 'reviewFiles': 91, 'immutableArtifacts': 218},
      'layoutCorrection': 'Per later user instruction, initial temporary child was preserved and moved to sibling patches/search-diagnostics-export-recheck-20261109/. Old strict verifier ran unchanged and passed after the move. Initial unsealed capture/helper versions are retained under layout-correction/. All current prior payload checks use its exact original file set, without exclusions.',
      'repairFiles': repair, 'repairSealSha256': sha(REPAIR / 'OUTPUT-SHA256.json'),
      'repairExporterSha256': EXPECTED_EXPORTER, 'unchangedFourJava': java,
      'python': {'path': sys.executable, 'sha256': python_sha},
      'inheritedStaticVerification': {'path': str((PRIOR / 'STATIC-VERIFICATION.json').relative_to(ROOT)),
          'sha256': sha(PRIOR / 'STATIC-VERIFICATION.json'), 'candidateClasses': 27,
          'methods': 140, 'invokes': 739, 'errors': 0, 'unresolved': 0,
          'reason': 'Four Java bytes and their generated/host/static evidence are unchanged; this repair changes only the Python exporter, so no repeated Java compile, D8, assembly or ART claim.'},
      'applicableAgents': [], 'writeScope': HERE.relative_to(ROOT).as_posix(),
      'boundary': 'Read-only hashes/provenance. No unit tests, parser fixture rows, network, devices, package build or Git mutation.'})
print(json.dumps({'status': 'passed-input-binding', 'repairFiles': len(repair), 'unchangedJava': len(java), 'productionFiles': len(production), 'repairSealSha256': sha(REPAIR / 'OUTPUT-SHA256.json')}))
