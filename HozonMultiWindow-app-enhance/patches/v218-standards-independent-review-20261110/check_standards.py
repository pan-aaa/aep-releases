"""Collect Standards evidence. Writes only this independent review directory."""
import argparse
import datetime
import difflib
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
from review_standards import HERE, ROOT, INTEGRATION, R2, REVIEW, OLD, PINS, copy, load, save, sha


def collect():
    initial = load(HERE / 'INITIAL-SOURCES.json')
    pins = list(initial['files'])
    seen = {row['source']: row for row in pins}

    def capture(path):
        path = Path(path)
        name = str(path)
        if name in seen:
            row = seen[name]
            assert sha(path.read_bytes()) == row['sha256'], 'Changed source: ' + name
            return (HERE / row['copy']).read_bytes()
        row = copy(path, path.relative_to(ROOT))
        pins.append(row)
        seen[name] = row
        return (HERE / row['copy']).read_bytes()

    def read(path):
        return json.loads(capture(path))

    for name, pin in PINS.items():
        assert sha(capture(INTEGRATION / name)) == pin, name
    before = read(INTEGRATION / 'INPUTS-BEFORE.json')
    frozen = read(OLD / 'FREEZE.json')
    receipt = read(INTEGRATION / 'RECEPTION.json')
    production = read(INTEGRATION / 'production-verification.json')
    previous = read(OLD / 'RECEPTION.json')
    assert before == frozen['inputs'], 'Fixed point differs from V217 freeze'
    current = production['inputs']
    changed = {p: {'beforeSha256': before.get(p), 'afterSha256': current.get(p)}
               for p in sorted(before.keys() | current.keys()) if before.get(p) != current.get(p)}
    assert changed == production['changedProductionFiles'] and len(changed) == 21
    assert not before.keys() - current.keys(), 'Deleted production input'
    for path, row in changed.items():
        assert sha(capture(ROOT / path)) == row['afterSha256'], path

    for name in ['scripts/release_contract.py', 'scripts/snapshot_log_methods.py',
                 'patches/post-v217-sr-position-preflight-20261110/prepare_application.py',
                 'patches/post-v217-sr-position-preflight-20261110/APPLICATION-PREFLIGHT.json',
                 'docs/release-tools-implementation.md', 'docs/baseline-and-seams.md',
                 'docs/agent-operating-memory.md', 'docs/spec-acceptance.md']:
        capture(ROOT / name)
    assert sha(capture(ROOT / 'scripts/release_contract.py')) == before['scripts/release_contract.py']
    assert sha(capture(ROOT / 'scripts/snapshot_log_methods.py')) == before['scripts/snapshot_log_methods.py']
    # Import only unchanged parser functions; no release entry point is executed.
    sys.path.insert(0, str(ROOT / 'scripts'))
    from release_contract import method_delta, outside_methods
    from snapshot_log_methods import parse_methods

    integration = read(R2 / 'INTEGRATION.json')
    host_specs = {'target/decoded/' + h['path']: h for h in integration['hosts']}
    host_rows = []
    for item in receipt['targets']:
        path = item['target']
        actual = capture(ROOT / path)
        assert sha(actual) == item['afterSha256'] == current[path]
        proposed = capture(ROOT / item['proposedPath'])
        assert proposed == actual, path
        candidate = capture(ROOT / item['candidate'])
        if item['methods'] is None:
            assert actual == candidate, path
            continue
        spec = host_specs[path]
        baseline = capture(R2 / 'inputs' / path)
        assert sha(baseline) == before[path] == item['beforeSha256'] == spec['sourceSha256']
        assert sha(candidate) == spec['candidateSha256']
        old_owner, old_methods = parse_methods(baseline)
        owner, methods = parse_methods(actual)
        candidate_owner, candidate_methods = parse_methods(candidate)
        assert old_owner == owner == candidate_owner
        selected = set(spec['methods'])
        assert {m['signature'] for m in item['methods']} == selected
        assert method_delta(baseline, actual) == item['methods']
        assert not old_methods.keys() - methods.keys()
        reconstructed = baseline.decode('utf-8')
        for signature in spec['methods']:
            replacement = candidate_methods[signature]['text']
            if signature in old_methods:
                original = old_methods[signature]['text']
                assert reconstructed.count(original) == 1, signature
                reconstructed = reconstructed.replace(original, replacement, 1)
            else:
                reconstructed += '\n' + replacement
        assert reconstructed.encode('utf-8') == actual, 'Bytes outside selected overlays changed'
        unselected = []
        details = []
        for signature in sorted(old_methods.keys() | methods.keys()):
            if signature in selected:
                assert methods[signature]['text'] == candidate_methods[signature]['text'], signature
                if signature in old_methods:
                    erased = re.sub(r'(?ms)^[ \t]*# sr_position_\d+_begin\r?\n.*?^[ \t]*# sr_position_\d+_end\r?\n',
                                    '', methods[signature]['text'])
                    assert erased.replace('\r\n', '\n') == old_methods[signature]['text'].replace('\r\n', '\n')
                details.append(dict(signature=signature, beforeSha256=old_methods.get(signature, {}).get('sha256'),
                                    afterSha256=methods[signature]['sha256'],
                                    startLine=methods[signature]['start_line'], endLine=methods[signature]['end_line']))
            else:
                assert old_methods[signature]['text'] == methods[signature]['text'], signature
                unselected.append(dict(signature=signature, sha256=methods[signature]['sha256']))
        assert outside_methods(baseline) == outside_methods(actual) == outside_methods(candidate)
        diff = ''.join(difflib.unified_diff(baseline.decode('utf-8').splitlines(keepends=True),
                                           actual.decode('utf-8').splitlines(keepends=True),
                                           fromfile='V217/' + path, tofile='V218/' + path))
        diff_path = HERE / 'diffs' / (path + '.diff')
        diff_path.parent.mkdir(parents=True, exist_ok=True)
        with diff_path.open('x', encoding='utf-8', newline='') as out:
            out.write(diff)
        host_rows.append(dict(path=path, owner=owner, selectedMethods=details,
                              preservedMethods=unselected, outsideMethodsUnchanged=True,
                              byteExactSelectedOverlayReconstruction=True,
                              diagnosticBlockErasureRestoresOriginalMethodsIgnoringCrLf=True,
                              selectedExactlyMatchCandidate=True, entireCandidateHashRequired=False))
    assert len(host_rows) == 5 and sum(len(h['selectedMethods']) for h in host_rows) == 15

    generation_ref = production['featureGeneration']
    assert sha(capture(ROOT / generation_ref['report'])) == generation_ref['sha256']
    generation = read(ROOT / generation_ref['report'])
    combined_ref = production['combinedVerification']
    assert sha(capture(ROOT / combined_ref['report'])) == combined_ref['sha256']
    combined = read(ROOT / combined_ref['report'])
    expected = receipt['expectedGeneration']
    sources = {x['path']: x['sha256'] for x in generation['sources']}
    generated = {x['path']: x['sha256'] for x in generation['generated']}
    assert sources == expected['sourceSha256'] and len(sources) == expected['sources'] == 35
    assert generated == expected['generatedSha256'] and len(generated) == expected['classes'] == 136
    assert generation['status'] == 'passed' and generation['inputsUnchanged'] and not generation['stubInDex']
    assert all(row['exitCode'] == 0 for row in generation['commands'])
    for path, digest in {**sources, **generated}.items():
        assert sha(capture(ROOT / path)) == digest == current[path], path
    for row in generation['generated']:
        assert sha(capture(ROOT / row['generatedPath'])) == row['sha256'], row['path']
    for row in integration['generatedClasses']:
        assert generated[row['target']] == row['sha256'] == sha(capture(R2 / row['candidate']))
    assert len(integration['generatedClasses']) == 13
    for path in integration['javaSources']:
        target = path.removeprefix('candidate/')
        assert sha(capture(R2 / path)) == sources[target]
    unchanged_sources = {p: h for p, h in sources.items() if before.get(p) == h}
    unchanged_generated = {p: h for p, h in generated.items() if before.get(p) == h}
    assert len(unchanged_sources) == 33 and len(unchanged_generated) == 127
    previous_expected = previous['expectedGeneration']
    for path, digest in previous_expected['sourceSha256'].items():
        assert before[path] == digest
    for path, digest in previous_expected['generatedSha256'].items():
        assert before[path] == digest

    feature = read(ROOT / 'metadata/feature-generation.json')
    assert feature['packagePrefixes'][-1] == 'com/hozonauto/sr/util/'
    preserved = {row['path']: row for row in feature['preservedHostClasses']}
    util_hosts = receipt['preservedNewPackageHosts']
    assert len(util_hosts) == 23
    for row in util_hosts:
        path = row['path']
        assert preserved[path] == row
        assert row['sha256'] == before[path] == current[path] == sha(capture(ROOT / path))
        assert path not in generated
    media = {p: h for p, h in current.items() if
             p.startswith('target/java/com/hozonauto/netahome/') or
             '/com/hozonauto/netahome/' in p and p.startswith('target/decoded/')}
    assert media and all(before.get(p) == h for p, h in media.items())
    for path, digest in media.items():
        assert sha(capture(ROOT / path)) == digest
    assert combined['status'] == 'passed' and combined['checkedClasses'] == 287
    assert combined['reviewedScopeClasses'] == len(receipt['hostVerificationScope']) == 282

    tool_rows = []
    preparation = read(INTEGRATION / 'TOOLS-PREPARATION.json')
    for name, row in preparation['tools'].items():
        original = capture(ROOT / row['source'])
        updated = capture(INTEGRATION / name)
        assert sha(original) == row['sourceSha256'] and sha(updated) == row['sha256']
        diff = ''.join(difflib.unified_diff(original.decode('utf-8').splitlines(keepends=True),
                                           updated.decode('utf-8').splitlines(keepends=True),
                                           fromfile='V217/' + name, tofile='V218/' + name))
        path = HERE / 'diffs' / ('tools-' + name + '.diff')
        with path.open('x', encoding='utf-8', newline='') as out:
            out.write(diff)
        tool_rows.append(dict(name=name, sourceSha256=row['sourceSha256'], sha256=row['sha256'],
                              diff=path.relative_to(HERE).as_posix()))
    for name in ['apply_reviewed.py', 'prepare_tools.py']:
        capture(INTEGRATION / name)
    assert not production['reviewedReleaseApproved'] and not production['fullBuildStarted']
    assert not production['runtimeVerified'] and not production['srRecoveryProven']
    assert not production['unitTestsRun']
    # Validate all consumed snapshots and their original paths before reporting.
    for row in pins:
        assert sha((HERE / row['copy']).read_bytes()) == row['sha256']
        assert sha(Path(row['source']).read_bytes()) == row['sha256']
    save('SOURCE-PINS.json', dict(schema='standards-source-pins-v1', sources=pins))
    result = dict(status='evidence-collected', fixedPointV217FreezeMatches=True,
                  inputCountBefore=len(before), inputCountAfter=len(current), changedInputCount=len(changed),
                  deletedInputs=0, changedProductionFiles=changed, hosts=host_rows,
                  sourceCount=35, generatedClassCount=136, r2GeneratedClassMatches=13,
                  unchangedJavaSources=unchanged_sources, unchangedGeneratedClasses=unchanged_generated,
                  preservedNewPackageHosts=util_hosts, preservedMediaFiles=media, toolDiffs=tool_rows,
                  hostVerificationScope=282, combinedClasses=287,
                  featureGeneration=generation_ref, combinedVerification=combined_ref,
                  evidenceCollectionOnly=True, buildsRun=0, unitTestsRun=0, deviceCommandsRun=0,
                  srRecoveryProven=False, runtimeVerified=False, realSrPositionPositiveSamples=0)
    save('EVIDENCE.json', result)
    print(json.dumps(dict(status=result['status'], changedInputs=len(changed), hosts=len(host_rows),
                          selectedMethods=15, preservedMethods=sum(len(h['preservedMethods']) for h in host_rows),
                          sources=35, generated=136, unchangedSources=33, unchangedGenerated=127,
                          preservedOemUtilHosts=23, preservedMediaFiles=len(media), consumedSources=len(pins))))


