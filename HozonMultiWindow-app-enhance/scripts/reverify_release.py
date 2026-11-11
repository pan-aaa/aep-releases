"""Resume final verification for an unchanged artifact with an explicit repair freeze."""
from datetime import datetime
from pathlib import Path
import hashlib
import json
import os
import subprocess
import sys
import tempfile

from release_contract import ROOT, current_inputs, located, read_json, require, sha

ALLOWED = {'metadata/build-baseline.json', 'scripts/build_release.py', 'scripts/reverify_release.py'}
BASE_FREEZE = 'patches/mainline-lyrics-20261108/FREEZE.json'
BASE_FREEZE_SHA = 'ddf129fd33ddf1939b5dd58f2825bd4281c82de9e8b2d7ed2b06ff5a4253a143'


def inventory():
    values = {'target/decoded/' + p: s for p, s in current_inputs().items()}
    for root, glob in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        for path in sorted((ROOT / root).rglob(glob)):
            values[path.relative_to(ROOT).as_posix()] = sha(path)
    return dict(sorted(values.items()))


def tree_digest(path):
    values = {p.relative_to(path).as_posix(): sha(p) for p in sorted(path.rglob('*')) if p.is_file()}
    raw = json.dumps(values, sort_keys=True, separators=(',', ':')).encode()
    return {'sha256': hashlib.sha256(raw).hexdigest(), 'files': len(values)}


