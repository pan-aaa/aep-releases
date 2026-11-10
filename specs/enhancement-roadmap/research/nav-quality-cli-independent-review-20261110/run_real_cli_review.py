"""Independent CLI acceptance on unchanged real captures; no synthetic log records."""
from pathlib import Path
from collections import Counter, defaultdict
from datetime import datetime, timezone
import hashlib
import io
import json
import subprocess
import sys

sys.dont_write_bytecode = True
R = Path(__file__).resolve().parent
C = R.parent / 'nav-quality-cli-20261110'
PYTHON = 'E:/WorkBuddy/resources/vendor/python/python.exe'
TOOL = R / 'nav_quality_report.py'
TOOL_SHA = 'e870773b13536a0093585e78a09096ed4111315fd5c9c1be30d084b63b5d0ecd'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_bytes())
def save(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('x', encoding='utf-8') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

def measure(manifest):
    """Independent raw-byte index; only existing supported real records are supplied."""
    descriptor = read(manifest)
    buckets = {'sample': defaultdict(dict), 'health': defaultdict(dict)}
    issue_counts = Counter()
    occurrences = Counter()
    byte_count = 0
    for item in descriptor['inputs']:
        path = (manifest.parent / item['path']).resolve()
        raw = path.read_bytes()
        assert len(raw) == item['bytes'] and hashlib.sha256(raw).hexdigest() == item['sha256']
        byte_count += len(raw)
        namespace = 'declared:' + item['identity_namespace'] if item.get('identity_namespace') else 'input:' + item['id']
        for number, line in enumerate(io.BytesIO(raw), 1):
            # Physical JSONL boundary is LF; transport CR bytes remain in the digest.
            if not line.endswith(b'\n'):
                issue_counts['eof_without_newline'] += 1
            if b'inaccessible or not found' in line and line.lstrip().startswith((b'sh:', b'/system/bin/sh:')):
                issue_counts['acquisition_command_text_not_log'] += 1
                continue
            try:
                record = json.loads(line.decode('utf-8'))
            except (ValueError, UnicodeError):
                if number == 1 and item['scope'] == 'tail':
                    issue_counts['tail_leading_fragment_or_invalid_json'] += 1
                elif not line.endswith(b'\n') and item['scope'] == 'head':
                    issue_counts['head_trailing_fragment_or_invalid_json'] += 1
                else:
                    raise AssertionError('Unexpected real input branch; inspect before assigning meaning')
                continue
            kind = 'health' if record.get('kind') == 'health' else 'sample'
            assert type(record.get('schema_version')) is int and record['schema_version'] == 1
            assert isinstance(record.get('session'), str) and len(record['session']) == 32
            assert type(record.get('generation')) is int and record['generation'] >= 0
            if kind == 'sample':
                assert record.get('revision') == 'V2.0.4-collection-1'
                assert type(record.get('seq')) is int and record['seq'] > 0
                key = (namespace, 1, record['revision'], record['session'], record['generation'], record['seq'])
            else:
                assert type(record.get('elapsed_ms')) is int and record['elapsed_ms'] >= 0
                key = (namespace, 1, record['session'], record['generation'], record['elapsed_ms'])
            canonical = json.dumps(record, sort_keys=True, separators=(',', ':'), ensure_ascii=True, allow_nan=False).encode('ascii')
            content = hashlib.sha256(canonical).hexdigest()
            entry = buckets[kind][key].setdefault(content, {'record': record, 'locations': []})
            entry['locations'].append({'inputId': item['id'], 'line': number, 'byteLength': len(line), 'rawLineSha256': hashlib.sha256(line).hexdigest()})
            occurrences[kind] += 1
    summary = {}
    for kind, groups in buckets.items():
        variants = sum(len(v) for v in groups.values())
        summary[kind] = {'attributedIdentityAnchors': len(groups), 'conflictedAnchors': sum(len(v) > 1 for v in groups.values()), 'contentVariants': variants, 'exactContentDuplicateOccurrences': occurrences[kind] - variants}
    return descriptor, buckets, {'summary': summary, 'issueCounts': dict(issue_counts), 'parsedOccurrences': dict(occurrences), 'processedBytes': byte_count}

def compare(name, manifest, output):
    descriptor, buckets, reference = measure(manifest)
    report = read(output / 'REPORT.json')
    index = read(output / 'IDENTITIES.json')
    assert report['summary'] == reference['summary'], (name, 'summary')
    assert report['issueCounts'] == reference['issueCounts'], (name, 'issues', report['issueCounts'], reference['issueCounts'])
    assert report['processedBytes'] == reference['processedBytes']
    assert all(x['inputTrusted'] and x['completeLocalRead'] for x in report['inputs'])
    assert report['dataQualityVerdict'] == 'not assessed as pass/fail'
    assert report['boundaries'] == {'sourceTimeUnit': 'unknown', 'inputAtomic': False, 'unity_ack': None, 'rendered': 'unknown', 'crossVolumeContinuity': 'not inferred', 'unobservedSeqMeansDroppedSample': False, 'missingIdentityIsDefaulted': False, 'validRecomputedOrModified': False, 'healthAnchorIsStrictEventId': False, 'conflictsChooseWinner': False, 'wholeTripRateAvailable': False}
    location_count = 0
    for kind in ('sample', 'health'):
        actual = {tuple(x['identity']): x for x in index[kind]}
        assert actual.keys() == buckets[kind].keys()
        for key, variants in buckets[kind].items():
            row = actual[key]
            assert row['conflicted'] == (len(variants) > 1)
            actual_variants = {x['contentSha256']: x for x in row['variants']}
            assert actual_variants.keys() == variants.keys()
            for digest, value in variants.items():
                assert actual_variants[digest]['locations'] == value['locations']
                location_count += len(value['locations'])
    metrics = defaultdict(lambda: {'samples': 0, 'recordedValid': Counter(), 'observedGateProblems': Counter(), 'workerOverlapTrue': 0, 'diagnosticLossObserved': 0, 'inputGroupTruncationObserved': Counter()})
    slices = defaultdict(dict)
    for key, variants in buckets['sample'].items():
        for variant in variants.values():
            for location in variant['locations']:
                slices[(location['inputId'], *key[:-1])][key[-1]] = variant['record'] if len(variants) == 1 else None
        if len(variants) != 1:
            continue
        record = next(iter(variants.values()))['record']
        row = metrics[key[:-1]]
        row['samples'] += 1
        valid = record.get('valid')
        row['recordedValid']['true' if valid is True else 'false' if valid is False else 'unknown'] += 1
        checks = {field: record.get(field) for field in ('source_advanced', 'input_valid', 'send_returned', 'worker_returned')}
        checks['output_valid'] = record.get('output', {}).get('valid')
        checks['source_time_present'] = type(record.get('source_time')) is int and -(1 << 63) <= record['source_time'] < (1 << 63)
        checks['worker_no_overlap'] = not record['worker_overlap'] if type(record.get('worker_overlap')) is bool else None
        for field, value in checks.items():
            if value is not True:
                row['observedGateProblems'][field + (':false' if value is False else ':unknown')] += 1
        row['workerOverlapTrue'] += record.get('worker_overlap') is True
        diag = record.get('diagnostics', {})
        if any(type(diag.get(field)) is int and diag[field] > 0 for field in ('overwritten', 'omitted', 'records_omitted', 'active_omitted')):
            row['diagnosticLossObserved'] += 1
        for field, group in record.get('input', {}).items():
            if isinstance(group, dict) and type(group.get('truncated')) is int and group['truncated'] > 0:
                row['inputGroupTruncationObserved'][field] += 1
    actual_metrics = {tuple(x['group']): x for x in report['sampleGroups']}
    assert actual_metrics.keys() == metrics.keys()
    for key, expected in metrics.items():
        for field, value in expected.items():
            assert actual_metrics[key][field] == value, (name, key, field)
    actual_slices = {(x['inputId'], *x['group']): x for x in report['perInputObservedSequences']}
    assert actual_slices.keys() == slices.keys()
    comparisons = Counter()
    for key, samples in slices.items():
        actual = actual_slices[key]
        flat = [seq for begin, end in actual['observedSeqRanges'] for seq in range(begin, end + 1)]
        assert flat == sorted(samples) and actual['crossVolumeContinuity'] == 'not inferred'
        assert actual['conflictedSeqValues'] == [seq for seq in sorted(samples) if samples[seq] is None]
        relations = []
        previous = None
        for seq, record in sorted(samples.items()):
            if record is None:
                previous = None
                continue
            if previous is not None:
                oldseq, old = previous
                left, right = old.get('source_time'), record.get('source_time')
                eligible = type(left) is int and type(right) is int and old.get('source_time_unit') == record.get('source_time_unit') == 'unknown'
                relation = ('equal' if left == right else 'decreased' if right < left else 'increased') if eligible else 'unknown'
                relations.append({'afterSeq': oldseq, 'beforeSeq': seq, 'relationOfRecordedRawValues': relation, 'consecutiveSeq': seq == oldseq + 1, 'physicalTimeUnit': 'unknown'})
                comparisons[relation] += 1
            previous = (seq, record)
        assert actual['rawSourceTimeComparisons'] == relations
    reference.update({'inputCount': len(descriptor['inputs']), 'allOccurrenceLocationsAndDigestsMatched': location_count, 'rawSourceComparisons': dict(comparisons), 'allMetricsAndPerInputSequencesMatched': True})
    save(R / 'reference' / (name + '.json'), reference)
    return report

def main():
    assert sha(TOOL) == TOOL_SHA and sha(C / 'nav_quality_report.py') == TOOL_SHA
    V = R / 'cli-validation'
    V.mkdir(exist_ok=False)
    calls = []
    def invoke(name, argv, expected, output=None):
        started = datetime.now(timezone.utc).isoformat()
        result = subprocess.run(argv, cwd=R, capture_output=True, timeout=30)
        row = {'name': name, 'argv': list(map(str, argv)), 'cwd': R.as_posix(), 'startedAt': started, 'endedAt': datetime.now(timezone.utc).isoformat(), 'expectedExitCode': expected, 'actualExitCode': result.returncode, 'toolSha256': sha(TOOL), 'stdoutSha256': hashlib.sha256(result.stdout).hexdigest(), 'stderrSha256': hashlib.sha256(result.stderr).hexdigest()}
        (V / (name + '.stdout')).write_bytes(result.stdout)
        (V / (name + '.stderr')).write_bytes(result.stderr)
        if output is not None and output.exists():
            row['outputs'] = {p.relative_to(R).as_posix(): sha(p) for p in sorted(output.rglob('*')) if p.is_file()}
        save(V / (name + '.command.json'), row)
        calls.append(row)
        print(json.dumps({'name': name, 'actual': result.returncode, 'expected': expected}), flush=True)
        assert result.returncode == expected, (name, result.stderr.decode('utf-8', errors='replace'))
        return read(output / 'REPORT.json') if output is not None and (output / 'REPORT.json').exists() else None
    invoke('candidate-integrity-before', [PYTHON, '-X', 'utf8', '-B', str(C / 'seal.py'), 'audit', '--sources'], 0)
    base = [PYTHON, '-X', 'utf8', '-B', str(TOOL)]
    invoke('help', base + ['--help'], 0)
    manifest = lambda name: C / 'manifests' / (name + '.json')
    def cli(name, source, expected=0, extra=(), output=None):
        output = output or R / 'runs' / name
        return invoke(name, base + ['--manifest', str(source), '--output', str(output), *extra], expected, output)
    reports = {}
    for name, source in [('tails', 'tails'), ('heads', 'heads'), ('combined', 'combined'), ('repeat', 'repeat-tail'), ('reverse', 'reverse-tails'), ('unscoped-repeat', 'unscoped-repeat')]:
        output = R / 'runs' / name
        cli(name, manifest(source))
        reports[name] = compare(name, manifest(source), output)
    tails = read(manifest('tails'))
    first = dict(tails['inputs'][0])
    first['path'] = str((manifest('tails').parent / first['path']).resolve())
    controls = {
        'separate-namespaces': {'manifest_version': 1, 'inputs': [{**first, 'identity_namespace': 'review-A'}, {**first, 'id': 'same-log-other-namespace', 'identity_namespace': 'review-B'}]},
        'input-count-over-hard-limit': {'manifest_version': 1, 'inputs': [{**first, 'id': 'entry-' + str(i)} for i in range(129)]},
        'invalid-namespace': {'manifest_version': 1, 'inputs': [{**first, 'identity_namespace': 0}]},
        'unsupported-manifest': {'manifest_version': 2, 'inputs': [first]},
    }
    for name, control in controls.items():
        save(R / 'manifests' / (name + '.json'), control)
    cli('separate-namespaces', R / 'manifests/separate-namespaces.json')
    reports['separate-namespaces'] = compare('separate-namespaces', R / 'manifests/separate-namespaces.json', R / 'runs/separate-namespaces')
    for name, flag, value in [('record-budget', '--max-records', '2'), ('total-budget', '--max-total-bytes', '1'), ('line-budget', '--max-line-bytes', '512'), ('input-budget', '--max-input-bytes', '10000')]:
        report = cli(name, manifest('tails'), 3, [flag, value])
        assert report['analysisStatus'] == 'incomplete-input-processing' and report['dataQualityVerdict'] == 'not assessed as pass/fail'
    for name in ('digest-mismatch', 'missing-input'):
        report = cli(name, manifest(name), 3)
        assert not report['inputs'][0]['inputTrusted'] and report['summary']['sample']['attributedIdentityAnchors'] == 0
    cli('command-text', manifest('command-text'))
    command = compare('command-text', manifest('command-text'), R / 'runs/command-text')
    assert command['summary']['sample']['attributedIdentityAnchors'] == command['summary']['health']['attributedIdentityAnchors'] == 0
    original_output = sha(R / 'runs/tails/REPORT.json')
    cli('no-overwrite', manifest('tails'), 2, output=R / 'runs/tails')
    assert sha(R / 'runs/tails/REPORT.json') == original_output
    cli('output-boundary', manifest('tails'), 2, output=R / 'forbidden-output')
    assert not (R / 'forbidden-output').exists()
    cli('duplicate-id', manifest('duplicate-input-id'), 2)
    for name in ('input-count-over-hard-limit', 'invalid-namespace', 'unsupported-manifest'):
        cli(name, R / 'manifests' / (name + '.json'), 2)
    cli('hard-total-limit', manifest('tails'), 2, ['--max-total-bytes', '67108865'])
    cli('zero-record-budget', manifest('tails'), 2, ['--max-records', '0'])
    cli('reserved-output-name', manifest('tails'), 2, output=R / 'runs/CON')
    assert reports['reverse']['summary'] == reports['tails']['summary']
    assert reports['reverse']['sampleGroups'] == reports['tails']['sampleGroups']
    assert reports['unscoped-repeat']['summary']['sample']['attributedIdentityAnchors'] == 2 * reports['repeat']['summary']['sample']['attributedIdentityAnchors']
    assert reports['separate-namespaces']['summary'] == reports['unscoped-repeat']['summary']
    assert all(x['crossInputAttribution'] == 'unknown-isolated-to-input' for x in reports['unscoped-repeat']['inputs'])
    invoke('candidate-integrity-after', [PYTHON, '-X', 'utf8', '-B', str(C / 'seal.py'), 'audit', '--sources'], 0)
    assert sha(TOOL) == TOOL_SHA and sha(C / 'nav_quality_report.py') == TOOL_SHA
    save(R / 'CLI-REVIEW.json', {'status': 'passed-listed-independent-real-cli-checks', 'commands': calls, 'commandCount': len(calls), 'actualCliCommandCount': len(calls) - 2, 'toolSha256': TOOL_SHA, 'realReferenceReports': sorted(p.relative_to(R).as_posix() for p in (R / 'reference').glob('*.json')), 'candidateAndOriginalSourcesUnchanged': True, 'syntheticLogRecords': 0, 'unitTests': 0, 'productionWrites': False, 'dataQualityPassClaimed': False})
    print(json.dumps({'status': 'passed-listed-independent-real-cli-checks', 'commands': len(calls), 'actualCliCommands': len(calls) - 2, 'independentlyMeasuredReplays': len(reports) + 1, 'toolSha256': TOOL_SHA, 'productionWrites': False}), flush=True)
    return 0

if __name__ == '__main__':
    sys.exit(main())
