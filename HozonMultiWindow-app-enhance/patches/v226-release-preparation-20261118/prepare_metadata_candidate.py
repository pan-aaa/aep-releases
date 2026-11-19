"""Materialize two unapproved V226 metadata candidates locally; never apply or build."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import argparse
import difflib
import hashlib
import json
import re
import sys
from _v226_inputs import add_arguments, load

P = Path(__file__).resolve().parent
R = P.parents[1]
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')
MAINLINE = '01a1de30-b0e5-7c60-a4f1-314b6aa48cb0'


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(path):
    digest = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            digest.update(block)
    return digest.hexdigest()


def digest(data):
    return hashlib.sha256(data).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def safe(relative):
    require(isinstance(relative, str) and relative and ':' not in relative and '\\' not in relative,
            'Expected project-relative POSIX path')
    require(all(part not in ('', '.', '..') for part in relative.split('/')), 'Unsafe relative path')
    path = R / relative
    require(path.resolve().is_relative_to(R), 'Path resolves outside project')
    for item in (path, *path.parents):
        require(not item.is_symlink() and not item.is_junction(), 'Linked input refused: ' + str(item))
        if item == R:
            break
    return path


def bound(row):
    require(isinstance(row, dict) and set(row) == {'path', 'sha256'}, 'Binding must contain path/sha256')
    require(re.fullmatch('[0-9a-f]{64}', row['sha256']) is not None, 'Invalid SHA256')
    path = safe(row['path'])
    require(path.is_file() and sha(path) == row['sha256'], 'Bound input differs: ' + row['path'])
    return path


def check_preimages(inputs):
    for relative, row in inputs['inputs'].items():
        local = P / 'final-before' / relative
        require(local.is_file() and local.stat().st_size == row['bytes'] and sha(local) == row['sha256'],
                'Captured preimage changed: ' + relative)
        require(sha(safe(relative)) == row['sha256'], 'Production prerequisite changed: ' + relative)
    require(sha(P / 'AEP-PREFIX.txt') == inputs['descriptionPrefixSha256'], 'Description prefix changed')


def check_snapshot(path):
    rows = read(path)
    require(isinstance(rows, dict) and rows, 'Empty business snapshot')
    for relative, row in rows.items():
        actual = safe(relative)
        expected = row if isinstance(row, str) else row['sha256']
        require(sha(actual) == expected, 'Business snapshot input changed: ' + relative)
        if isinstance(row, dict):
            require(actual.stat().st_size == row['bytes'], 'Business snapshot size differs: ' + relative)
    return rows


def encode(value):
    return (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8')


def materialize(args):
    require(Path.cwd().resolve() == R and Path(sys.executable).resolve() == PY.resolve(), 'Wrong cwd/Python')
    require(not sys.flags.optimize and sys.dont_write_bytecode, 'Use fixed Python -X utf8 -B, without -O')
    require(not (P / 'materialized').exists(), 'Do not replace an existing candidate')
    configuration = load(args)
    inputs = read(P / 'FINAL-PREIMAGES.json')
    require(inputs['rootParameters'] == configuration['parameterBinding'], 'Captured root parameter binding differs')
    require(dict(path=args.binding, sha256=args.expected_binding_sha256) == configuration['parameters']['businessBinding'], 'Explicit business binding differs from root parameters')
    check_preimages(inputs)
    binding_path = safe(args.binding)
    require(sha(binding_path) == args.expected_binding_sha256, 'Root final binding SHA differs')
    binding_bytes = binding_path.read_bytes()
    binding = json.loads(binding_bytes)
    require(binding['scope'] == 'v226-metadata-candidate-inputs' and binding['sourceThreadId'] == MAINLINE
            and binding['revision'] == 'V2.0.26' and binding['businessInputsFinalized'] is True
            and binding['productionReviewed'] is False, 'Not a fixed unapproved business input binding')
    names = ['generation', 'validation', 'sourceSnapshot', 'actualHostInputs', 'abi', 'readbackMismatches']
    require(binding['generation'] == inputs['expectedGeneration'], 'Root generation differs from prepared exact report')
    files = {name: bound(binding[name]) for name in names}
    require(isinstance(binding['evidence'], list) and binding['evidence'], 'Business evidence references required')
    for row in binding['evidence']:
        bound(row)
    require(set(inputs['requiredEvidence']) <= {row['path'] for row in binding['evidence']},
            'Root binding omits required application/review evidence')
    snapshot = check_snapshot(files['sourceSnapshot'])
    require(files['validation'].parent == files['actualHostInputs'].parent == files['abi'].parent
            == files['readbackMismatches'].parent, 'Validation outputs must share the same actual audit')
    validation, abi = read(files['validation']), read(files['abi'])
    require(validation['status'] == 'passed' and validation['selectedClasses'] == configuration['classes']
            and validation['sourceGenerationSha256'] == binding['generation']['sha256']
            and validation['strictDebugOnlyReadbackEqual'] is True
            and validation['actualTargetUnchangedDuringValidation'] is True
            and len(validation['commands']) == 5 and all(row['exitCode'] == 0 for row in validation['commands']),
            'Final actual validation not complete')
    require(not abi['errors'] and not abi['unresolvedInheritedMembers']
            and read(files['readbackMismatches']) == [], 'Final ABI/readback errors present')
    require(validation['sdkDefinitions'] == 6270, 'Unexpected final SDK definition set')
    sys.path.insert(0, str(R / 'scripts'))
    from release_contract import (load_plan, current_inputs, file_map, method_delta, outside_methods,
                                  check_changes, check_feature_generation, check_historical_hosts, verify_versions)
    from reverify_release import inventory
    _, plan, previous = load_plan(ready=False)
    require(plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.25'
            and plan['previousRecord'] == inputs['previousRecord'], 'Original release contract changed')
    before_all = inventory()
    now = {p[len('target/decoded/'):]: h for p, h in before_all.items() if p.startswith('target/decoded/')}
    host_inputs = read(files['actualHostInputs'])
    actual_hosts = {p: h for p, h in before_all.items() if p.startswith('target/decoded/smali') and p.endswith('.smali')}
    require(host_inputs == actual_hosts and len(actual_hosts) == validation['actualTargetDefinitions'],
            'Current complete host inventory differs from actual validation')
    generation = read(files['generation'])
    require(generation['status'] == 'passed' and generation['installed'] is True
            and generation['inputsUnchanged'] is True and generation['stubInDex'] is False
            and len(generation['sources']) == configuration['sources'] and len(generation['generated']) == configuration['classes'],
            'Wrong final installed generation')
    expected_snapshot = {row['path'] for row in generation['sources'] + generation['generated']}
    expected_snapshot.add(generation['configuration']['path'])
    expected_snapshot.update(['scripts/build_release.py', 'scripts/export_oem_package.py'])
    expected_snapshot.update(inputs['requiredSnapshotPaths'])
    require(expected_snapshot <= snapshot.keys(), 'Business snapshot omits final sources/generated/config')
    for row in generation['classInputs']:
        require(sha(files['generation'].parent / row['path']) == row['sha256'], 'Generated class input differs')
    for row in generation['dex']:
        require(sha(safe(row['path'])) == row['sha256'], 'Generated DEX differs')
    old = file_map(previous)
    require(not old.keys() - now.keys(), 'Deletions need a separate reviewed workflow')
    listed = {row['path']: row for row in plan['allowedChanges']}
    changed = {rel for rel in old.keys() | now.keys() if old.get(rel) != now.get(rel)}
    require(listed.keys() <= changed, 'Existing cumulative overlay disappeared')
    preimages = binding.get('trustedPreimages', {})
    require(isinstance(preimages, dict), 'Trusted preimages must be a path mapping')
    new_rows = []
    for relative in sorted(changed):
        row = dict(listed.get(relative, dict(path=relative, beforeSha256=old.get(relative))))
        require(row['beforeSha256'] == old.get(relative), 'Cumulative original hash mismatch')
        row['afterSha256'] = now[relative]
        if not relative.endswith('.smali'):
            require(relative in listed and row == listed[relative], 'Unexpected new resource/native/Manifest change')
        elif old.get(relative) is not None:
            if 'beforeFile' not in row:
                require(relative in preimages, 'Missing trusted 1857 preimage: ' + relative)
                before = bound(preimages[relative])
                require(preimages[relative]['sha256'] == old[relative], 'Supplied preimage is not original release input')
                row['beforeFile'] = before.relative_to(R).as_posix()
            before = safe(row['beforeFile'])
            require(sha(before) == old[relative], 'Stored original preimage changed')
            after = safe('target/decoded/' + relative).read_bytes()
            before_bytes = before.read_bytes()
            row['methods'] = method_delta(before_bytes, after)
            row['outsideMethodsBeforeSha256'] = digest(outside_methods(before_bytes).encode())
            row['outsideMethodsAfterSha256'] = digest(outside_methods(after).encode())
        new_rows.append(row)
    require(len(new_rows) == configuration['parameters']['expectedCumulativeWhitelist'],
            'Explicit final cumulative whitelist count differs')
    candidate = dict(plan, reviewed=False, enhancementRevision='V2.0.26', allowedChanges=new_rows,
                     featureGeneration=dict(report=binding['generation']['path'],
                                            sha256=binding['generation']['sha256']))
    meta = read(P / 'final-before/metadata/aep.json')
    preview = read(P / 'preview/metadata/aep.json')
    tail = meta['description'].split('\n', 2)[2]
    require(digest(tail.encode()) == inputs['legacyDescriptionTailSha256'], 'Old description tail changed')
    require(preview == dict(meta, description=(P / 'AEP-PREFIX.txt').read_text(encoding='utf-8') + tail),
            'AEP preview differs from reviewed preparation')
    require({key for key in plan if plan[key] != candidate[key]} <=
            {'reviewed', 'enhancementRevision', 'allowedChanges', 'featureGeneration'}, 'Unexpected plan top-level change')
    verify_versions(candidate, preview)
    check_changes(candidate, previous, now)
    checked_generation = check_feature_generation(candidate)
    require(checked_generation == generation, 'Checked generation report differs')
    check_historical_hosts(candidate)
    # Recheck all business and production dependencies before creating a candidate.
    check_preimages(inputs)
    require(binding_path.read_bytes() == binding_bytes, 'Root binding changed during preparation')
    for name in names:
        bound(binding[name])
    for row in binding['evidence']:
        bound(row)
    require(check_snapshot(files['sourceSnapshot']) == snapshot, 'Business snapshot changed')
    require(inventory() == before_all, 'Production changed during metadata preparation')
    outputs = {'metadata/release-plan.json': encode(candidate), 'metadata/aep.json': encode(preview),
               'ROOT-BINDING.json': binding_bytes, 'PRODUCTION-INPUTS-BEFORE.json': encode(before_all)}
    changes = []
    for relative in ['metadata/release-plan.json', 'metadata/aep.json']:
        original = (P / 'final-before' / relative).read_bytes()
        outputs['diffs/' + Path(relative).name + '.diff'] = ''.join(difflib.unified_diff(
            original.decode().splitlines(True), outputs[relative].decode().splitlines(True),
            fromfile='production/' + relative, tofile='candidate/' + relative)).encode()
        changes.append(dict(path=relative, beforeSha256=digest(original), afterSha256=digest(outputs[relative]),
                            candidate='materialized/' + relative))
    outputs['METADATA-CHANGES.json'] = encode(dict(files=changes, productionWritten=False, reviewed=False))
    outputs['RESULT.json'] = encode(dict(status='materialized-unapproved-metadata-candidate',
        at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'), revision='V2.0.26',
        binding=dict(path=args.binding, sha256=args.expected_binding_sha256),
        previousRecord=plan['previousRecord'], comparisonBaseline=inputs['comparisonBaseline'],
        featureGeneration=candidate['featureGeneration'], sources=configuration['sources'], generatedClasses=configuration['classes'],
        rootParameters=configuration['parameterBinding'],
        cumulativeWhitelist=len(new_rows), newWhitelistPaths=sorted(changed - listed.keys()),
        changedExistingWhitelistRows=sorted(row['path'] for row in new_rows
            if row['path'] in listed and row != listed[row['path']]),
        productionWritten=False, reviewed=False, wholeReleaseReviewPassed=False,
        fullBuildStarted=False, freezeCreated=False, runtimeVerified=False))
    destination = P / 'materialized'
    destination.mkdir()
    for relative, content in outputs.items():
        path = destination / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        with path.open('xb') as stream:
            stream.write(content)
    with (destination / 'MANIFEST.json').open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(dict(files={name: digest(content) for name, content in sorted(outputs.items())},
                       productionWritten=False, reviewed=False), stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    print(json.dumps(dict(status='materialized-unapproved-metadata-candidate',
        output=str(destination), cumulativeWhitelist=len(new_rows), productionWritten=False,
        wholeReleaseReviewPassed=False, fullBuildStarted=False), ensure_ascii=False))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    add_arguments(parser)
    parser.add_argument('--binding', required=True, help='Root final business input binding; no release approval required')
    parser.add_argument('--expected-binding-sha256', required=True)
    args = parser.parse_args()
    try:
        materialize(args)
    except (ValueError, OSError, KeyError, TypeError) as error:
        print('Stopped without production writes: ' + str(error), file=sys.stderr)
        sys.exit(2)
