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
