"""Static tool inspection receipt; never imports or executes production tools."""
from pathlib import Path
import ast
import hashlib
import json
import sys

OUT = Path(__file__).resolve().parent
ROOT = OUT.parent.parent
C = ROOT / 'patches/media-recovery-round2-20261118'
assert sys.dont_write_bytecode and not sys.flags.optimize

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

names = ['apply_candidate.py', 'generate.py', 'inspect_generated.py', 'validate_production.py', 'finalize_production.py', 'receive_generated_reviews.py', 'prepare_commit.py', 'prepare_tools.py', 'prepare_candidate.py']
for name in names:
    ast.parse((C / name).read_bytes(), filename=name)
adapt = json.loads((C / 'TOOL-ADAPTATIONS.json').read_bytes())
template = ROOT / adapt['sourceDirectory']
for name, digest in adapt['templatePins'].items():
    assert sha(template / name) == digest, name
for name in ['generate.py', 'validate_production.py']:
    assert (C / name).read_bytes() == (template / name).read_bytes(), name
text = (template / 'finalize_production.py').read_text('utf-8')
for old, new in adapt['finalizerReplacements']:
    assert text.count(old) == 1, old
    text = text.replace(old, new)
assert text.encode() == (C / 'finalize_production.py').read_bytes()
v = ROOT / 'patches/strict-app-owner-mainline-20261112/validate_production.py'
assert sha(v) == 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'
cfg = json.loads((ROOT / 'metadata/local-tools.json').read_bytes())
inputs = [C / name for name in names] + [C / 'TOOL-ADAPTATIONS.json', C / 'CANDIDATE.json', C / 'PLAN.md', C / 'NETA-TRACE.md']
inputs += [template / name for name in adapt['templatePins']]
inputs += [v, ROOT / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/CandidateAssembler.java', ROOT / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/platform_abi.py']
inputs += [ROOT / rel for rel in ['scripts/regenerate_features.py', 'scripts/regenerate_logging.py', 'scripts/smali_static_checks.py', 'scripts/release_contract.py', 'scripts/snapshot_log_methods.py', 'scripts/verify_release.py', 'metadata/local-tools.json', 'metadata/feature-generation.json']]
inputs += [ROOT / cfg['toolRoot'] / 'scripts' / name for name in ['RuntimeDex.java', 'aep_runtime.py']]
pins = [{'path': p.relative_to(ROOT).as_posix(), 'sha256': sha(p), 'bytes': p.stat().st_size} for p in sorted(set(inputs))]
result = {
    'axis': 'standards', 'stage': 'execution-tools-review', 'accepted': True,
    'P1': 0, 'P2': 0, 'P3': 0, 'findings': [], 'inputPins': pins,
    'assessment': [
        'Application requires both exact candidate source maps, zero findings, nonempty source pins and tool pins before its three production copies. Fixed HEAD, empty index, current generation, prior complete inventory, release-plan preimage and preservation hashes are checked.',
        'Generation calls unchanged production regenerate_features.py --install once in this driver; original fixed Python/JDK/SDK/D8 hashes, API 28, recursive class closure, stub exclusion and input stability remain enforced.',
        'Generated inspection keeps all 209 class contracts and all non-whitelisted fields/methods equal; only one private sessionDestroyed boolean and three named source methods are allowed. Existing synthetic accessors match one-to-one by complete body, with exactly two new bridges checked by complete instruction body and descriptor. Regex substitution is simultaneous to avoid cascaded renaming.',
        'Actual-host validation is byte-identical to the accepted preceding driver. Only its fixed generation report path and SHA are replaced; five assembly/readback commands, actual host/SDK member checks and strict canonical readback are retained. CandidateAssembler fixes Opcodes(28,-1) and assemble API 28.',
        'Generated review reception rechecks both tool and generated pin sets, matching generation SHA, ABI, all five command exits, complete readback and assembled DEX before metadata changes.',
        'Finalizer substitutions exactly reproduce TOOL-ADAPTATIONS.json. Only generation binding and reviewed cumulative after/method hashes change. Exact raw generated paths, all production input keys, three source paths, three preexisting unrelated files, version and reviewed=false are preserved by assertions.',
        'Commit preparation writes only a text manifest, constrains paths to project and explicit evidence directories, excludes validation binaries, checks exact production diff and preserves original unrelated dirty files. Root remains the only production/Git writer.'
    ],
    'limitations': ['Static tool source and adaptation review only; tools were not executed by this reviewer.', 'Actual generation/readback and final integration artifacts require a later generated reception.'],
    'fullApkBuilt': False, 'deviceOperations': 0, 'unitTestsRun': False, 'runtimeVerified': False,
}
with (OUT / 'TOOLS-REVIEW.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({'accepted': True, 'P1': 0, 'P2': 0, 'P3': 0, 'inputPins': len(pins), 'toolSha256': {name: sha(C / name) for name in names}}, ensure_ascii=False))
