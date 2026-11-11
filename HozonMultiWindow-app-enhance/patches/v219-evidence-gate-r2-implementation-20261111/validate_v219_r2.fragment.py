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
