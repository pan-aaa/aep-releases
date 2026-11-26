"""Export fixed v11 playback_follow observations from retained local logs only."""
import argparse
from datetime import datetime
import fnmatch
import importlib.util
import itertools
import os
from pathlib import Path
import re
import sys


P = Path(__file__).resolve()
R = P.parents[2]


def _load_contract():
    # The isolated candidate uses its frozen reader. An integrated scripts/ copy
    # uses the existing sibling reader. Never import a similarly named module
    # from the current working directory or a caller-supplied search path.
    sibling = P.parent / 'f10_contract.py'
    path = sibling if sibling.is_file() else R / 'before' / 'scripts' / 'f10_contract.py'
    spec = importlib.util.spec_from_file_location('_playback_follow_f10_contract', path)
    if spec is None or spec.loader is None:
        raise ImportError('shared_f10_contract_unavailable')
    module = importlib.util.module_from_spec(spec)
    # Loading the frozen dependency must not create a candidate-side cache.
    previous = sys.dont_write_bytecode
    try:
        sys.dont_write_bytecode = True
        spec.loader.exec_module(module)
    finally:
        sys.dont_write_bytecode = previous
    return module


_CONTRACT = _load_contract()
FAILURE_STAGES = _CONTRACT.FAILURE_STAGES
LIMITS = _CONTRACT.LIMITS
PREFIX = _CONTRACT.PREFIX
export_bounded = _CONTRACT.export_bounded
serialize = _CONTRACT.serialize

BASE = ('v process source package selection connection flow request wall_ms mono_ms '
        'stage reason queue_dropped store_admitted store_failures_before '
        'store_contentions_before store_budget_dropped_before event_queue_rejected_before').split()
DETAIL = ('lane_id event_seq phase input_seq publication_seq browser_lane sample_seq '
          'state_present state_enum position_ms update_ms speed_bits actions sample_now_ms '
          'duration_ms await_update_ms gate failure_mask flags route input_source '
          'desktop_epoch card_epoch observation_epoch intent_origin track_epoch phase_attempt '
          'phase_suppressed diagnostic_errors').split()
FIELDS = BASE + DETAIL
TEXT_FIELDS = frozenset(('process', 'source', 'package', 'stage', 'reason'))
SIGNED_LONG_FIELDS = frozenset(('position_ms', 'update_ms', 'actions', 'duration_ms', 'await_update_ms'))
SIGNED_INT_FIELDS = frozenset(('speed_bits', 'state_enum'))
SOURCES = frozenset(('unknown oem:bluetooth oem:usb oem:fm oem:mini oem:qq '
                     'oem:ximalaya oem:vohico oem:netease oem:bilibili oem:yunting').split())
PHASE_NAMES = {
    1: 'callback', 2: 'lyric_gate', 3: 'publication_enter', 4: 'publication_return',
    5: 'runtime_sink', 6: 'card_enter', 7: 'card_return', 8: 'reconcile', 9: 'initial',
}
PHASE_GATES = {
    1: frozenset(range(7)), 2: frozenset(range(6)), 3: frozenset(range(8)),
    4: frozenset((0, 8)), 5: frozenset((0, 1)), 6: frozenset((0,)),
    7: frozenset((0, 1)), 8: frozenset((0,)), 9: frozenset((0,)),
}
PHASE_FLAG_MASKS = {1: 0, 2: 31, 3: 1, 4: 3, 5: 7, 6: 0,
                    7: (1 << 31) - 1, 8: 3, 9: 0}
NUMBER = r'(?:0|[1-9][0-9]{0,18})'
SIGNED = r'(?:0|-?[1-9][0-9]{0,18})'
STAMP = r'(?P<timestamp>[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3})'
STORE = (r' \[ssLog_recovered store=lyrics failures=(?P<store_failures>' + NUMBER
         + r') lock_contentions=(?P<store_contentions>' + NUMBER
         + r') rotations=(?P<store_rotations>' + NUMBER
         + r') budget_dropped=(?P<store_dropped>' + NUMBER + r')\]')
