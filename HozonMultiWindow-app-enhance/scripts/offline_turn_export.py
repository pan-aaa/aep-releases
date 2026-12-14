"""Extract bounded turn diagnostics from retained F10 or single-part MWEnhance logcat records."""
import argparse
import collections
import json
import math
from pathlib import Path
import re

FIELDS = {
    'v', 'process', 'thread', 'stage', 'detail', 'identity', 'property', 'area', 'status',
    'source_time_raw', 'source_unit', 'value', 'wall_ms', 'mono_ms', 'write_mono_ms', 'observed',
    'suppressed', 'lock_dropped', 'rate_dropped', 'queue_dropped', 'capture_failures',
    'io_failures_before', 'lock_contentions_before', 'rotations_before', 'rendered', 'audio', 'side_view'}
LEGACY_COUNTERS = {'io_failures_before', 'lock_contentions_before', 'rotations_before'}
SINK_FIELDS = {'system_dropped_records_before', 'system_failures_before',
               'diagnostic_worker_or_resource_failures_before', 'sink_counters_scope',
               'sink_counters_at', 'sink_snapshot', 'file_io', 'old_io_metrics_applicable'}
OEM_FIELDS = {'oem_raw_type', 'oem_raw_value', 'oem_rate_dropped', 'oem_lock_dropped', 'oem_queue_dropped'}
OEM_STAGES = ('oem_callback_map', 'oem_callback_value_change', 'oem_callback_rate_drop',
              'oem_callback_executor_attempt', 'oem_callback_executor_return')
OEM_PROPERTIES = {0x2140087d, 0x21400590, 0x2160087b, 0x21400844, 0x214008f4, 0x2160064d}
SR_EVENTS = {'sr_signal', 'sr_surface', 'sr_preview'}
SR_KEYS = set(('v request source dropped errors applied rendered registered uptime_ms received last_rx_age_ms '
               'trusted rx result limited fields stage property area status source_ts known value detail '
               'left straight right visibility shown attached width height slots seconds token phase present '
               'valid frame_w frame_h visible_w visible_h predraw elapsed_ms skipped pixels').split())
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


def tokens(text):
    values = {}
    for token in text.strip().split():
        if token.count('=') != 1:
            raise ValueError('unknown_schema')
        key, value = token.split('=', 1)
        if not key or not value or key in values:
            raise ValueError('unknown_schema')
        values[key] = value
    return values


