"""Export bounded source arbitration observations from local F10 or MWEnhance logcat files."""
import argparse
import json
from pathlib import Path
import re
import sys
from f10_contract import envelope, export_bounded, serialize

FIELDS = 'v pid mono_ms origin selected selection connection sessions playing unknown candidate count dropped'.split()
CANDIDATES = {0: 'none_or_conflict', 1: 'playing_observed', 2: 'selected_playing_observed', 3: 'bound_known_state_continuation'}
LOGCAT = re.compile(r'^([0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\.[0-9]{3})\s+([0-9]+)\s+[0-9]+ [VDIWEF] MWEnhance: (.+)\n$')
PAIR = re.compile(r'([a-z_]+)=(-?(?:0|[1-9][0-9]{0,18}))(?=\s|$)')


def parse_line(line):
    if 'event=music_arbitration ' in line:
        match = LOGCAT.fullmatch(line)
        if match is None or ' | ' not in match[3]:
            raise ValueError('logcat_envelope')
        header, payload = match[3].split(' | ', 1)
        pairs = [item.split('=', 1) for item in header.split()]
        if any(len(item) != 2 for item in pairs) or len({item[0] for item in pairs}) != len(pairs):
            raise ValueError('logcat_header')
        fields = dict(pairs)
        expected = dict(module='music', event='music_arbitration', encoding='backslash', parts='1', part='1', offset='0')
        if any(fields.get(key) != value for key, value in expected.items()):
            raise ValueError('logcat_fragment_or_encoding')
        if any(fields.get(key) != str(len(payload)) for key in ('chars', 'escaped_chars', 'end')):
            raise ValueError('logcat_length')
        timestamp, recovery = match[1], None
        if fields.get('pid') != match[2]:
            raise ValueError('logcat_pid')
        header_pid = int(match[2])
    else:
        parsed = envelope(line, 'music_arbitration')
        if parsed is None:
            return None
        payload, timestamp, recovery = parsed
        header_pid = None
    if not payload.isascii() or len(payload) > 384:
        raise ValueError('payload_budget')
    pairs = PAIR.findall(payload)
    if PAIR.sub('', payload).strip() or len(pairs) != len(FIELDS) or {key for key, value in pairs} != set(FIELDS):
        raise ValueError('field_set_or_duplicate')
    row = {key: int(value) for key, value in pairs}
    if any(value != str(row[key]) for key, value in pairs):
        raise ValueError('integer_not_canonical')
    if any(value < 0 or value >= 1 << 63 for key, value in row.items() if key != 'selected'):
        raise ValueError('integer_range')
    if not -(1 << 31) <= row['selected'] < 1 << 31 or not 0 < row['pid'] < 1 << 31:
        raise ValueError('identity_range')
    if header_pid is not None and row['pid'] != header_pid:
        raise ValueError('payload_pid')
    if row['v'] != 1 or row['origin'] not in (1, 2, 3) or row['candidate'] not in CANDIDATES or row['count'] == 0:
        raise ValueError('version_or_enum')
    if not 1 <= row['unknown'] <= row['sessions'] <= 64 or row['playing'] + row['unknown'] > row['sessions']:
        raise ValueError('session_counts')
    if row['candidate'] in (1, 2) and row['playing'] != 1 or row['candidate'] == 3 and row['playing'] != 0:
        raise ValueError('candidate_state')
    row.update(candidate_name=CANDIDATES[row['candidate']], timestamp=timestamp, recovery=recovery)
    return row


def export(paths):
    def inputs():
        for raw in paths:
            path = Path(raw)
            if path.is_dir():
                yield from path.glob('mutwindown-*.log')
            else:
                yield path
    result = export_bounded(inputs(), 'music_arbitration', parse_line, 'music-arbitration-export-v1')
    result['evidence'] = ('Scan observation only: candidate precedes member/token/signer gates and binding. '
                          'unknown stays unknown; no audible/focus or successful card/pixel claim. '
                          'origin 1=follower scan, 2=follower permission reread, 3=selected global reread. '
                          'Rate limits, queue loss and partial capture can omit rows.')
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('inputs', nargs='+')
    parser.add_argument('--output', required=True, type=Path)
    arguments = parser.parse_args()
    result = export(arguments.inputs)
    with arguments.output.open('xb') as stream:
        stream.write(serialize(result))
    print(json.dumps(dict(rows=len(result['rows']), rejected=result['stats']['rejected_rows'], partial=result['input_partial'])))
    return 2 if result['stats']['rejected_rows'] or result['input_partial'] else 0


if __name__ == '__main__':
    sys.exit(main())