ROADTEST = (r' \[ssLog_recovered failures=(?P<failures>' + NUMBER
            + r') lock_contentions=(?P<contentions>' + NUMBER
            + r') last=(?P<last>' + '|'.join(FAILURE_STAGES) + r')\]')
ENVELOPE = re.compile(PREFIX + STAMP + r' \| music_diag \| '
                      r'(?P<payload>[A-Za-z0-9_.:= -]+?)(?:' + STORE
                      + r')?(?:' + ROADTEST + r')?\r?\n', re.ASCII)


def identifiable(line):
    marker = ' | music_diag | '
    if marker not in line:
        return False
    payload = line.split(marker, 1)[1]
    return (re.search(r'(?:^|\s)v=11(?:\s|$)', payload, re.ASCII) is not None
            and re.search(r'(?:^|\s)stage=playback_follow(?:\s|$)', payload, re.ASCII) is not None)


def number(value, signed=False, bits=64):
    if re.fullmatch(SIGNED if signed else NUMBER, value, re.ASCII) is None:
        raise ValueError('noncanonical_or_out_of_range_integer')
    parsed = int(value)
    minimum = -(1 << (bits - 1)) if signed else 0
    maximum = (1 << (bits - 1)) - 1
    if not minimum <= parsed <= maximum:
        raise ValueError('noncanonical_or_out_of_range_integer')
    return parsed


