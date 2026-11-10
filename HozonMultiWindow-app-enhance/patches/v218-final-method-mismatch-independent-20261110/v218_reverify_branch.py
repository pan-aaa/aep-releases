"""Candidate source fragment, appended to reverify_release.py before run()."""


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
