"""Extract fixed diagnostic fields from local F10 logs. Does not infer causal edges or success."""
import argparse
import collections
import json
from pathlib import Path
import re

FIELDS = {
    'v', 'process', 'thread', 'stage', 'detail', 'identity', 'property', 'area', 'status',
    'source_time_raw', 'source_unit', 'value', 'wall_ms', 'mono_ms', 'write_mono_ms', 'observed',
    'suppressed', 'lock_dropped', 'rate_dropped', 'queue_dropped', 'capture_failures',
    'io_failures_before', 'lock_contentions_before', 'rotations_before', 'rendered', 'audio', 'side_view'}
STAGES = (
    'subscription_list', 'subscription_post', 'registration_start', 'manager_available',
    'register_call', 'register_return', 'registration_exception', 'service_connected',
    'service_disconnected', 'service_event', 'helper_event', 'map_presence', 'map_size',
    'map_member', 'sr_gate', 'switch_decision', 'switch_call', 'switch_return',
    'card_dispatch', 'card_dispatch_return', 'card_fault', 'card_ep40_41', 'card_ep32',
    'card_view', 'card_page_return', 'queue_thread', 'queue_add_return', 'queue_poll',
    'unity_initialized', 'bridge_schedule_call', 'bridge_schedule_return', 'bridge_call',
    'bridge_return', 'registration_lambda_enter', 'registration_lambda_return',
    'property_error', 'card_hide_return', 'card_execute', 'switch_map_presence', 'switch_map_member')
PROPERTIES = {0, 0x26400826, 0x21400825, 0x21400827, 0x214008c0, 0x214009f2,
              0x214008e1, 0x21400c14, 0x26400c15, 0x21400c0b, 0x21400c0c, 0x21400c58}


def parse(line):
    parts = line.split(' | ', 2)
    if len(parts) != 3 or parts[1] != 'turn_diag':
        return None
    pairs = re.findall(r'(\w+)=([^\s]+)', parts[2].split(' [ssLog_recovered', 1)[0])
    values = dict(pairs)
    if len(pairs) != len(values) or set(values) != FIELDS or values['v'] != '1':
        raise ValueError('unknown_schema')
    if values['stage'] not in STAGES or values['identity'] not in ('unknown', 'property_tuple'):
        raise ValueError('unknown_enum')
    if not re.fullmatch(r'\d{1,12}-\d{1,20}', values['process']):
        raise ValueError('invalid_process')
    for key in ('rendered', 'audio', 'side_view', 'source_unit'):
        if values[key] != 'unknown':
            raise ValueError('unexpected_claim')
    text = {'v', 'process', 'stage', 'identity', 'rendered', 'audio', 'side_view', 'source_unit'}
    optional = {'status', 'source_time_raw', 'value'}
    for key in FIELDS - text:
        value = values[key]
        if key in optional and value == 'unknown':
            continue
        if not re.fullmatch(r'-?\d{1,20}', value):
            raise ValueError('invalid_number')
        values[key] = int(value)
    if values['property'] not in PROPERTIES:
        raise ValueError('unexpected_property')
    return values


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input', action='append', required=True, type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    if args.output.resolve() in {p.resolve() for p in args.input}:
        parser.error('Output must not overwrite an input log')
    rows, rejected = 0, collections.Counter()
    stages = collections.Counter()
    # Stream to avoid holding the long-term log set in memory. No arbitrary log text is copied.
    with args.output.open('x', encoding='utf-8', newline='\n') as output:
        output.write(json.dumps({'type': 'boundary', 'causalEdgesInferred': False, 'rendered': 'unknown',
                                 'audio': 'unknown', 'sideView': 'unknown',
                                 'missingRowsMayBeSuppressedDroppedOrOutsideWindow': True}) + '\n')
        for path in args.input:
            with path.open('rb') as source:
                line_number = 0
                while True:
                    chunk = source.readline(65537)
                    if not chunk:
                        break
                    line_number += 1
                    if len(chunk) > 65536:
                        while chunk and not chunk.endswith(b'\n'):
                            chunk = source.readline(65537)
                        rejected['oversized_line'] += 1
                        continue
                    try:
                        value = parse(chunk.decode('utf-8'))
                        if value is None:
                            continue
                        value.update(type='observation', input_index=args.input.index(path), line=line_number)
                        output.write(json.dumps(value, ensure_ascii=False) + '\n')
                        rows += 1
                        stages[value['stage']] += 1
                    except (ValueError, UnicodeError) as error:
                        rejected[str(error) if str(error) in ('unknown_schema', 'unknown_enum', 'invalid_process',
                                 'unexpected_claim', 'invalid_number', 'unexpected_property') else 'invalid_encoding'] += 1
        output.write(json.dumps({'type': 'summary', 'observations': rows, 'stageCounts': stages,
                                 'rejected': rejected, 'runtimeVerified': False}) + '\n')
    print(json.dumps({'observations': rows, 'rejected': rejected}))


if __name__ == '__main__':
    main()