def validate(old_audit, freeze_path, plan_path):
    require(not sys.flags.optimize and Path.cwd() == ROOT, 'Wrong cwd or disabled assertions')
    config = read_json(ROOT / 'metadata/local-tools.json')
    require(Path(sys.executable).resolve() == Path(config['python']).resolve(), 'Use the configured Python')
    require(old_audit.parent == ROOT / '.work', 'Original audit must be a direct .work child')
    receipt = read_json(freeze_path)
    if freeze_path == ROOT / 'patches/verify-const16-v219-r2-20261111/FREEZE.json':
        return validate_v219_r2(old_audit, freeze_path, plan_path, config, receipt)
    if freeze_path == ROOT / 'patches/verify-const16-v219-20261111/FREEZE.json':
        return validate_v219(old_audit, freeze_path, plan_path, config, receipt)
    if freeze_path == ROOT / 'patches/verify-const4-v218-20261110/FREEZE.json':
        return validate_v218(old_audit, freeze_path, plan_path, config, receipt)
    if freeze_path == ROOT / 'patches/verify-fields-v213-20261109/FREEZE.json':
        return validate_v213(old_audit, freeze_path, plan_path, config, receipt)
    require(receipt['schemaVersion'] == 1 and receipt['frozen'] is True
            and receipt['scope'] == 'verification-only', 'Not an approved verification freeze')
    require(receipt['originalAudit'] == old_audit.relative_to(ROOT).as_posix(), 'Wrong original audit')
    require(receipt['baseFreeze'] == {'path': BASE_FREEZE, 'sha256': BASE_FREEZE_SHA}, 'Wrong original freeze')
    require(sha(ROOT / BASE_FREEZE) == BASE_FREEZE_SHA, 'Original freeze changed')
    original = read_json(ROOT / BASE_FREEZE)
    current = inventory()
    require(current == receipt['inputs'], 'Verification inputs changed after freeze')
    require(hashlib.sha256(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
            == receipt['inputSetSha256'], 'Verification freeze digest differs')
    changed = {p for p in original['inputs'].keys() | current.keys() if original['inputs'].get(p) != current.get(p)}
    require(changed == ALLOWED and set(receipt['changes']) == ALLOWED, 'Repair scope differs from exact file set')
    for path in ALLOWED:
        require(receipt['changes'][path] == {'beforeSha256': original['inputs'].get(path), 'afterSha256': current.get(path)}
                and current.get(path) is not None, 'Unreviewed verification file: ' + path)
    before_path = located('patches/verify-switch-20261108/build-baseline.before.json')
    require(sha(before_path) == original['inputs']['metadata/build-baseline.json'], 'Original baseline snapshot changed')
    old_baseline, new_baseline = read_json(before_path), read_json(ROOT / 'metadata/build-baseline.json')
    require(dict(new_baseline, normalizedSource=old_baseline['normalizedSource']) == old_baseline,
            'Baseline repair changed fields other than normalizedSource')
    require(new_baseline['normalizedSource'] == located('patches/verify-switch-20261108/normalized.py').read_text(encoding='utf-8'),
            'Normalizer differs from reviewed source')
    for path, expected in [*original['evidence'].items(), *receipt['evidence'].items()]:
        require(sha(located(path)) == expected, 'Verification evidence changed: ' + path)
    require(tree_digest(old_audit) == receipt['originalAuditTree'], 'Original failure audit changed')
    old_inv = read_json(old_audit / 'invocation.json')
    old_entry = read_json(old_audit / 'entry-result.json')
    old_build = read_json(old_audit / 'build-result.json')
    require(old_entry['buildExitCode'] == 0 and old_entry['finalVerificationExitCode'] == 1
            and old_entry['exitCode'] == 1 and old_build['exitCode'] == 0, 'Not the recorded final-check failure')
    require(old_inv['buildId'] == old_entry['buildId'] == old_build['buildId'] == receipt['buildId'], 'Build ID differs')
    require(old_inv['releasePlan'] == plan_path and sha(located(plan_path)) == old_inv['releasePlanSha256'], 'Plan changed')
    require(old_build['artifacts'] == receipt['artifacts'] and len(receipt['artifacts']) == 4, 'Artifact receipt differs')
    for item in receipt['artifacts']:
        path = Path(item['path']).resolve()
        require(path.parent == ROOT / 'out' and path.is_file() and sha(path) == item['sha256']
                and path.stat().st_size == item['size'], 'Original artifact changed: ' + str(path))
    # Preserve the original protection map. Only the enumerated old->new values
    # may change; all other entries are compared with their original values.
    protected = dict(old_inv['protectedHashes'])
    seen = set()
    for text, expected in old_inv['protectedHashes'].items():
        path = Path(text).resolve()
        relative = path.relative_to(ROOT).as_posix()
        if relative in ALLOWED:
            change = receipt['changes'][relative]
            require(expected == change['beforeSha256'] and sha(path) == change['afterSha256'], 'Old protection mismatch')
            protected[text] = change['afterSha256']
            seen.add(relative)
        else:
            require(sha(path) == expected, 'Original protected input changed: ' + relative)
    for relative in ALLOWED - seen:
        change = receipt['changes'][relative]
        require(change['beforeSha256'] is None and relative not in original['inputs'], 'Missing old protected input')
        protected[str(ROOT / relative)] = change['afterSha256']
    # Anchor new freeze/evidence too, so edits during final verification fail.
    for path in [freeze_path, ROOT / BASE_FREEZE, *[located(p) for p in receipt['evidence']]]:
        protected[str(path)] = sha(path)
    return config, receipt, old_inv, protected


def validate_v213(old_audit, freeze_path, plan_path, config, receipt):
    # Separate immutable contract for this artifact; historical V212 repair stays exact.
    base_path = ROOT / 'patches/music-ui-next-20261109/FREEZE.json'
    require(sha(base_path) == '04e20b7c9723b1f80a1dab250cb8eaba1d16362f0a484b1ef8b799ee34981c84', 'V213 base freeze changed')
    original = read_json(base_path)
    allowed = {'scripts/verify_release.py', 'scripts/reverify_release.py'}
    require(receipt['schemaVersion'] == 1 and receipt['frozen'] is True and receipt['scope'] == 'verification-only', 'Unapproved repair')
    require(receipt['baseFreeze'] == {'path': base_path.relative_to(ROOT).as_posix(), 'sha256': sha(base_path)}, 'Wrong repair base')
    require(old_audit == ROOT / '.work/release-20261109T114544206' and receipt['originalAudit'] == old_audit.relative_to(ROOT).as_posix(), 'Wrong failed audit')
    require(receipt['buildId'] == 'multiwindow-05.33.33-20261109-114613430', 'Wrong artifact')
    current = inventory()
    require(current == receipt['inputs'], 'Repair inputs changed')
    require(hashlib.sha256(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == receipt['inputSetSha256'], 'Repair digest differs')
    changed = {p for p in original['inputs'].keys() | current.keys() if original['inputs'].get(p) != current.get(p)}
    require(changed == allowed == set(receipt['changes']), 'Repair exceeds two verifier files')
    review = read_json(located(receipt['independentReview']['path']))
    require(sha(located(receipt['independentReview']['path'])) == receipt['independentReview']['sha256'] and review['status'] == 'passed' and review['inputs'] == current, 'Repair review differs')
    for relative in allowed:
        require(receipt['changes'][relative] == {'beforeSha256': original['inputs'][relative], 'afterSha256': current[relative]}, 'Repair delta differs')
        before = ROOT / 'patches/verify-fields-v213-20261109' / (Path(relative).name + '.before')
        require(sha(before) == original['inputs'][relative], 'Repair baseline snapshot changed')
    # Original application freeze contains sealed sibling specs evidence. Its
    # immutable manifest hash is pinned above; keep the original resolution rule.
    for relative, expected in original['evidence'].items():
        require(sha(ROOT / relative) == expected, 'Original frozen evidence changed: ' + relative)
    for relative, expected in [*receipt['evidence'].items(), *review['artifacts'].items()]:
        require(sha(located(relative)) == expected, 'Repair evidence changed: ' + relative)
    require(tree_digest(old_audit) == receipt['originalAuditTree'], 'Failure audit changed')
    old_inv = read_json(old_audit / 'invocation.json')
    old_entry = read_json(old_audit / 'entry-result.json')
    old_build = read_json(old_audit / 'build-result.json')
    require(old_entry['buildExitCode'] == old_build['exitCode'] == 0 and old_entry['finalVerificationExitCode'] == old_entry['exitCode'] == 1, 'Original failure differs')
    require(old_inv['buildId'] == old_entry['buildId'] == old_build['buildId'] == receipt['buildId'], 'Build identity differs')
    require(old_inv['releasePlan'] == plan_path and sha(located(plan_path)) == old_inv['releasePlanSha256'], 'Release plan changed')
    require(old_build['artifacts'] == receipt['artifacts'] and len(receipt['artifacts']) == 4, 'Artifact set differs')
    for item in receipt['artifacts']:
        path = Path(item['path']).resolve()
        require(path.parent == ROOT/'out' and path.stat().st_size == item['size'] and sha(path) == item['sha256'], 'Artifact changed')
    protected = dict(old_inv['protectedHashes'])
    require(allowed <= {Path(p).relative_to(ROOT).as_posix() for p in protected}, 'Verifier protection missing')
    for name, expected in list(protected.items()):
        relative = Path(name).relative_to(ROOT).as_posix()
        if relative in allowed:
            require(expected == original['inputs'][relative] and sha(Path(name)) == current[relative], 'Verifier preimage differs')
            protected[name] = current[relative]
        else: require(sha(Path(name)) == expected, 'Original protected input changed: ' + relative)
    for path in [freeze_path, base_path, located(receipt['independentReview']['path']), *[located(p) for p in receipt['evidence']], *[located(p) for p in review['artifacts']]]:
        protected[str(path)] = sha(path)
    return config, receipt, old_inv, protected



def validate_v218(old_audit, freeze_path, plan_path, config, receipt):
    # Exact V218-only resumption. Historical V212/V213 contracts stay unchanged.
    base_path = ROOT / 'patches/v218-mainline-integration-20261110/FREEZE.json'
    base_sha = 'd0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018'
    allowed = {'scripts/verify_release.py', 'scripts/reverify_release.py'}
    require(sha(base_path) == base_sha, 'V218 application freeze changed')
    original = read_json(base_path)
    require(original['frozen'] is True and original['revision'] == 'V2.0.18'
            and original['buildOwnerThread'] == '01a1b52c-b023-7ea1-a393-445e36c96569',
            'Wrong V218 application freeze or builder')
    require(receipt['schemaVersion'] == 1 and receipt['frozen'] is True
            and receipt['scope'] == 'verification-only', 'Unapproved V218 verification freeze')
    require(receipt['baseFreeze'] == {'path': base_path.relative_to(ROOT).as_posix(), 'sha256': base_sha},
            'Wrong V218 repair base')
    require(old_audit == ROOT / '.work/release-20261110T204757016'
            and receipt['originalAudit'] == old_audit.relative_to(ROOT).as_posix(), 'Wrong V218 failed audit')
    require(receipt['buildId'] == 'multiwindow-05.33.33-20261110-204843727', 'Wrong V218 artifact')
    current = inventory()
    require(current == receipt['inputs'], 'V218 verification inputs changed')
    require(hashlib.sha256(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
            == receipt['inputSetSha256'], 'V218 verification input digest differs')
    changed = {p for p in original['inputs'].keys() | current.keys() if original['inputs'].get(p) != current.get(p)}
    require(changed == allowed == set(receipt['changes']), 'V218 repair exceeds two verifier files')
    for relative in allowed:
        require(receipt['changes'][relative] == {'beforeSha256': original['inputs'][relative],
                                                'afterSha256': current[relative]}, 'V218 repair delta differs')
        before = ROOT / 'patches/v218-final-method-mismatch-independent-20261110/sources' / relative
        require(sha(before) == original['inputs'][relative], 'V218 verifier preimage changed')
    # The exact frozen input delta also preserves build-baseline.json, Java,
    # decoded resources, identity, generated classes, plan and every application input.
    require(sha(ROOT / 'metadata/build-baseline.json') == original['inputs']['metadata/build-baseline.json'],
            'Historical normalizer or baseline changed')
    review_path = located(receipt['independentReview']['path'])
    require(sha(review_path) == receipt['independentReview']['sha256'], 'V218 repair review changed')
    review = read_json(review_path)
    require(review['status'] == 'passed' and review['verificationOnlyReview'] is True
            and review['revision'] == 'V2.0.18' and review['inputs'] == current
            and review['baseFreeze'] == receipt['baseFreeze']
            and review['buildId'] == receipt['buildId']
            and review['changes'] == receipt['changes'], 'Wrong V218 repair review')
    for axis in ('standards', 'spec', 'tools'):
        result = review[axis]
        require(result['status'] == 'passed' and result['findingCount'] == 0 and result['findings'] == [],
                'Open V218 verifier repair ' + axis + ' findings')
    require(bool(receipt['evidence']) and bool(review['artifacts'])
            and not ((set(receipt['evidence']) | set(review['artifacts'])) & current.keys()),
            'V218 review evidence must be immutable, not production paths')
    for relative, expected in [*original['evidence'].items(), *receipt['evidence'].items(), *review['artifacts'].items()]:
        require(sha(located(relative)) == expected, 'V218 frozen evidence changed: ' + relative)
    audit_tree = {'sha256': 'a287a12d751d62580451b19c026b6689e487208e06dfb92e3cada8448bd5c903', 'files': 22505}
    tree_receipt_path = ROOT / 'patches/v218-sr-position-diagnostics-release-20261110/ORIGINAL-AUDIT-TREE.json'
    tree_map_path = ROOT / 'patches/v218-sr-position-diagnostics-release-20261110/ORIGINAL-AUDIT-FILES.json'
    require(sha(tree_receipt_path) == '1466b4576c4f388f34f4f8b67409f35fceb80f0666a29e3ffda783b5ecbca228'
            and sha(tree_map_path) == '334eaf9548fe6ad10a364b48be457ad220485f9821e35776a3d7b0669aaafb40',
            'V218 original failure tree receipts changed')
    captured_tree = read_json(tree_receipt_path)
    require(captured_tree['originalAudit'] == old_audit.relative_to(ROOT).as_posix()
            and captured_tree['originalAuditTree'] == audit_tree
            and captured_tree['totalBytes'] == 245096516, 'Wrong captured V218 failure tree')
    require(receipt['originalAuditTree'] == audit_tree and tree_digest(old_audit) == audit_tree,
            'Original V218 failure audit changed')
    old_inv = read_json(old_audit / 'invocation.json')
    old_entry = read_json(old_audit / 'entry-result.json')
    old_build = read_json(old_audit / 'build-result.json')
    require(old_entry['buildExitCode'] == old_build['exitCode'] == 0
            and old_entry['finalVerificationExitCode'] == old_entry['exitCode'] == 1, 'Original V218 failure differs')
    require(old_inv['buildId'] == old_entry['buildId'] == old_build['buildId'] == receipt['buildId'], 'V218 build identity differs')
    require(old_inv['releasePlan'] == plan_path == 'metadata/release-plan.json'
            and sha(located(plan_path)) == old_inv['releasePlanSha256'], 'V218 release plan changed')
    # Bind all four original outputs, including APK/AEP/record/sidecar, with exact
    # names, sizes and hashes. No new build or substituted output is accepted.
    expected_artifacts = {
        'multiwindow-05.33.33-20261110-204843727.aep.json': (1228, 'f512a0671d842c913a74cc1a9dbcf68f1cd0c1a4a0382e586c6fd6c46a397278'),
        'multiwindow-05.33.33-20261110-204843727.apk': (207284230, '2395cecf4729b7f77d30dd5f575c28798318eb3ca7a97eaae4c19fb862d7a00e'),
        'multiwindow-05.33.33-20261110-204843727.json': (2164266, '276aca9158f2dc21188c1e50ddd767162c5cede4040f51212c07600e09ae01b3'),
        '多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1110-2048.aep': (207297798, 'd65a3efae9c12528a6c204b7b19d7942aedb74539f3ac24569e9a98e22f8cf5a'),
    }
    require(old_build['artifacts'] == receipt['artifacts'] and len(receipt['artifacts']) == 4, 'V218 artifact receipt differs')
    artifact_names = set()
    for item in receipt['artifacts']:
        path = Path(item['path']).resolve()
        require(path.parent == ROOT / 'out' and path.name not in artifact_names
                and path.name in expected_artifacts, 'Unexpected V218 artifact path')
        artifact_names.add(path.name)
        size, digest = expected_artifacts[path.name]
        require(item['size'] == size and item['sha256'] == digest
                and path.stat().st_size == size and sha(path) == digest, 'V218 original artifact changed')
    require(artifact_names == set(expected_artifacts), 'V218 artifact set differs')
    protected = dict(old_inv['protectedHashes'])
    require(allowed <= {Path(p).relative_to(ROOT).as_posix() for p in protected}, 'V218 verifier protection missing')
    for name, expected in list(protected.items()):
        relative = Path(name).relative_to(ROOT).as_posix()
        if relative in allowed:
            require(expected == original['inputs'][relative] and sha(Path(name)) == current[relative],
                    'V218 verifier protection differs')
            protected[name] = current[relative]
        else:
            require(sha(Path(name)) == expected, 'Original V218 protected input changed: ' + relative)
    # Protect every old and new immutable proof during the full resumed verifier.
    evidence = dict(original['evidence'])
    for extra in (receipt['evidence'], review['artifacts']):
        for relative, expected in extra.items():
            require(relative not in evidence or evidence[relative] == expected, 'V218 evidence hash conflict')
            evidence[relative] = expected
    for path in [freeze_path, base_path, review_path, tree_receipt_path, tree_map_path, *[located(p) for p in evidence]]:
        protected[str(path)] = sha(path)
    return config, receipt, old_inv, protected


def validate_v219(old_audit, freeze_path, plan_path, config, receipt):
    # V219-only verification repair; all prior contracts and public run remain exact.
    base_relative = 'patches/sr-routing-release-tools-preparation-r3-20261111/execution/FREEZE.json'
    base_sha = 'fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e'
    failure_relative = 'patches/v219-sr-routing-diagnostics-release-20261111/FAILED-SHA256.json'
    failure_sha = 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19'
    failure_receipt_relative = 'patches/v219-sr-routing-diagnostics-release-20261111/FAILED-RELEASE-RECEIPT.json'
    failure_receipt_sha = '0b7267539f856c0eb8cdfb05aed4b15c1189a1c6868862ca873208248e25dd1d'
    candidate_relative = 'patches/v219-const16-verifier-candidate-20261111/SHA256.json'
    allowed = {'scripts/verify_release.py', 'scripts/reverify_release.py'}
    require(sha(located(base_relative)) == base_sha, 'V219 application freeze changed')
    original = read_json(located(base_relative))
    require(original['frozen'] and original['revision'] == 'V2.0.19'
            and original['sourceCommit'] == '8ed11729774718b6899806a2a092b7f05208b13a'
            and original['inputSetSha256'] == 'ccb280ca7b96d20ab76326108f5bffdfa39b9f96149327442de7b4d328c8cc0c'
            and original['buildOwnerThread'] == '01a1b52c-b023-7ea1-a393-445e36c96569', 'Wrong V219 frozen application')
    require(old_audit == ROOT / '.work/release-20261111T022726137'
            and receipt['originalAudit'] == old_audit.relative_to(ROOT).as_posix(), 'Wrong V219 failed audit')
    require(receipt['schemaVersion'] == 1 and receipt['frozen'] is True
            and receipt['scope'] == 'verification-only' and receipt['revision'] == 'V2.0.19', 'Unapproved V219 repair')
    require(receipt['baseFreeze'] == {'path': base_relative, 'sha256': base_sha}
            and receipt['buildId'] == 'multiwindow-05.33.33-20261111-022802529', 'Wrong V219 repair base/artifact')
    current = inventory()
    require(current == receipt['inputs'], 'V219 verification input inventory changed')
    require(hashlib.sha256(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
            == receipt['inputSetSha256'], 'V219 verification inventory digest differs')
    changed = {p for p in original['inputs'].keys() | current.keys() if original['inputs'].get(p) != current.get(p)}
    require(changed == allowed == set(receipt['changes']), 'V219 repair exceeds exact two verifier files')
    candidate_reference = receipt['candidateManifest']
    require(candidate_reference['path'] == candidate_relative
            and sha(located(candidate_relative)) == candidate_reference['sha256'], 'V219 candidate seal differs')
    candidate_manifest = read_json(located(candidate_relative))
    require(candidate_manifest['scope'] == 'verification-only-candidate'
            and candidate_manifest['releaseAccepted'] is False, 'Wrong V219 candidate manifest')
    candidate_path = located('patches/v219-const16-verifier-candidate-20261111/CANDIDATE.json')
    require(candidate_manifest['files'][candidate_path.relative_to(ROOT).as_posix()]['sha256'] == sha(candidate_path),
            'V219 candidate contract is not sealed')
    candidate = read_json(candidate_path)
    require(candidate['changes'] == receipt['changes'] and set(candidate['changes']) == allowed,
            'V219 repair differs from fixed candidate')
    for relative in allowed:
        require(receipt['changes'][relative] == {'beforeSha256': original['inputs'][relative],
                                                'afterSha256': current[relative]}, 'V219 verifier delta differs')
        source = located('patches/v219-const16-verifier-candidate-20261111/before/' + relative)
        proposed = located('patches/v219-const16-verifier-candidate-20261111/candidate/' + relative)
        require(sha(source) == original['inputs'][relative] and sha(proposed) == current[relative],
                'V219 fixed verifier before/after differs')
    require(sha(ROOT / 'metadata/build-baseline.json') == original['inputs']['metadata/build-baseline.json'],
            'V219 historical normalizer changed')
    review_path = located(receipt['independentReview']['path'])
    require(sha(review_path) == receipt['independentReview']['sha256'], 'V219 independent review changed')
    review = read_json(review_path)
    require(review['status'] == 'passed' and review['verificationOnlyReview'] is True
            and review['revision'] == 'V2.0.19' and review['inputs'] == current
            and review['baseFreeze'] == receipt['baseFreeze'] and review['buildId'] == receipt['buildId']
            and review['changes'] == receipt['changes'] and review['candidateManifest'] == candidate_reference,
            'Wrong V219 verification repair review')
    for axis in ('standards', 'spec', 'tools'):
        result = review[axis]
        require(result['status'] == 'passed' and result['findingCount'] == 0 and result['findings'] == [],
                'Open V219 verifier repair ' + axis + ' findings')
    require(bool(receipt['evidence']) and bool(review['artifacts'])
            and not ((set(receipt['evidence']) | set(review['artifacts'])) & current.keys()),
            'V219 review evidence must be immutable')
    mandatory = {candidate_relative: candidate_reference['sha256'],
                 candidate_path.relative_to(ROOT).as_posix(): sha(candidate_path),
                 failure_relative: failure_sha, failure_receipt_relative: failure_receipt_sha}
    comparison_relative = 'patches/v219-const16-verifier-candidate-20261111/FROZEN-METHOD-COMPARISON.json'
    comparison_expected = candidate_manifest['files'][comparison_relative]['sha256']
    mandatory[comparison_relative] = comparison_expected
    require(all(review['artifacts'].get(p) == h for p, h in mandatory.items()), 'V219 review omits mandatory proofs')
    comparison = read_json(located(comparison_relative))
    require(sha(located(comparison_relative)) == comparison_expected and comparison['status'] == 'passed'
            and comparison['classes'] == 184 and comparison['methods'] == 1631
            and comparison['originalMismatchingMethods'] == 5 and comparison['closedLiteralPairs'] == 18
            and comparison['candidateMismatchingMethods'] == 0 and comparison['otherNormalizedLinesChanged'] == 0,
            'V219 candidate lacks complete frozen-method comparison')
    require(sha(located(failure_relative)) == failure_sha
            and sha(located(failure_receipt_relative)) == failure_receipt_sha, 'V219 failure evidence changed')
    failure_manifest = read_json(located(failure_relative))
    failure_receipt = read_json(located(failure_receipt_relative))
    require(failure_manifest['releaseAccepted'] is False and failure_receipt['releaseAccepted'] is False
            and failure_receipt['exitCodes'] == {'preFreeze': 0, 'build': 0, 'finalVerification': 1,
                                               'entry': 1, 'postFreeze': 0, 'driver': 1}, 'V219 failure status changed')
    prefix = old_audit.relative_to(ROOT).as_posix() + '/'
    expected_audit = {p[len(prefix):]: row for p, row in failure_manifest['files'].items() if p.startswith(prefix)}
    actual_audit = {p.relative_to(old_audit).as_posix(): p for p in old_audit.rglob('*') if p.is_file()}
    require(expected_audit and actual_audit.keys() == expected_audit.keys(), 'V219 old audit file set changed')
    audit_hashes = {}
    for relative, path in actual_audit.items():
        row = expected_audit[relative]
        require(path.stat().st_size == row['sizeBytes'] and sha(path) == row['sha256'], 'V219 old audit changed')
        audit_hashes[relative] = row['sha256']
    audit_tree = {'sha256': hashlib.sha256(json.dumps(audit_hashes, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
                  'files': len(audit_hashes)}
    require(receipt['originalAuditTree'] == audit_tree and not (old_audit / 'final-verification.json').exists(),
            'V219 failure audit tree or terminal status changed')
    old_inv = read_json(old_audit / 'invocation.json')
    old_entry = read_json(old_audit / 'entry-result.json')
    old_build = read_json(old_audit / 'build-result.json')
    require(old_build['exitCode'] == old_entry['buildExitCode'] == 0
            and old_entry['exitCode'] == old_entry['finalVerificationExitCode'] == 1, 'V219 original exits differ')
    require(old_inv['buildId'] == old_entry['buildId'] == old_build['buildId'] == receipt['buildId'], 'V219 original build differs')
    require(old_inv['releasePlan'] == plan_path == 'metadata/release-plan.json'
            and sha(located(plan_path)) == old_inv['releasePlanSha256'], 'V219 plan changed')
    expected_artifacts = {
        'multiwindow-05.33.33-20261111-022802529.apk': (207300614, '950baec6ca30e1ea9da466b1f5517efdb6456a0ad687e5b3014e851df8ec2aec'),
        '多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1111-0228.aep': (207314449, '42a02fdcda41a1248991f1e2b4c0f2c56b4f6dabc6a096b1b6ccc95adb31f672'),
        'multiwindow-05.33.33-20261111-022802529.json': (2165491, 'a456d3dd88b51f71f4800013eb6fb907b98c80a5dab8dcf3e512ce86579910ce'),
        'multiwindow-05.33.33-20261111-022802529.aep.json': (1228, 'a819e37ebbd6300147c9aba40b7a28caca1e74443fca70ddfa165577773d9670'),
    }
    require(old_build['artifacts'] == receipt['artifacts'] and len(receipt['artifacts']) == 4, 'V219 artifact receipt differs')
    names = set()
    for row in receipt['artifacts']:
        path = Path(row['path']).resolve()
        require(path.parent == ROOT / 'out' and path.name not in names and path.name in expected_artifacts,
                'Unexpected V219 artifact')
        names.add(path.name)
        size, digest = expected_artifacts[path.name]
        require(row['size'] == size and row['sha256'] == digest
                and path.stat().st_size == size and sha(path) == digest, 'V219 signed artifact changed')
    require(names == set(expected_artifacts), 'V219 artifact set differs')
    evidence = {}
    for mapping in (original['evidence'], receipt['evidence'], review['artifacts'], mandatory):
        for relative, expected in mapping.items():
            require(relative not in evidence or evidence[relative] == expected, 'V219 evidence digest conflict')
            evidence[relative] = expected
    candidate_prefix = 'patches/v219-const16-verifier-candidate-20261111/'
    for relative, row in candidate_manifest['files'].items():
        path = located(relative)
        require(relative.startswith(candidate_prefix) and path.stat().st_size == row['sizeBytes']
                and sha(path) == row['sha256'], 'V219 candidate payload changed')
        require(relative not in evidence or evidence[relative] == row['sha256'], 'V219 candidate evidence conflict')
        evidence[relative] = row['sha256']
    protected = dict(old_inv['protectedHashes'])
    require(allowed <= {Path(p).relative_to(ROOT).as_posix() for p in protected}, 'V219 verifier protection missing')
    for text, expected in list(protected.items()):
        path = Path(text)
        relative = path.relative_to(ROOT).as_posix()
        if relative in allowed:
            require(expected == original['inputs'][relative] and sha(path) == current[relative], 'V219 verifier protection differs')
            protected[text] = current[relative]
        else:
            require(sha(path) == expected, 'V219 protected input changed: ' + relative)
    for relative, expected in evidence.items():
        path = located(relative)
        require(sha(path) == expected, 'V219 fixed evidence changed: ' + relative)
        key = str(path)
        require(key not in protected or protected[key] == expected, 'V219 protected evidence conflict')
        protected[key] = expected
    for path in (freeze_path, located(base_relative), review_path):
        protected[str(path)] = sha(path)
    require(inventory() == current, 'V219 production drift during validation')
    return config, receipt, old_inv, protected


def resolve_v219_historical_evidence(original, current, bindings):
    # One fixed historical witness; every other logical row keeps its physical path and check.
    logical = 'scripts/reverify_release.py'
    prior_relative = 'patches/v219-const16-verifier-candidate-20261111/SHA256.json'
    prior_sha = '20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2'
    witness_relative = 'patches/v219-const16-verifier-candidate-20261111/before/scripts/reverify_release.py'
    historical_sha = '1c8a75095ccb715518d1c02b046db266047f99940e4e8b5a78a8fb08290befdf'
    require(sha(located(prior_relative)) == prior_sha, 'V219 R2 historical witness manifest changed')
    prior = read_json(located(prior_relative))
    witness_row = prior['files'][witness_relative]
    require(witness_row['sha256'] == historical_sha, 'V219 R2 witness is not the original before')
    expected_binding = {logical: {'origin': 'baseFreeze.evidence', 'logicalPath': logical,
        'historicalSha256': historical_sha,
        'beforeWitness': {'path': witness_relative, 'sha256': historical_sha, 'sizeBytes': witness_row['sizeBytes']},
        'witnessManifest': {'path': prior_relative, 'sha256': prior_sha}}}
    require(bindings == expected_binding, 'V219 R2 historical binding exceeds exact witness')
    require(len(original['evidence']) == 1253
            and len(original['evidence'].keys() & original['inputs'].keys()) == 9,
            'V219 R2 historical evidence coverage differs')
    conflicts = {p for p in original['evidence'].keys() & current.keys()
                 if original['evidence'][p] != current[p]}
    require(conflicts == {logical} and set(bindings) == conflicts,
            'V219 R2 requires exactly the actual historical reverify conflict')
    require(original['evidence'][logical] == original['inputs'][logical] == historical_sha
            and current[logical] != historical_sha, 'V219 R2 historical/current binding differs')
    witness = located(witness_relative)
    require(witness.stat().st_size == witness_row['sizeBytes'] and sha(witness) == historical_sha,
            'V219 R2 original before witness changed')
    resolved, coverage = {}, {}
    for relative, expected in original['evidence'].items():
        physical = witness_relative if relative == logical else relative
        require(physical not in resolved or resolved[physical] == expected,
                'V219 R2 historical physical evidence conflict')
        resolved[physical] = expected
        coverage[relative] = {'path': physical, 'sha256': expected}
    require(coverage.keys() == original['evidence'].keys()
            and all(coverage[p]['sha256'] == h for p, h in original['evidence'].items())
            and len(resolved) == len(coverage) == 1253, 'V219 R2 historical evidence row lost')
    require(all(coverage[p]['path'] == p for p in original['evidence'] if p != logical),
            'V219 R2 unrelated historical evidence was redirected')
    return resolved, coverage


def validate_v219_r2(old_audit, freeze_path, plan_path, config, receipt):
    # R2 preserves the complete R1 gate and routes; historical before evidence is resolved separately.
    base_relative = 'patches/sr-routing-release-tools-preparation-r3-20261111/execution/FREEZE.json'
    base_sha = 'fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e'
    failure_relative = 'patches/v219-sr-routing-diagnostics-release-20261111/FAILED-SHA256.json'
    failure_sha = 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19'
    failure_receipt_relative = 'patches/v219-sr-routing-diagnostics-release-20261111/FAILED-RELEASE-RECEIPT.json'
    failure_receipt_sha = '0b7267539f856c0eb8cdfb05aed4b15c1189a1c6868862ca873208248e25dd1d'
    candidate_relative = 'patches/v219-evidence-gate-r2-implementation-20261111/SHA256.json'
    allowed = {'scripts/verify_release.py', 'scripts/reverify_release.py'}
    require(sha(located(base_relative)) == base_sha, 'V219 application freeze changed')
    original = read_json(located(base_relative))
    require(original['frozen'] and original['revision'] == 'V2.0.19'
            and original['sourceCommit'] == '8ed11729774718b6899806a2a092b7f05208b13a'
            and original['inputSetSha256'] == 'ccb280ca7b96d20ab76326108f5bffdfa39b9f96149327442de7b4d328c8cc0c'
            and original['buildOwnerThread'] == '01a1b52c-b023-7ea1-a393-445e36c96569', 'Wrong V219 frozen application')
    require(old_audit == ROOT / '.work/release-20261111T022726137'
            and receipt['originalAudit'] == old_audit.relative_to(ROOT).as_posix(), 'Wrong V219 failed audit')
    require(receipt['schemaVersion'] == 1 and receipt['frozen'] is True
            and receipt['scope'] == 'verification-only' and receipt['revision'] == 'V2.0.19', 'Unapproved V219 repair')
    require(receipt['baseFreeze'] == {'path': base_relative, 'sha256': base_sha}
            and receipt['buildId'] == 'multiwindow-05.33.33-20261111-022802529', 'Wrong V219 repair base/artifact')
    r1_reference = {'path': 'patches/verify-const16-v219-20261111/FREEZE.json',
                    'sha256': 'bc7dacb3b4c1aa0aec2565eea00e5021c9191adda9d815316c834fc1f615f2f8'}
    failed_precheck_reference = {'path': 'patches/verify-const16-v219-20261111/PREFLIGHT-FAILED.json',
                                'sha256': '82c598ba7db962ba3db21dce98f822b176e00cc9e2055af744b8e38539fb17f6'}
    require(receipt['preservedR1Freeze'] == r1_reference and receipt['failedPrecheck'] == failed_precheck_reference,
            'V219 R2 does not preserve exact R1 failure')
    require(sha(located(r1_reference['path'])) == r1_reference['sha256']
            and sha(located(failed_precheck_reference['path'])) == failed_precheck_reference['sha256'],
            'V219 R2 preserved R1 proof changed')
    r1 = read_json(located(r1_reference['path']))
    precheck = read_json(located(failed_precheck_reference['path']))
    require(precheck['exitCode'] == 1 and precheck['rootSession'] == 88631
            and precheck['terminalChunk'] == '70472e' and precheck['fullEntryStarted'] is False,
            'V219 R2 original preflight failure changed')
    current = inventory()
    require({p for p in r1['inputs'].keys() | current.keys() if r1['inputs'].get(p) != current.get(p)}
            == {'scripts/reverify_release.py'}
            and r1['inputs']['scripts/reverify_release.py'] == 'dd2e72ff06e1d08dd6d3257c6ab22bb31c187b33e257062ffd855f2f5400f932'
            and current['scripts/verify_release.py'] == 'c67a6ffa0c381e15bc3d65790064e0b291bc698f1a14f2f9200eca0160bb8073',
            'V219 R2 incremental repair exceeds reverify gate')
    require(current == receipt['inputs'], 'V219 verification input inventory changed')
    require(hashlib.sha256(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
            == receipt['inputSetSha256'], 'V219 verification inventory digest differs')
    changed = {p for p in original['inputs'].keys() | current.keys() if original['inputs'].get(p) != current.get(p)}
    require(changed == allowed == set(receipt['changes']), 'V219 repair exceeds exact two verifier files')
    candidate_reference = receipt['candidateManifest']
    require(candidate_reference['path'] == candidate_relative
            and sha(located(candidate_relative)) == candidate_reference['sha256'], 'V219 candidate seal differs')
    candidate_manifest = read_json(located(candidate_relative))
    require(candidate_manifest['scope'] == 'verification-only-candidate'
            and candidate_manifest['releaseAccepted'] is False, 'Wrong V219 candidate manifest')
    candidate_path = located('patches/v219-evidence-gate-r2-implementation-20261111/CANDIDATE.json')
    require(candidate_manifest['files'][candidate_path.relative_to(ROOT).as_posix()]['sha256'] == sha(candidate_path),
            'V219 candidate contract is not sealed')
    candidate = read_json(candidate_path)
    require(candidate['changes'] == receipt['changes'] and set(candidate['changes']) == allowed,
            'V219 repair differs from fixed candidate')
    require(candidate['preservedR1Freeze'] == r1_reference and candidate['failedPrecheck'] == failed_precheck_reference
            and candidate['historicalEvidenceBindings'] == receipt['historicalEvidenceBindings']
            and candidate['incrementalChanges'] == {'scripts/reverify_release.py': {
                'beforeSha256': r1['inputs']['scripts/reverify_release.py'],
                'afterSha256': current['scripts/reverify_release.py']}}, 'V219 R2 fixed candidate linkage differs')
    for relative in allowed:
        require(receipt['changes'][relative] == {'beforeSha256': original['inputs'][relative],
                                                'afterSha256': current[relative]}, 'V219 verifier delta differs')
        source = located('patches/v219-evidence-gate-r2-implementation-20261111/before/' + relative)
        proposed = located('patches/v219-evidence-gate-r2-implementation-20261111/candidate/' + relative)
        require(sha(source) == original['inputs'][relative] and sha(proposed) == current[relative],
                'V219 fixed verifier before/after differs')
    require(sha(ROOT / 'metadata/build-baseline.json') == original['inputs']['metadata/build-baseline.json'],
            'V219 historical normalizer changed')
    review_path = located(receipt['independentReview']['path'])
    require(sha(review_path) == receipt['independentReview']['sha256'], 'V219 independent review changed')
    review = read_json(review_path)
    require(review['status'] == 'passed' and review['verificationOnlyReview'] is True
            and review['revision'] == 'V2.0.19' and review['inputs'] == current
            and review['baseFreeze'] == receipt['baseFreeze'] and review['buildId'] == receipt['buildId']
            and review['changes'] == receipt['changes'] and review['candidateManifest'] == candidate_reference,
            'Wrong V219 verification repair review')
    require(review['preservedR1Freeze'] == r1_reference and review['failedPrecheck'] == failed_precheck_reference
            and review['historicalEvidenceBindings'] == receipt['historicalEvidenceBindings'],
            'V219 R2 review omits exact historical/current separation')
    for axis in ('standards', 'spec', 'tools'):
        result = review[axis]
        require(result['status'] == 'passed' and result['findingCount'] == 0 and result['findings'] == [],
                'Open V219 verifier repair ' + axis + ' findings')
    require(bool(receipt['evidence']) and bool(review['artifacts'])
            and not ((set(receipt['evidence']) | set(review['artifacts'])) & current.keys()),
            'V219 review evidence must be immutable')
    mandatory = {candidate_relative: candidate_reference['sha256'],
                 candidate_path.relative_to(ROOT).as_posix(): sha(candidate_path),
                 failure_relative: failure_sha, failure_receipt_relative: failure_receipt_sha}
    comparison_relative = 'patches/v219-evidence-gate-r2-implementation-20261111/FROZEN-METHOD-COMPARISON.json'
    comparison_expected = candidate_manifest['files'][comparison_relative]['sha256']
    prior_candidate_relative = 'patches/v219-const16-verifier-candidate-20261111/SHA256.json'
    prior_candidate_sha = '20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2'
    require(sha(located(prior_candidate_relative)) == prior_candidate_sha, 'V219 R2 prior candidate proof changed')
    prior_candidate = read_json(located(prior_candidate_relative))
    prior_comparison_relative = 'patches/v219-const16-verifier-candidate-20261111/FROZEN-METHOD-COMPARISON.json'
    require(comparison_expected == prior_candidate['files'][prior_comparison_relative]['sha256']
            and sha(located(prior_comparison_relative)) == comparison_expected,
            'V219 R2 changed the reused unchanged-verifier comparison')
    mandatory[comparison_relative] = comparison_expected
    mandatory[prior_candidate_relative] = prior_candidate_sha
    mandatory[prior_comparison_relative] = comparison_expected
    mandatory[r1_reference['path']] = r1_reference['sha256']
    mandatory[failed_precheck_reference['path']] = failed_precheck_reference['sha256']
    require(all(review['artifacts'].get(p) == h for p, h in mandatory.items()), 'V219 review omits mandatory proofs')
    comparison = read_json(located(comparison_relative))
    require(sha(located(comparison_relative)) == comparison_expected and comparison['status'] == 'passed'
            and comparison['classes'] == 184 and comparison['methods'] == 1631
            and comparison['originalMismatchingMethods'] == 5 and comparison['closedLiteralPairs'] == 18
            and comparison['candidateMismatchingMethods'] == 0 and comparison['otherNormalizedLinesChanged'] == 0,
            'V219 candidate lacks complete frozen-method comparison')
    require(sha(located(failure_relative)) == failure_sha
            and sha(located(failure_receipt_relative)) == failure_receipt_sha, 'V219 failure evidence changed')
    failure_manifest = read_json(located(failure_relative))
    failure_receipt = read_json(located(failure_receipt_relative))
    require(failure_manifest['releaseAccepted'] is False and failure_receipt['releaseAccepted'] is False
            and failure_receipt['exitCodes'] == {'preFreeze': 0, 'build': 0, 'finalVerification': 1,
                                               'entry': 1, 'postFreeze': 0, 'driver': 1}, 'V219 failure status changed')
    prefix = old_audit.relative_to(ROOT).as_posix() + '/'
    expected_audit = {p[len(prefix):]: row for p, row in failure_manifest['files'].items() if p.startswith(prefix)}
    actual_audit = {p.relative_to(old_audit).as_posix(): p for p in old_audit.rglob('*') if p.is_file()}
    require(expected_audit and actual_audit.keys() == expected_audit.keys(), 'V219 old audit file set changed')
    audit_hashes = {}
    for relative, path in actual_audit.items():
        row = expected_audit[relative]
        require(path.stat().st_size == row['sizeBytes'] and sha(path) == row['sha256'], 'V219 old audit changed')
        audit_hashes[relative] = row['sha256']
    audit_tree = {'sha256': hashlib.sha256(json.dumps(audit_hashes, sort_keys=True, separators=(',', ':')).encode()).hexdigest(),
                  'files': len(audit_hashes)}
    require(receipt['originalAuditTree'] == audit_tree and not (old_audit / 'final-verification.json').exists(),
            'V219 failure audit tree or terminal status changed')
    old_inv = read_json(old_audit / 'invocation.json')
    old_entry = read_json(old_audit / 'entry-result.json')
    old_build = read_json(old_audit / 'build-result.json')
    require(old_build['exitCode'] == old_entry['buildExitCode'] == 0
            and old_entry['exitCode'] == old_entry['finalVerificationExitCode'] == 1, 'V219 original exits differ')
    require(old_inv['buildId'] == old_entry['buildId'] == old_build['buildId'] == receipt['buildId'], 'V219 original build differs')
    require(old_inv['releasePlan'] == plan_path == 'metadata/release-plan.json'
            and sha(located(plan_path)) == old_inv['releasePlanSha256'], 'V219 plan changed')
    expected_artifacts = {
        'multiwindow-05.33.33-20261111-022802529.apk': (207300614, '950baec6ca30e1ea9da466b1f5517efdb6456a0ad687e5b3014e851df8ec2aec'),
        '多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1111-0228.aep': (207314449, '42a02fdcda41a1248991f1e2b4c0f2c56b4f6dabc6a096b1b6ccc95adb31f672'),
        'multiwindow-05.33.33-20261111-022802529.json': (2165491, 'a456d3dd88b51f71f4800013eb6fb907b98c80a5dab8dcf3e512ce86579910ce'),
        'multiwindow-05.33.33-20261111-022802529.aep.json': (1228, 'a819e37ebbd6300147c9aba40b7a28caca1e74443fca70ddfa165577773d9670'),
    }
    require(old_build['artifacts'] == receipt['artifacts'] and len(receipt['artifacts']) == 4, 'V219 artifact receipt differs')
    names = set()
    for row in receipt['artifacts']:
        path = Path(row['path']).resolve()
        require(path.parent == ROOT / 'out' and path.name not in names and path.name in expected_artifacts,
                'Unexpected V219 artifact')
        names.add(path.name)
        size, digest = expected_artifacts[path.name]
        require(row['size'] == size and row['sha256'] == digest
                and path.stat().st_size == size and sha(path) == digest, 'V219 signed artifact changed')
    require(names == set(expected_artifacts), 'V219 artifact set differs')
    historical, historical_coverage = resolve_v219_historical_evidence(
        original, current, receipt['historicalEvidenceBindings'])
    require(len(historical_coverage) == len(original['evidence']) == 1253,
            'V219 R2 historical logical coverage is incomplete')
    evidence = {}
    for mapping in (historical, receipt['evidence'], review['artifacts'], mandatory):
        for relative, expected in mapping.items():
            require(relative not in evidence or evidence[relative] == expected, 'V219 evidence digest conflict')
            evidence[relative] = expected
    candidate_prefix = 'patches/v219-evidence-gate-r2-implementation-20261111/'
    for relative, row in candidate_manifest['files'].items():
        path = located(relative)
        require(relative.startswith(candidate_prefix) and path.stat().st_size == row['sizeBytes']
                and sha(path) == row['sha256'], 'V219 candidate payload changed')
        require(relative not in evidence or evidence[relative] == row['sha256'], 'V219 candidate evidence conflict')
        evidence[relative] = row['sha256']
    protected = dict(old_inv['protectedHashes'])
    require(allowed <= {Path(p).relative_to(ROOT).as_posix() for p in protected}, 'V219 verifier protection missing')
    for text, expected in list(protected.items()):
        path = Path(text)
        relative = path.relative_to(ROOT).as_posix()
        if relative in allowed:
            require(expected == original['inputs'][relative] and sha(path) == current[relative], 'V219 verifier protection differs')
            protected[text] = current[relative]
        else:
            require(sha(path) == expected, 'V219 protected input changed: ' + relative)
    for relative, expected in evidence.items():
        path = located(relative)
        require(sha(path) == expected, 'V219 fixed evidence changed: ' + relative)
        key = str(path)
        require(key not in protected or protected[key] == expected, 'V219 protected evidence conflict')
        protected[key] = expected
    for path in (freeze_path, located(base_relative), review_path):
        protected[str(path)] = sha(path)
    require(inventory() == current, 'V219 production drift during validation')
    return config, receipt, old_inv, protected


def run(old_audit_value, freeze_value, plan_path):
    old_audit, freeze_path = located(old_audit_value), located(freeze_value)
    config, receipt, old_inv, protected = validate(old_audit, freeze_path, plan_path)
    audit = Path(tempfile.mkdtemp(prefix='reverify-' + datetime.now().strftime('%Y%m%dT%H%M%S') + '-', dir=ROOT / '.work'))
    for name in ('temp', 'java-home', 'cache', 'home'):
        (audit / name).mkdir()
    environment = {}
    for key, value in old_inv['environment'].items():
        updated = value.replace(str(old_audit), str(audit)).replace(old_audit.as_posix(), audit.as_posix())
        require(str(old_audit).lower() not in updated.lower(), 'Old audit write path remains')
        environment[key] = updated
    before = {p.name: {'size': p.stat().st_size, 'mtimeNs': p.stat().st_mtime_ns} for p in (ROOT / 'out').iterdir() if p.is_file()}
    inv = dict(old_inv, environment=environment, protectedHashes=protected, outBefore=before)
    inv['startedAt'] = datetime.now().astimezone().isoformat(timespec='milliseconds')
    inv['resumedVerification'] = {'originalAudit': str(old_audit), 'originalInvocationSha256': sha(old_audit / 'invocation.json'),
                                'originalEntrySha256': sha(old_audit / 'entry-result.json'), 'originalEntryExitCode': 1,
                                'freeze': str(freeze_path), 'freezeSha256': sha(freeze_path), 'changes': receipt['changes'],
                                'sameArtifacts': True, 'newBuildStarted': False}
    command = [config['python'], '-X', 'utf8', '-B', str(ROOT / 'scripts/verify_release.py'), str(audit)]
    inv['resumedVerification']['command'] = command
    with (audit / 'invocation.json').open('x', encoding='utf-8') as output:
        json.dump(inv, output, ensure_ascii=False, indent=2)
    env = os.environ.copy()
    for name in ('_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH'):
        env.pop(name, None)
    env.update(environment)
    print('同一成品完整续验 ' + str(audit), flush=True)
    with (audit / 'verify-console.log').open('xb') as output:
        result = subprocess.run(command, cwd=ROOT, env=env, stdout=output, stderr=subprocess.STDOUT)
    post_error = None
    try:
        validate(old_audit, freeze_path, plan_path)
        require(all((ROOT / 'out' / name).stat().st_size == item['size']
                    and (ROOT / 'out' / name).stat().st_mtime_ns == item['mtimeNs'] for name, item in before.items()),
                'Historical output changed during verification')
        require(all(sha(Path(path)) == expected for path, expected in protected.items()), 'Protected input changed during verification')
    except Exception as error:
        post_error = str(error)
    code = result.returncode or (1 if post_error else 0)
    entry = {'at': datetime.now().astimezone().isoformat(timespec='milliseconds'), 'buildId': receipt['buildId'],
             'mode': 'verify-existing-artifact', 'originalAudit': str(old_audit), 'originalEntryExitCode': 1,
             'originalBuildExitCode': 0, 'newBuildStarted': False, 'finalVerificationExitCode': result.returncode,
             'postFreezeError': post_error, 'exitCode': code, 'runtimeVerified': False, 'cleanup': 'retained'}
    (audit / 'entry-result.json').write_text(json.dumps(entry, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print(json.dumps({'audit': str(audit), **entry}, ensure_ascii=False), flush=True)
    return code
