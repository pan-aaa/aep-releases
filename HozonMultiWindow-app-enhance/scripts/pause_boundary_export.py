"""Export v10 numeric pause boundaries from retained real local logs; no device access."""
import argparse
from datetime import datetime
import fnmatch
import itertools
import os
from pathlib import Path
import re

from f10_contract import FAILURE_STAGES, LIMITS, export_bounded, serialize

BASE = 'v process source package selection connection flow request wall_ms mono_ms stage reason count queue_dropped io_failures_before lock_contentions_before rotations_before source_overflow'.split()
DETAIL = 'pause_phase pause_cause'.split()
FIELDS = BASE + DETAIL
NUMBER = r'(?:0|[1-9][0-9]{0,18})'
STAMP = r'(?P<timestamp>[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3})'
STORE = (r' \[ssLog_recovered store=lyrics failures=(?P<store_failures>' + NUMBER
         + r') lock_contentions=(?P<store_contentions>' + NUMBER + r') rotations=(?P<store_rotations>'
         + NUMBER + r') budget_dropped=(?P<store_dropped>' + NUMBER + r')\]')
F10 = (r' \[ssLog_recovered failures=(?P<failures>' + NUMBER + r') lock_contentions=(?P<contentions>'
       + NUMBER + r') last=(?P<last>' + '|'.join(FAILURE_STAGES) + r')\]')
ENVELOPE = re.compile(STAMP + r' \| music_diag \| (?P<payload>[A-Za-z0-9_.:= -]+?)(?:' + STORE + r')?(?:' + F10 + r')?\r?\n', re.ASCII)
SOURCES = set('unknown oem:bluetooth oem:usb oem:fm oem:mini oem:qq oem:ximalaya oem:vohico oem:netease oem:bilibili oem:yunting'.split())

def identifiable(line):
    return ' | music_diag | ' in line and re.search(r'(?:^|\s)v=10(?:\s|$)', line.split(' | music_diag | ', 1)[1]) is not None

def number(value):
    if re.fullmatch(NUMBER, value) is None or int(value) >= 1 << 63:
        raise ValueError('noncanonical_or_out_of_range_integer')
    return int(value)

def parse_line(line):
    if not identifiable(line):
        return None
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
    if row['v'] != '10' or row['stage'] != 'pause_boundary' or row['reason'] != 'observed':
        raise ValueError('version_stage_reason')
    process = re.fullmatch(r'([1-9][0-9]{0,9})-(' + NUMBER + r')', row['process'])
    if process is None or int(process[1]) >= 1 << 31:
        raise ValueError('process_identity')
    number(process[2])
    source, package = row['source'], row['package']
    if source.startswith('app:'):
        if source != 'app:' + package or len(package) > 255 or re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+', package) is None:
            raise ValueError('source_package')
    elif source not in SOURCES or package != 'none':
        raise ValueError('source_package')
    for key in FIELDS:
        if key not in {'process', 'source', 'package', 'stage', 'reason'}:
            row[key] = number(row[key])
    if row['count'] == 0:
        raise ValueError('missing_count')
    phase, cause = (row[key] for key in DETAIL)
    if not (phase == 1 and 1 <= cause <= 8 or phase == 2 and 1 <= cause <= 3
            or phase == 3 and 0 <= cause <= 17):
        raise ValueError('pause_phase_cause')
    row['timestamp'] = match['timestamp']
    row['f10_recovery'] = None if match['failures'] is None else dict(
        failures=number(match['failures']), lock_contentions=number(match['contentions']), last=match['last'])
    row['store_recovery'] = None if match['store_failures'] is None else {
        key: number(match['store_' + key]) for key in ('failures', 'contentions', 'rotations', 'dropped')}
    return row

def encoded(logs):
    # Match the aggregate exporter's directory contract without changing its legacy readers.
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
                # Preserve normal input-issue accounting for an unavailable directory/path.
                yield raw
    result = export_bounded(paths(), 'music_diag', parse_line, 'music-pause-boundary-v1')
    result['input_expansion'] = expansion
    if expansion['source_argument_limit'] or expansion['directory_entry_limit'] or expansion['directory_match_limit']:
        result['input_partial'] = True
    result['boundary'] = ('Phase 1: first failed observe predicate group; phase 2: stale sample did not enter retirement; '
                          'phase 3: first failed retirement gate, cause 0 means retirement admitted. '
                          'SCHEMA.md defines exact fixed causes. flow/request may be zero; count is cumulative per source/stage/reason, not per cause. '
                          'No source getter, metadata, lyric text, ID or token. '
                          'This is a boundary observation, not proof of pixels, the incident root cause or continuous pause. '
                          'Missing rows can reflect rate suppression, queue/I/O budgets, process death or partial input. '
                          'Original file/directory expansion and all shared reader budgets remain unchanged.')
    return serialize(result)

def export(logs, out):
    destination = Path(out) / 'pause_boundary.json'
    with destination.open('xb') as stream:
        stream.write(encoded(logs))

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('logs', nargs='+', type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    with args.output.open('xb') as stream:
        stream.write(encoded(args.logs))
