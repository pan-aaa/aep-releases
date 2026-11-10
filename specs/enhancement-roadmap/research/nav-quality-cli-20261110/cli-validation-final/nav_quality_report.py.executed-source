"""Report bounded observations from explicit local nav JSONL captures; no quality pass claim."""
import argparse
from collections import Counter, defaultdict
import hashlib
import json
from pathlib import Path
import re
import sys

BASE = Path(__file__).resolve().parent
RUNS = BASE / 'runs'
REVISION = 'V2.0.4-collection-1'
SESSION = re.compile(r'[0-9a-f]{32}\Z')
SHA256 = re.compile(r'[0-9a-f]{64}\Z')
SAFE_ID = re.compile(r'[A-Za-z0-9][A-Za-z0-9_.-]{0,95}\Z')
RESERVED = re.compile(r'(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\..*)?\Z', re.I)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def integer(value, minimum=0):
    return type(value) is int and minimum <= value <= 9223372036854775807


def signed_long(value):
    return type(value) is int and -9223372036854775808 <= value <= 9223372036854775807


def strict_pairs(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError('duplicate_json_key')
        result[key] = value
    return result


def reject_constant(value):
    raise ValueError('nonstandard_json_constant')


def decode(data):
    return json.loads(data.decode('utf-8'), object_pairs_hook=strict_pairs,
                      parse_constant=reject_constant)


def local_path(value, relative_to):
    if not isinstance(value, str) or not value or '\x00' in value:
        raise ValueError('invalid_path')
    text = value.replace('\\', '/')
    if text.startswith('//') or '://' in text or ':' in text[2:]:
        raise ValueError('nonlocal_or_stream_path')
    path = Path(value)
    if not path.is_absolute():
        path = relative_to / path
    resolved = path.resolve()
    if str(resolved).replace('\\', '/').startswith('//'):
        raise ValueError('nonlocal_resolved_path')
    return resolved


def read_manifest(path):
    with path.open('rb') as source:
        data = source.read(524289)
    if len(data) > 524288:
        raise ValueError('manifest_budget')
    manifest = decode(data)
    if not isinstance(manifest, dict) or type(manifest.get('manifest_version')) is not int or manifest['manifest_version'] != 1:
        raise ValueError('unsupported_manifest')
    items = manifest.get('inputs')
    if not isinstance(items, list) or not 1 <= len(items) <= 128:
        raise ValueError('manifest_input_count')
    seen = set()
    resolved_items = []
    for item in items:
        if not isinstance(item, dict):
            raise ValueError('invalid_input_entry')
        name = item.get('id')
        if not isinstance(name, str) or not SAFE_ID.fullmatch(name) or name in seen:
            raise ValueError('invalid_or_duplicate_input_id')
        seen.add(name)
        if not integer(item.get('bytes')) or not isinstance(item.get('sha256'), str) or not SHA256.fullmatch(item['sha256']):
            raise ValueError('missing_expected_input_digest_or_size')
        if item.get('scope') not in ('head', 'tail', 'full_file', 'unknown'):
            raise ValueError('invalid_scope')
        namespace = item.get('identity_namespace')
        if namespace is not None and (not isinstance(namespace, str) or not SAFE_ID.fullmatch(namespace)):
            raise ValueError('invalid_identity_namespace')
        resolved_items.append({**item, 'resolvedPath': local_path(item.get('path'), path.parent)})
    return data, resolved_items


def projection(item, kind):
    identity_fields = ['schema_version', 'session', 'generation']
    if kind == 'sample':
        identity_fields += ['revision', 'seq']
    else:
        identity_fields += ['elapsed_ms']
    issues = []
    if type(item.get('schema_version')) is not int or item.get('schema_version') != 1:
        issues.append('schema_version')
    if not isinstance(item.get('session'), str) or not SESSION.fullmatch(item['session']):
        issues.append('session')
    if not integer(item.get('generation')):
        issues.append('generation')
    if kind == 'sample':
        if item.get('revision') != REVISION:
            issues.append('revision')
        if not integer(item.get('seq'), 1):
            issues.append('seq')
    elif not integer(item.get('elapsed_ms')):
        issues.append('elapsed_ms')
    if issues:
        return None, issues
    selected = {key: item[key] for key in identity_fields}
    if kind == 'sample':
        fields = ['valid', 'source_time', 'source_time_unit', 'source_advanced', 'input_valid',
                  'send_returned', 'worker_returned', 'worker_overlap', 'worker_input_matched',
                  'input_atomic', 'association', 'unity_ack', 'rendered', 'callback_ms',
                  'previous_write_seq', 'dropped', 'failures']
        selected.update({key: item[key] for key in fields if key in item})
        output = item.get('output')
        selected['output_valid'] = output.get('valid') if isinstance(output, dict) else None
        diag = item.get('diagnostics')
        selected['diagnostics_present'] = isinstance(diag, dict)
        if isinstance(diag, dict):
            counters = ['v', 'overwritten', 'omitted', 'records_omitted', 'active_omitted',
                        'slot_overflow', 'errors', 'unknown_active']
            selected['diagnostic_counts'] = {key: diag[key] for key in counters if key in diag}
            events = diag.get('events')
            threads = {event[3] for event in events if isinstance(event, list) and len(event) == 15
                       and integer(event[6]) and event[6] > 1 and integer(event[3])} if isinstance(events, list) else set()
            selected['parallel_threads_observed'] = diag.get('v') == 1 and len(threads) > 1
        groups = item.get('input')
        selected['input_group_truncation_counts'] = {key: group['truncated'] for key, group in groups.items()
                                                     if isinstance(group, dict) and integer(group.get('truncated'))
                                                     and group['truncated'] > 0} if isinstance(groups, dict) else {}
    else:
        selected.update({key: item[key] for key in ['callback_count', 'worker_count', 'gate',
                         'initialized', 'paused', 'current_sr', 'failures', 'dropped', 'diagnostics'] if key in item})
    return selected, []


def classify_line(item, location):
    if isinstance(item, dict):
        if item.get('kind') == 'health':
            kind = 'health'
        elif 'seq' in item or 'valid' in item or 'revision' in item:
            kind = 'sample'
        else:
            return {'issue': 'unrecognized_record_kind', **location}, None
        selected, issues = projection(item, kind)
        if issues:
            return {'issue': 'unattributed_or_unsupported_record', 'kind': kind,
                    'invalidOrMissingIdentityFields': issues, **location}, None
        canonical = json.dumps(item, sort_keys=True, separators=(',', ':'), ensure_ascii=True, allow_nan=False).encode('ascii')
        return None, {'kind': kind, 'contentSha256': sha(canonical), 'fields': selected, 'location': location}
    return {'issue': 'json_not_object', **location}, None


def read_input(item, args, used):
    path = item['resolvedPath']
    result = {key: item[key] for key in ['id', 'bytes', 'sha256', 'scope']}
    result.update({'path': str(path), 'provenance': item.get('provenance'),
                   'identityNamespace': item.get('identity_namespace'),
                   'crossInputAttribution': 'caller-declared-namespace' if item.get('identity_namespace') else 'unknown-isolated-to-input',
                   'observedBytes': 0, 'observedSha256': None, 'completeLocalRead': False,
                   'inputTrusted': False, 'physicalLines': 0, 'issues': [], 'parsedOccurrences': Counter(),
                   'recordsNotParsedByBudget': 0})
    records = []
    try:
        before = path.stat()
        if not path.is_file():
            raise ValueError('not_regular_file')
        if before.st_size > args.max_input_bytes:
            raise ValueError('input_byte_budget')
        if before.st_size > args.max_total_bytes - used['bytes']:
            raise ValueError('total_byte_budget')
        hasher = hashlib.sha256()
        with path.open('rb') as stream:
            while True:
                remaining = min(args.max_input_bytes - result['observedBytes'], args.max_total_bytes - used['bytes'])
                part = stream.readline(min(args.max_line_bytes + 1, remaining + 1))
                if not part:
                    result['completeLocalRead'] = True
                    break
                if len(part) > remaining:
                    raise ValueError('input_grew_beyond_byte_budget')
                used['bytes'] += len(part)
                result['observedBytes'] += len(part)
                hasher.update(part)
                raw = part
                line_hash = hashlib.sha256(part)
                length = len(part)
                overlong = len(part) > args.max_line_bytes
                while not part.endswith(b'\n') and len(part) == args.max_line_bytes + 1:
                    remaining = min(args.max_input_bytes - result['observedBytes'], args.max_total_bytes - used['bytes'])
                    part = stream.readline(min(args.max_line_bytes + 1, remaining + 1))
                    if not part:
                        break
                    if len(part) > remaining:
                        raise ValueError('input_grew_beyond_byte_budget')
                    used['bytes'] += len(part)
                    result['observedBytes'] += len(part)
                    hasher.update(part)
                    line_hash.update(part)
                    length += len(part)
                    overlong = True
                result['physicalLines'] += 1
                used['lines'] += 1
                location = {'inputId': item['id'], 'line': result['physicalLines'],
                            'byteLength': length, 'rawLineSha256': line_hash.hexdigest()}
                if used['lines'] > args.max_records:
                    result['recordsNotParsedByBudget'] += 1
                    continue
                if overlong:
                    result['issues'].append({'issue': 'line_byte_budget', **location})
                    continue
                terminated = raw.endswith(b'\n')
                if not terminated:
                    result['issues'].append({'issue': 'eof_without_newline', **location})
                if not raw.strip():
                    result['issues'].append({'issue': 'blank_line', **location})
                    continue
                if raw.lstrip().startswith((b'sh:', b'/system/bin/sh:')):
                    result['issues'].append({'issue': 'acquisition_command_text_not_log', **location})
                    continue
                try:
                    decoded = decode(raw)
                    issue, record = classify_line(decoded, location)
                except (ValueError, UnicodeError, RecursionError, OverflowError) as failure:
                    if isinstance(failure, UnicodeError):
                        reason = 'invalid_utf8'
                    elif str(failure) in ('duplicate_json_key', 'nonstandard_json_constant'):
                        reason = str(failure)
                    elif result['physicalLines'] == 1 and item['scope'] == 'tail':
                        reason = 'tail_leading_fragment_or_invalid_json'
                    elif not terminated and item['scope'] == 'head':
                        reason = 'head_trailing_fragment_or_invalid_json'
                    else:
                        reason = 'invalid_json_no_reconstruction'
                    issue, record = {'issue': reason, **location}, None
                if issue:
                    result['issues'].append(issue)
                if record:
                    result['parsedOccurrences'][record['kind']] += 1
                    records.append(record)
        result['observedSha256'] = hasher.hexdigest()
        after = path.stat()
        if (before.st_size, before.st_mtime_ns) != (after.st_size, after.st_mtime_ns):
            raise ValueError('input_changed_during_read')
        if result['observedBytes'] != item['bytes'] or result['observedSha256'] != item['sha256']:
            raise ValueError('expected_input_digest_or_size_mismatch')
        result['inputTrusted'] = True
    except (OSError, ValueError) as failure:
        result['failure'] = str(failure) if isinstance(failure, ValueError) else type(failure).__name__
        records = []
    result['parsedOccurrences'] = dict(result['parsedOccurrences'])
    return result, records


def identity(record, namespace):
    fields = record['fields']
    if record['kind'] == 'sample':
        return (namespace, fields['schema_version'], fields['revision'], fields['session'], fields['generation'], fields['seq'])
    return (namespace, fields['schema_version'], fields['session'], fields['generation'], fields['elapsed_ms'])


def observed_ranges(values):
    values = sorted(set(values))
    ranges, intervals = [], []
    for value in values:
        if not ranges or value != ranges[-1][1] + 1:
            if ranges:
                intervals.append({'afterObservedSeq': ranges[-1][1], 'beforeObservedSeq': value,
                                  'unobservedIntegerCount': value - ranges[-1][1] - 1,
                                  'meaning': 'not observed in this supplied input; cause unknown'})
            ranges.append([value, value])
        else:
            ranges[-1][1] = value
    return ranges, intervals


def summarize(records, input_results):
    buckets = {'sample': {}, 'health': {}}
    namespace_by_input = {r['id']: ('declared:' + r['identityNamespace']) if r['identityNamespace'] else 'input:' + r['id'] for r in input_results}
    for record in records:
        namespace = namespace_by_input[record['location']['inputId']]
        key = identity(record, namespace)
        variants = buckets[record['kind']].setdefault(key, {})
        variant = variants.setdefault(record['contentSha256'], {'fields': record['fields'], 'locations': []})
        variant['locations'].append(record['location'])
    index = {}
    for kind, groups in buckets.items():
        index[kind] = [{'identity': list(key), 'conflicted': len(variants) > 1,
                        'variants': [{'contentSha256': digest, **row} for digest, row in sorted(variants.items())]}
                       for key, variants in sorted(groups.items())]
    summary = {}
    for kind, groups in buckets.items():
        summary[kind] = {'attributedIdentityAnchors': len(groups),
                         'conflictedAnchors': sum(len(v) > 1 for v in groups.values()),
                         'contentVariants': sum(len(v) for v in groups.values()),
                         'exactContentDuplicateOccurrences': sum(len(row['locations']) - 1 for v in groups.values() for row in v.values())}
    metrics = defaultdict(lambda: {'samples': 0, 'recordedValid': Counter(), 'observedGateProblems': Counter(),
                                   'diagnosticLossObserved': 0, 'diagnosticsUnknown': 0,
                                   'workerOverlapTrue': 0, 'overlapWithParallelThreadEvidence': 0,
                                   'inputGroupTruncationObserved': Counter()})
    slice_rows = defaultdict(dict)
    for key, variants in buckets['sample'].items():
        group = key[:5]
        for variant in variants.values():
            for location in variant['locations']:
                slice_rows[(location['inputId'], *group)][key[-1]] = variant['fields'] if len(variants) == 1 else None
        if len(variants) != 1:
            continue
        row = next(iter(variants.values()))
        fields = row['fields']
        stats = metrics[group]
        stats['samples'] += 1
        value = fields.get('valid')
        stats['recordedValid']['true' if value is True else 'false' if value is False else 'unknown'] += 1
        checks = {k: fields.get(k) for k in ['source_advanced', 'input_valid', 'output_valid', 'send_returned', 'worker_returned']}
        checks['source_time_present'] = signed_long(fields.get('source_time'))
        checks['worker_no_overlap'] = not fields['worker_overlap'] if type(fields.get('worker_overlap')) is bool else None
        for name, value in checks.items():
            if value is not True:
                stats['observedGateProblems'][name + (':false' if value is False else ':unknown')] += 1
        if fields.get('worker_overlap') is True:
            stats['workerOverlapTrue'] += 1
            if fields.get('parallel_threads_observed'):
                stats['overlapWithParallelThreadEvidence'] += 1
        counts = fields.get('diagnostic_counts', {})
        if not fields['diagnostics_present'] or type(counts.get('v')) is not int or counts.get('v') != 1:
            stats['diagnosticsUnknown'] += 1
        if any(integer(counts.get(name)) and counts[name] > 0 for name in ['overwritten', 'omitted', 'records_omitted', 'active_omitted']):
            stats['diagnosticLossObserved'] += 1
        for name in fields['input_group_truncation_counts']:
            stats['inputGroupTruncationObserved'][name] += 1
    slices = []
    for key, by_seq in sorted(slice_rows.items()):
        ranges, intervals = observed_ranges(by_seq)
        comparisons = []
        previous = None
        for seq, fields in sorted(by_seq.items()):
            if fields is None:
                previous = None
                continue
            source_time = fields.get('source_time')
            if previous is not None:
                old_seq, old_fields = previous
                old_time = old_fields.get('source_time')
                comparable = signed_long(source_time) and signed_long(old_time) and fields.get('source_time_unit') == old_fields.get('source_time_unit') == 'unknown'
                relation = ('equal' if source_time == old_time else 'decreased' if source_time < old_time else 'increased') if comparable else 'unknown'
                comparisons.append({'afterSeq': old_seq, 'beforeSeq': seq, 'relationOfRecordedRawValues': relation,
                                    'consecutiveSeq': seq == old_seq + 1, 'physicalTimeUnit': 'unknown'})
            previous = (seq, fields)
        slices.append({'inputId': key[0], 'group': list(key[1:]), 'observedSeqRanges': ranges,
                       'conflictedSeqValues': [seq for seq, fields in sorted(by_seq.items()) if fields is None],
                       'unobservedIntervalsWithinSuppliedInput': intervals,
                       'rawSourceTimeComparisons': comparisons, 'crossVolumeContinuity': 'not inferred'})
    groups = [{'group': list(key), **{k: dict(v) if isinstance(v, Counter) else v for k, v in value.items()}}
              for key, value in sorted(metrics.items())]
    return summary, index, groups, slices


def run(args):
    manifest_path = local_path(args.manifest, Path.cwd())
    manifest_bytes, items = read_manifest(manifest_path)
    output = local_path(args.output, Path.cwd())
    run_root = RUNS.resolve()
    if not output.is_relative_to(run_root) or output == run_root or not run_root.is_relative_to(BASE):
        raise ValueError('output_must_be_new_directory_under_candidate_runs')
    parts = output.relative_to(run_root).parts
    if any(not SAFE_ID.fullmatch(p) or RESERVED.fullmatch(p) or p.endswith('.') for p in parts):
        raise ValueError('invalid_output_directory_name')
    if output.exists():
        raise ValueError('output_exists_no_overwrite')
    if any(item['resolvedPath'].is_relative_to(output) for item in items):
        raise ValueError('output_contains_input')
    results, records = [], []
    used = {'bytes': 0, 'lines': 0}
    for item in items:
        result, incoming = read_input(item, args, used)
        results.append(result)
        records.extend(incoming)
    summary, index, groups, slices = summarize(records, results)
    incomplete = any(not r['inputTrusted'] or r['recordsNotParsedByBudget']
                     or any(issue['issue'] == 'line_byte_budget' for issue in r['issues']) for r in results)
    issues = Counter(issue['issue'] for r in results for issue in r['issues'])
    report = {
        'report_schema_version': 1,
        'analysisStatus': 'incomplete-input-processing' if incomplete else 'completed-with-observation-gaps',
        'dataQualityVerdict': 'not assessed as pass/fail',
        'scope': 'explicit supplied captures only; no whole-trip or remote-file valid rate',
        'manifest': {'path': str(manifest_path), 'sha256': sha(manifest_bytes)},
        'toolSha256': sha(Path(__file__).read_bytes()),
        'budgets': {k: getattr(args, k) for k in ['max_input_bytes', 'max_total_bytes', 'max_records', 'max_line_bytes']},
        'processedBytes': used['bytes'], 'physicalLinesEncountered': used['lines'],
        'inputs': results, 'summary': summary, 'issueCounts': dict(issues),
        'sampleGroups': groups, 'perInputObservedSequences': slices,
        'boundaries': {'sourceTimeUnit': 'unknown', 'inputAtomic': False, 'unity_ack': None,
                       'rendered': 'unknown', 'crossVolumeContinuity': 'not inferred',
                       'unobservedSeqMeansDroppedSample': False,
                       'missingIdentityIsDefaulted': False, 'validRecomputedOrModified': False,
                       'healthAnchorIsStrictEventId': False,
                       'conflictsChooseWinner': False, 'wholeTripRateAvailable': False},
    }
    report_data = (json.dumps(report, ensure_ascii=False, indent=2, allow_nan=False) + '\n').encode('utf-8')
    index_data = (json.dumps(index, ensure_ascii=False, indent=2, allow_nan=False) + '\n').encode('utf-8')
    output.mkdir(parents=True, exist_ok=False)
    for filename, data in [('REPORT.json', report_data), ('IDENTITIES.json', index_data)]:
        with (output / filename).open('xb') as stream:
            stream.write(data)
    print(json.dumps({'analysisStatus': report['analysisStatus'], 'dataQualityVerdict': report['dataQualityVerdict'],
                      'summary': summary, 'issueCounts': dict(issues), 'output': str(output),
                      'reportSha256': sha(report_data)}, ensure_ascii=False))
    return 3 if incomplete else 0


def bounded_int(low, high):
    def parse(value):
        number = int(value)
        if not low <= number <= high:
            raise argparse.ArgumentTypeError(f'must be {low}..{high}')
        return number
    return parse


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', required=True, help='Explicit local input paths, sizes, SHA256 and scope')
    parser.add_argument('--output', required=True, help='New directory under this candidate runs/ only')
    parser.add_argument('--max-input-bytes', type=bounded_int(1, 16777216), default=8388608)
    parser.add_argument('--max-total-bytes', type=bounded_int(1, 67108864), default=16777216)
    parser.add_argument('--max-records', type=bounded_int(1, 100000), default=10000, help='Physical-line parsing budget')
    parser.add_argument('--max-line-bytes', type=bounded_int(1, 1048576), default=32768)
    args = parser.parse_args()
    try:
        return run(args)
    except (OSError, ValueError, UnicodeError, RecursionError) as failure:
        print(json.dumps({'analysisStatus': 'configuration-or-output-error',
                          'error': str(failure) if isinstance(failure, ValueError) else type(failure).__name__,
                          'dataQualityVerdict': 'not assessed'}, ensure_ascii=False), file=sys.stderr)
        return 2


if __name__ == '__main__':
    sys.exit(main())