def parse(line):
    envelope = None
    if 'MWEnhance: ' in line:
        header, separator, payload = line.split('MWEnhance: ', 1)[1].partition(' | ')
        if not any('event=' + event + ' ' in header for event in (*SR_EVENTS, 'turn_diag', 'turn_oem_summary')):
            return None
        envelope = tokens(header)
        if not separator or envelope.get('module') != 'sr' or envelope.get('sink') != 'logcat':
            raise ValueError('invalid_envelope')
        if envelope.get('parts') != '1' or envelope.get('part') != '1':
            raise ValueError('fragment_requires_reassembly')
        payload = payload.rstrip('\r\n')
        if (envelope.get('encoding') != 'backslash' or '\\' in payload
                or envelope.get('offset') != '0' or envelope.get('end') != str(len(payload))
                or envelope.get('chars') != str(len(payload))
                or envelope.get('escaped_chars') != str(len(payload))):
            raise ValueError('invalid_envelope')
        if any(not re.fullmatch(r'\d{1,20}', envelope.get(key, ''))
               for key in ('pid', 'session', 'seq')):
            raise ValueError('invalid_envelope')
        event = envelope.get('event')
        if event in SR_EVENTS:
            values = tokens(payload)
            if (values.keys() - SR_KEYS or values.get('v') != '1'
                    or not re.fullmatch(r'\d{1,20}', values.get('request', ''))
                    or any(not re.fullmatch(r'[a-zA-Z0-9_.:,\-]{1,1400}', value) for value in values.values())):
                raise ValueError('unknown_schema')
            if event == 'sr_signal':
                if (values.get('applied') != 'unknown' or values.get('rendered') != 'unknown'
                        or values.get('source') not in ('oem', 'bridge', 'monitor', 'view', 'map')
                        or values['source'] == 'map' and values.get('trusted') != 'false'):
                    raise ValueError('unexpected_claim')
            elif event == 'sr_surface' and values.get('pixels') != 'unknown':
                raise ValueError('unexpected_claim')
            return {'stage': event, 'observation': values, 'envelope': {key: envelope.get(key, 'unknown')
                    for key in ('pid', 'session', 'seq', 'buildId', 'versionProfile', 'packageProfile', 'mono_ns')}}
        if event == 'turn_oem_summary':
            values = tokens(payload)
            expected = {'v', 'process', 'property', 'area', 'status', 'detail', 'count', 'start_mono_ms', 'end_mono_ms',
                        'minimum', 'maximum', 'last', 'last_source_time_raw', 'source_unit', 'scope', 'aggregate', 'rendered'}
            if set(values) != expected or values['v'] != '1':
                raise ValueError('unknown_schema')
            if (not re.fullmatch(r'\d{1,12}-\d{1,20}', values['process'])
                    or values['source_unit'] != 'unknown' or values['rendered'] != 'unknown'
                    or values['scope'] != 'admitted_callback_map' or values['aggregate'] != 'finite_numeric'):
                raise ValueError('unexpected_claim')
            for key in ('property', 'area', 'status', 'detail', 'count', 'start_mono_ms', 'end_mono_ms', 'last_source_time_raw'):
                pattern = r'-?\d{1,20}' if key == 'last_source_time_raw' else r'\d{1,20}'
                if not re.fullmatch(pattern, values[key]):
                    raise ValueError('invalid_number')
                values[key] = int(values[key])
            for key in ('minimum', 'maximum', 'last'):
                if not re.fullmatch(r'-?\d{1,24}(?:\.\d{1,24})?(?:E[+-]?\d{1,4})?', values[key]):
                    raise ValueError('invalid_number')
                values[key] = float(values[key])
                if not math.isfinite(values[key]):
                    raise ValueError('invalid_number')
            if (values['property'] != 0x2160064d or values['area'] != 0 or values['status'] != 0 or values['detail'] != 0
                    or values['count'] < 1 or values['end_mono_ms'] - values['start_mono_ms'] < 1000
                    or not values['minimum'] <= values['last'] <= values['maximum']):
                raise ValueError('invalid_summary')
            values['stage'] = 'oem_callback_summary'
            values['envelope'] = {key: envelope.get(key, 'unknown')
                                  for key in ('pid', 'session', 'seq', 'buildId', 'versionProfile', 'sourceRevision')}
            return values
    else:
        parts = line.split(' | ', 2)
        if len(parts) != 3 or parts[1] != 'turn_diag':
            return None
        payload = parts[2].split(' [ssLog_recovered', 1)[0]
    values = tokens(payload)
    oem = values.get('stage') in OEM_STAGES
    modern = 'sink_counters_scope' in values
    if envelope and not modern:
        raise ValueError('unknown_schema')
    expected = (FIELDS - LEGACY_COUNTERS) | SINK_FIELDS if modern else FIELDS
    if modern and values.get('sink_counters_at') == 'not_exposed_by_abi':
        expected |= {'sink_counters_available'}
    if oem:
        expected |= OEM_FIELDS
    if set(values) != expected or values['v'] != '1':
        raise ValueError('unknown_schema')
    if values['stage'] not in STAGES + OEM_STAGES or values['identity'] not in ('unknown', 'property_tuple'):
        raise ValueError('unknown_enum')
    if not re.fullmatch(r'\d{1,12}-\d{1,20}', values['process']):
        raise ValueError('invalid_process')
    for key in ('rendered', 'audio', 'side_view', 'source_unit'):
        if values[key] != 'unknown':
            raise ValueError('unexpected_claim')
    text = {'v', 'process', 'stage', 'identity', 'rendered', 'audio', 'side_view', 'source_unit'}
    if modern:
        sink_contract = {'sink_counters_scope': 'process_logcat',
                         'file_io': 'false', 'old_io_metrics_applicable': 'false'}
        if values['sink_counters_at'] == 'before_dispatch':
            sink_contract.update(sink_counters_at='before_dispatch', sink_snapshot='non_atomic')
        elif values['sink_counters_at'] == 'not_exposed_by_abi':
            sink_contract.update(sink_counters_at='not_exposed_by_abi', sink_snapshot='not_available',
                                 sink_counters_available='false', system_dropped_records_before='unknown',
                                 system_failures_before='unknown')
        else:
            raise ValueError('unexpected_claim')
        if any(values[key] != value for key, value in sink_contract.items()):
            raise ValueError('unexpected_claim')
        text |= sink_contract.keys()
    if oem:
        if values['oem_raw_type'] not in ('null', 'integer', 'long', 'float', 'double', 'boolean', 'string', 'unsupported'):
            raise ValueError('unknown_enum')
        raw = values['oem_raw_value']
        if not re.fullmatch(r'(?:omitted|null|true|false|NaN|-?Infinity|-?\d{1,24}(?:\.\d{1,24})?(?:E[+-]?\d{1,4})?)', raw):
            raise ValueError('invalid_number')
        text |= {'oem_raw_type', 'oem_raw_value'}
    optional = {'status', 'source_time_raw', 'value'}
    for key in expected - text:
        value = values[key]
        if key in optional and value == 'unknown':
            continue
        if not re.fullmatch(r'-?\d{1,20}', value):
            raise ValueError('invalid_number')
        values[key] = int(value)
    if values['property'] not in PROPERTIES | (OEM_PROPERTIES if oem else set()):
        raise ValueError('unexpected_property')
    if envelope:
        values['envelope'] = {key: envelope.get(key, 'unknown')
                              for key in ('pid', 'session', 'seq', 'buildId', 'versionProfile', 'sourceRevision')}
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
                                 'logcatMultipartRequiresPriorReassembly': True,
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
                                 'unexpected_claim', 'invalid_number', 'unexpected_property',
                                 'invalid_envelope', 'fragment_requires_reassembly') else 'invalid_encoding'] += 1
        output.write(json.dumps({'type': 'summary', 'observations': rows, 'stageCounts': stages,
                                 'rejected': rejected, 'runtimeVerified': False}) + '\n')
    print(json.dumps({'observations': rows, 'rejected': rejected}))


if __name__ == '__main__':
    main()