def retention():
    pins = {row['source']: row for row in load(HERE / 'SOURCE-PINS.json')['sources']}

    def captured(path):
        row = pins[str(path)]
        raw = (HERE / row['copy']).read_bytes()
        assert sha(raw) == row['sha256'] == sha(path.read_bytes()), str(path)
        return raw

    sys.path.insert(0, str(ROOT / 'scripts'))
    captured(ROOT / 'scripts/snapshot_log_methods.py')
    from snapshot_log_methods import parse_methods
    specs = json.loads(captured(R2 / 'INTEGRATION.json'))['hosts']
    receipt = json.loads(captured(INTEGRATION / 'RECEPTION.json'))
    targets = {row['target']: row for row in receipt['targets']}
    rows = []
    for spec in specs:
        target = 'target/decoded/' + spec['path']
        old = captured(R2 / 'inputs' / target)
        actual = captured(ROOT / target)
        candidate = captured(ROOT / targets[target]['candidate'])
        _, old_methods = parse_methods(old)
        _, methods = parse_methods(actual)
        _, candidate_methods = parse_methods(candidate)
        reconstructed = old.decode('utf-8')
        replaced = 0
        added = 0
        for signature in spec['methods']:
            replacement = candidate_methods[signature]['text']
            assert methods[signature]['text'] == replacement
            if signature in old_methods:
                original = old_methods[signature]['text']
                assert reconstructed.count(original) == 1
                reconstructed = reconstructed.replace(original, replacement, 1)
                erased = re.sub(r'(?ms)^[ \t]*# sr_position_\d+_begin\r?\n.*?^[ \t]*# sr_position_\d+_end\r?\n',
                                '', replacement)
                assert erased.replace('\r\n', '\n') == original.replace('\r\n', '\n'), signature
                replaced += 1
            else:
                reconstructed += '\n' + replacement
                added += 1
        assert reconstructed.encode('utf-8') == actual, target
        rows.append(dict(path=target, replacedMethods=replaced, addedMethods=added,
                         allOtherBytesPreserved=True, erasureRestoresOldMethodsIgnoringCrLf=True))
    result = dict(status='passed', hosts=rows, replacedMethods=sum(x['replacedMethods'] for x in rows),
                  addedMethods=sum(x['addedMethods'] for x in rows), writesOnlyReviewDirectory=True,
                  compiled=False, targetCodeExecuted=False)
    save('OVERLAY-RETENTION.json', result)
    print(json.dumps(result))


