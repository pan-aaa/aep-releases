"""Read-only independent source receipt; writes only this review directory."""
from pathlib import Path
import difflib
import hashlib
import json
import subprocess
import sys

OUT = Path(__file__).resolve().parent
ROOT = OUT.parent.parent
C = ROOT / 'patches/media-recovery-round2-20261118'
BASE = '6d196e80d714affd10e558d8325ba451e59f86a5'

def digest(data):
    return hashlib.sha256(data).hexdigest()

assert sys.dont_write_bytecode and not sys.flags.optimize
assert subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT).strip().decode() == BASE
receipt = json.loads((C / 'CANDIDATE.json').read_bytes())
assert receipt['baseCommit'] == BASE
assert len(receipt['sources']) == 3
diff = []
candidate_sources = {}
inputs = {}
for row in receipt['sources']:
    path = row['path']
    before = (C / 'before' / path).read_bytes()
    after = (C / row['candidatePath']).read_bytes()
    tracked = subprocess.check_output(['git', '-c', 'core.longpaths=true', 'show', BASE + ':HozonMultiWindow-app-enhance/' + path], cwd=ROOT)
    assert digest(before) == row['beforeSha256'] == digest(tracked), path
    assert digest(after) == row['afterSha256'], path
    assert (ROOT / path).read_bytes() == before, path
    candidate_sources[path] = digest(after)
    diff.extend(difflib.unified_diff(before.decode().splitlines(True), after.decode().splitlines(True), fromfile='a/' + path, tofile='b/' + path))
    inputs[(C / 'before' / path).relative_to(ROOT).as_posix()] = digest(before)
    inputs[(C / row['candidatePath']).relative_to(ROOT).as_posix()] = digest(after)
assert ''.join(diff).encode() == (C / 'candidate.diff').read_bytes()
for rel in ['PLAN.md', 'CANDIDATE.json', 'candidate.diff', 'prepare_candidate.py']:
    path = C / rel
    inputs[path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
for name in ['priorProductionInventory', 'authorPins']:
    row = receipt[name]
    assert digest((ROOT / row['path']).read_bytes()) == row['sha256']
    inputs[row['path']] = row['sha256']
for rel in ['docs/release-tools-implementation.md', 'docs/release-comparison-policy.md', 'docs/agent-operating-memory.md', 'docs/baseline-and-seams.md', 'docs/music-delegate-schema.md', 'docs/media-static-recovery-20261118.md', 'target/java/com/hozonauto/netahome/dockcard/media/sources/SelectionGuard.java', 'target/java/com/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner.java']:
    inputs[rel] = digest((ROOT / rel).read_bytes())
result = {
    'axis': 'standards',
    'stage': 'source-review',
    'baseCommit': BASE,
    'comparison': 'fixed before bytes to pinned candidate bytes; not a commit diff',
    'acceptedForStaticIntegration': True,
    'P1': 0, 'P2': 0, 'P3': 0, 'findings': [],
    'candidateSources': candidate_sources,
    'inputPins': inputs,
    'hardStandards': [
        'app-enhance/SKILL.md: existing build entry; Java is source of generated smali; no unit tests or device operations',
        'app-enhance/references/sop.md sections 1-3: exact source lineage, lifecycle/error/release paths, all generated classes and readback',
        'app-enhance/references/smali.md: exact replacement text and count; source-first regeneration; all generated inner classes; consistent API/opcode readback',
        'docs/release-tools-implementation.md lines 24-60: root generation after writers stop; exact report binding; exact changed files/methods; reviewed remains false before release approval',
        'docs/music-delegate-schema.md: passive two-second reconciliation is read-only and bounded'
    ],
    'hunkAssessment': [
        {'file': 'BrowserSession.java', 'hunks': ['49', '308'], 'assessment': 'Real callbacks are registered on the main Handler and recover only after valid(). New adapter must pass original start/gate/endpoint admission. Recovery is absent from publish(), netaState() and passive reconcileDelegated(). Attach tail submits only through SourceRuntime guard.'},
        {'file': 'NetaControls.java', 'hunks': ['33', '55', '248'], 'assessment': 'Terminal session destruction is recorded before invalidate. retryable requires already closed and not destroyed. Existing close cancels timeout/pending and releases controller callback, active-session listener and receiver before replacement. New instance has independent binding, nonce, request state and read-only startup queries.'},
        {'file': 'SourceRuntime.java', 'hunks': ['787'], 'assessment': 'Main-thread guard and delegateCurrent enforce exact owner, live desktop/card lease, attached holder, route and stamp before strict continuationSeed. No selection, transport command or polling is introduced.'},
        {'file': 'prepare_candidate.py', 'hunks': ['whole file'], 'assessment': 'Preparation stays under its own patch directory, checks HEAD and supplied baseline/candidate pins and exact single replacements, and preserves production. Integration and generated-output tools are reviewed separately before execution.'}
    ],
    'smellAssessment': 'All twelve supplied heuristics considered per changed hunk. No actionable new smell; two adapter construction statements repeat a concrete operation without creating a second admission algorithm. No speculative abstraction is warranted.',
    'applicableLocalStandardsSearch': 'No applicable AGENTS.md, CODING_STANDARDS* or CONTRIBUTING* found in E:/ ancestors or project tree; no project root README. Project generation/release and delegate documents used.',
    'limitations': ['Source-only static review; production generation, real host/SDK/API 28 readback and integration receipts pending.', 'No full APK, device/ADB, unit test or synthetic vehicle event was executed; no runtime behavior claimed.'],
    'fullApkBuilt': False, 'deviceOperations': 0, 'unitTestsRun': False, 'runtimeVerified': False,
}
for path, data in [('RESULT.json', result), ('SOURCE-PINS.json', {'baseCommit': BASE, 'inputPins': inputs})]:
    with (OUT / path).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
print(json.dumps({'acceptedForStaticIntegration': True, 'P1': 0, 'P2': 0, 'P3': 0, 'candidateSources': candidate_sources, 'inputPins': len(inputs)}, ensure_ascii=False))