def parse_line(line):
    # Older event schemas and other v11 stages remain unrelated input.
    if not identifiable(line):
        return None
    if len(line) > LIMITS['line_bytes'] or len(line.encode('utf-8')) > LIMITS['line_bytes']:
        raise ValueError('line_budget')
    if ' [truncated]' in line:
        raise ValueError('writer_truncated')
    match = ENVELOPE.fullmatch(line)
    if match is None:
        raise ValueError('envelope_or_recovery_suffix')
    try:
        datetime.strptime(match['timestamp'], '%Y-%m-%d %H:%M:%S.%f')
    except ValueError:
        raise ValueError('timestamp_domain') from None
    row = {}
    parts = match['payload'].split()
    for part in parts:
        if part.count('=') != 1:
            raise ValueError('field_spelling')
        key, value = part.split('=', 1)
        if key in row:
            raise ValueError('duplicate_field')
        row[key] = value
    if set(row) != set(FIELDS) or len(parts) != len(FIELDS):
        raise ValueError('field_set')
    if row['v'] != '11' or row['stage'] != 'playback_follow' or row['reason'] not in ('ok', 'refused'):
        raise ValueError('version_stage_reason')
    process = re.fullmatch(r'([1-9][0-9]{0,9})-(' + NUMBER + r')', row['process'], re.ASCII)
    if process is None or int(process[1]) >= 1 << 31:
        raise ValueError('process_identity')
    number(process[2])
    source, package = row['source'], row['package']
    if source.startswith('app:'):
        if (source != 'app:' + package or len(package) > 255
                or re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+', package, re.ASCII) is None):
            raise ValueError('source_package')
    elif source not in SOURCES or package != 'none':
        raise ValueError('source_package')
    for key in FIELDS:
        if key not in TEXT_FIELDS:
            row[key] = number(row[key], signed=key in SIGNED_LONG_FIELDS or key in SIGNED_INT_FIELDS,
                              bits=32 if key in SIGNED_INT_FIELDS or key == 'flags' else 64)
    domains = {'phase': (1, 9), 'state_present': (0, 1), 'store_admitted': (0, 1),
               'route': (0, 3), 'input_source': (0, 3), 'intent_origin': (0, 3),
               'gate': (0, 8), 'failure_mask': (0, 4095), 'flags': (0, (1 << 31) - 1)}
    for key, (minimum, maximum) in domains.items():
        if not minimum <= row[key] <= maximum:
            raise ValueError(key + '_domain')
    phase, flags = row['phase'], row['flags']
    if row['gate'] not in PHASE_GATES[phase]:
        raise ValueError('phase_gate_domain')
    if flags & ~PHASE_FLAG_MASKS[phase]:
        raise ValueError('phase_flags_domain')
    if phase == 5 and flags not in (1, 2, 3, 4):
        raise ValueError('runtime_flags_domain')
    if phase == 7 and (flags & 63) > 43:
        raise ValueError('card_step_domain')
    if (row['reason'] == 'ok') != (row['gate'] == 0):
        raise ValueError('reason_gate_domain')
    row['timestamp'] = match['timestamp']
    row['f10_recovery'] = None if match['failures'] is None else dict(
        failures=number(match['failures']), lock_contentions=number(match['contentions']), last=match['last'])
    row['store_recovery'] = None if match['store_failures'] is None else {
        key: number(match['store_' + key]) for key in ('failures', 'contentions', 'rotations', 'dropped')}
    return row


def encoded(logs):
    # Keep the existing directory contract and shared budgets without invoking
    # f10_contract.envelope, whose payload is numeric-only.
    given = list(itertools.islice(iter(logs), LIMITS['path_arguments'] + 1))
    expansion = dict(source_arguments_examined=min(len(given), LIMITS['path_arguments']),
                     source_argument_limit=len(given) > LIMITS['path_arguments'],
                     directories=0, directory_entries_examined=0,
                     directory_entry_limit=False, directory_match_limit=False)

    def paths():
        for raw in given[:LIMITS['path_arguments']]:
            try:
                text = os.fspath(raw)
                if not isinstance(text, str) or len(text) > LIMITS['path_chars']:
                    yield raw
                    continue
                path = Path(text)
                if not path.is_dir():
                    yield path
                    continue
                expansion['directories'] += 1
                selected = []
                with os.scandir(path) as entries:
                    for index, entry in enumerate(entries):
                        if index >= 4096:
                            expansion['directory_entry_limit'] = True
                            break
                        expansion['directory_entries_examined'] += 1
                        if fnmatch.fnmatchcase(entry.name, 'mutwindown-*.log'):
                            selected.append(Path(entry.path))
                            if len(selected) > LIMITS['path_arguments']:
                                expansion['directory_match_limit'] = True
                                break
                yield from sorted(selected)
            except (OSError, RuntimeError, ValueError, TypeError):
                yield raw

    result = export_bounded(paths(), 'music_diag', parse_line, 'music-playback-follow-v11')
    result['input_expansion'] = expansion
    result['phase_names'] = PHASE_NAMES
    result['store_recovered_rows'] = sum(row['store_recovery'] is not None for row in result['rows'])
    if expansion['source_argument_limit'] or expansion['directory_entry_limit'] or expansion['directory_match_limit']:
        result['input_partial'] = True
    result['boundary'] = (
        'Local diagnostic correlations only. v11 playback_follow is the sole accepted event schema. '
        'State/clock values are observed scalars, never an atomic source snapshot or authority. '
        'LYRIC_GATE flag 16 identifies a direct publication trigger; otherwise publication_seq is the latest parent publication. '
        'Entry/return marks an invocation boundary, not pixels, audible output or a repair. '
        'No title, lyric text, track ID, token or exception content is exported. '
        'Missing rows can reflect suppression, queue/store/I/O budgets, process exit, rotation or partial input. '
        'Input order is retained; no resampling, synthetic events or cross-file deduplication. '
        'Shared recovered_rows counts RoadTest suffixes; store_recovered_rows counts retained rows with the lyrics-store suffix.')
    return serialize(result)


def export(logs, out):
    destination = Path(out) / 'playback_follow.json'
    with destination.open('xb') as stream:
        stream.write(encoded(logs))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('logs', nargs='+', type=Path)
    parser.add_argument('--output', required=True, help='New JSON file, or - for stdout; existing files are never overwritten.')
    args = parser.parse_args()
    payload = encoded(args.logs)
    if args.output == '-':
        sys.stdout.buffer.write(payload)
    else:
        with Path(args.output).open('xb') as stream:
            stream.write(payload)


if __name__ == '__main__':
    main()