def seal():
    assert load(HERE / 'REVIEW.json')['standards']['status'] == 'passed'
    rows = []
    for path in sorted(HERE.rglob('*')):
        if path.is_file() and path.relative_to(HERE).as_posix() not in {'SHA256.json', 'SEAL.json'}:
            raw = path.read_bytes()
            rows.append(dict(path=path.relative_to(HERE).as_posix(), bytes=len(raw), sha256=sha(raw)))
    save('SHA256.json', dict(schema='standards-payload-manifest-v1', files=rows))
    digest = sha((HERE / 'SHA256.json').read_bytes())
    save('SEAL.json', dict(schema='standards-review-seal-v1', sealedAt=datetime.datetime.now(datetime.timezone.utc).isoformat(),
                          manifestSha256=digest, files=len(rows), bytes=sum(row['bytes'] for row in rows),
                          findingCount=0, scope='Standards only', srRecoveryProven=False))
    print(json.dumps(dict(manifestSha256=digest, reviewSha256=sha((HERE / 'REVIEW.json').read_bytes()),
                          files=len(rows), bytes=sum(row['bytes'] for row in rows))))


def audit(expected, sources):
    manifest = load(HERE / 'SHA256.json')
    assert sha((HERE / 'SHA256.json').read_bytes()) == expected == load(HERE / 'SEAL.json')['manifestSha256']
    paths = {row['path'] for row in manifest['files']}
    actual = {p.relative_to(HERE).as_posix() for p in HERE.rglob('*')
              if p.is_file() and p.relative_to(HERE).as_posix() not in {'SHA256.json', 'SEAL.json'}}
    assert paths == actual, 'Sealed file set changed'
    for row in manifest['files']:
        raw = (HERE / row['path']).read_bytes()
        assert len(raw) == row['bytes'] and sha(raw) == row['sha256'], row['path']
    pins = load(HERE / 'SOURCE-PINS.json')['sources']
    for row in pins:
        assert sha((HERE / row['copy']).read_bytes()) == row['sha256']
        if sources:
            assert sha(Path(row['source']).read_bytes()) == row['sha256'], row['source']
    print(json.dumps(dict(status='passed', manifestSha256=expected, payloadFiles=len(paths),
                          sourcePins=len(pins), originalSourcesChecked=sources, writes=False,
                          standardsFindingCount=load(HERE / 'REVIEW.json')['standards']['findingCount'])))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('action', choices=['collect', 'retention', 'seal', 'audit'])
    parser.add_argument('--expected-seal')
    parser.add_argument('--sources', action='store_true')
    args = parser.parse_args()
    if args.action == 'collect':
        collect()
    elif args.action == 'retention':
        retention()
    elif args.action == 'seal':
        seal()
    else:
        assert args.expected_seal, 'External manifest pin required'
        audit(args.expected_seal, args.sources)
