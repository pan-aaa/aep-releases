"""Pure, bounded old-stock30814 resource preservation candidate.

Caller must admit the original stock, current unsigned artifact, fixed module
bindings and independently accepted captures before calling. No file, ZIP,
process, signing, authority creation or acceptance takes place here.
"""
import hashlib
import json
import struct

from binary_resource_types_count_ready import (
    Binary, NO, REGISTRY, _pool, _config_for_qualifier,
    _source_vector, parse_arsc, parse_axml,
)

PARSER_SHA256 = '75235ffb2f63679ef288562946645f46d661e4345ef2a99ffe6a35a3fcf9b1fc'
REGISTRY_SHA256 = 'c072edd9eaeb4c8a9b1c9d39aa897a3f718518ad3e1206f49c80087667cd9728'
STOCK_APK_SHA256 = '2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'
STOCK_ARSC_SHA256 = '805f45319fc84f534c90f7bd3387e1645a5157eb4dceb05b86c628a633559cb9'
PROFILES = {'sr-sample': 'com.hozonauto.multiwindow.sr-sample',
            'full': 'com.hozonauto.multiwindow'}
PUBLIC_SPEC = 0x40000000
PUBLIC_ENTRY = 2


def _need(value, message):
    if not value:
        raise ValueError(message)


def _sha(data):
    _need(type(data) is bytes, 'Expected actual bytes')
    return hashlib.sha256(data).hexdigest()


def _json_unique(data):
    def pairs(items):
        result = {}
        for key, value in items:
            _need(key not in result, 'Duplicate JSON key')
            result[key] = value
        return result
    _need(type(data) is bytes, 'Expected actual JSON bytes')
    return json.loads(data.decode('utf-8'), object_pairs_hook=pairs)


def _member(path):
    _need(type(path) is str and path.startswith('res/') and chr(92) not in path
          and all(part not in ('', '.', '..') for part in path.split('/')),
          'Unsupported resource member path')
    return path


def _file(value):
    typed = value[3]
    if typed[0] != 'scalar' or typed[1][0] != 3:
        return None
    text, styles = typed[1][1]
    if not text.startswith('res/'):
        return None
    _need(not styles, 'Styled file locator unsupported')
    return _member(text)


def _locations(data):
    """Address inventory only, after the fixed parser consumed these bytes.

    This does not supply alternative format acceptance. Every discovered
    address must match the original parser's complete ID/config keysets.
    """
    reader = Binary(data)
    _, _, end = reader.chunk(0, len(data))
    package = _pool(reader, 12, end)['stop']
    _, _, package_end = reader.chunk(package, end)
    type_offset = reader.u32(package + 268)
    key_offset = reader.u32(package + 276)
    _pool(reader, package + type_offset, package_end)
    keys = _pool(reader, package + key_offset, package_end)
    specs, entries = {}, {}
    at = keys['stop']
    chunks = 0
    while at < package_end:
        chunks += 1
        _need(chunks <= 10000, 'Address chunk budget exceeded')
        kind, header, stop = reader.chunk(at, package_end)
        if kind == 0x202:
            type_id, _, _, count = struct.unpack('<BBHI', reader.region(at + 8, 8, stop))
            for index in range(count):
                rid = 0x7f000000 | (type_id << 16) | index
                _need(rid not in specs, 'Duplicate spec address')
                specs[rid] = at + 16 + 4 * index
        elif kind == 0x201:
            type_id, _, _, count, start = struct.unpack('<BBHII', reader.region(at + 8, 12, stop))
            config = reader.region(at + 20, 64, stop)
            for index in range(count):
                offset = reader.u32(at + header + 4 * index)
                if offset == NO:
                    continue
                entry = at + start + offset
                size, flags, _ = struct.unpack('<HHI', reader.region(entry, 8, stop))
                values = {}
                if flags & 1:
                    maps = reader.u32(entry + 12)
                    for ordinal in range(maps):
                        position = entry + size + 12 * ordinal
                        map_key = reader.u32(position)
                        _need(map_key not in values, 'Duplicate bag value address')
                        values[map_key] = position + 4
                else:
                    values[None] = entry + size
                key = (0x7f000000 | (type_id << 16) | index, config)
                _need(key not in entries, 'Duplicate entry address')
                entries[key] = {'flags': entry + 2, 'values': values}
        else:
            raise ValueError('Unknown package chunk in address inventory')
        at = stop
    _need(at == package_end, 'Address inventory not fully consumed')
    return specs, entries


def _admit_typed(old, new, rid, map_key):
    if old == new:
        return
    _need(old[0] != 3 and new[0] != 3, 'Changed non-file string/type rejected')
    if old[0] in (29, 30, 31) and new[0] == 28 and old[1] == new[1]:
        return
    if map_key is not None and {old[0], new[0]} == {16, 17} and old[1] == new[1]:
        directions = {0x7f03005c: (16, 17), 0x7f030136: (16, 17),
                      0x7f030309: (17, 16), 0x7f03030b: (16, 17),
                      0x7f030379: (16, 17), 0x7f0303ef: (16, 17),
                      0x7f0303f2: (16, 17), 0x7f0304b6: (16, 17)}
        _need(directions.get(rid) == (old[0], new[0]), 'Unobserved attr DEC/HEX direction rejected')
        return
    _need(rid == 0x7f0300d4 and map_key == 0x01000000
          and old == (16, 65535) and new == (16, 255),
          'Unrecognized typed-value change rejected')


def preserve_old_resources(profile, enhancement_id, stock_arsc, compiled_arsc,
                           registry_bytes, approved_source_assets,
                           compiled_new_files, captured_old_files,
                           capture_record_bytes, approved_capture_sha256):
    """Return new ARSC bytes and exact old-file replacements, never install them.

    Asset maps contain bytes and use int resource IDs / exact ZIP member names.
    approved_capture_sha256 must be supplied from the original caller's already
    admitted independent evidence, never derived from a candidate assertion.
    capture schema: {schemaVersion, stockApkSha256, stockArscSha256, files};
    files maps exact stock member names to {sha256, bytes}.
    Only the caller binds these bytes to the actual APK/unsigned build/root.
    """
    _need(profile in PROFILES and enhancement_id == PROFILES[profile], 'Unsupported profile/identity')
    _need(_sha(stock_arsc) == STOCK_ARSC_SHA256, 'Exact captured old stock required')
    _need(_sha(registry_bytes) == REGISTRY_SHA256, 'Exact received registry required')
    registry_record = _json_unique(registry_bytes)
    fields = ('id', 'name', 'qualifier', 'archivePath', 'sourceSha256')
    rows = registry_record['resources']
    registry = {int(row['id'], 16): row for row in REGISTRY}
    _need(len(rows) == len(registry) == 13
          and [{field: row[field] for field in fields} for row in rows]
          == [{field: row[field] for field in fields} for row in REGISTRY],
          'Registry/source projection differs')
    _need(type(approved_source_assets) is dict and set(approved_source_assets) == set(registry),
          'Exact approved thirteen source bytes required')
    for rid, row in registry.items():
        _need(_sha(approved_source_assets[rid]) == row['sourceSha256'], 'Approved source bytes changed')
    _need(type(approved_capture_sha256) is str and len(approved_capture_sha256) == 64
          and _sha(capture_record_bytes) == approved_capture_sha256,
          'Independently admitted capture pin required')
    capture = _json_unique(capture_record_bytes)
    _need(type(capture) is dict and set(capture) == {'schemaVersion', 'stockApkSha256', 'stockArscSha256', 'files'}
          and type(capture['schemaVersion']) is int and capture['schemaVersion'] == 1
          and capture['stockApkSha256'] == STOCK_APK_SHA256
          and capture['stockArscSha256'] == STOCK_ARSC_SHA256
          and type(capture['files']) is dict, 'Stock file capture schema differs')
    _need(type(captured_old_files) is dict and type(compiled_new_files) is dict, 'Actual member bytes required')
    stock, final = parse_arsc(stock_arsc), parse_arsc(compiled_arsc)
    _need(stock['package'] == final['package'] and stock['typeNames'] == final['typeNames'],
          'Package/type names changed')
    for field in ('names', 'specs'):
        _need(set(stock[field]) <= set(final[field])
              and set(final[field]) - set(stock[field]) == set(registry), 'Only exact thirteen IDs may be added')
    _need(all(final['names'][rid] == name for rid, name in stock['names'].items()), 'Old names changed')
    old_keys, final_keys = set(stock['variants']), set(final['variants'])
    _need(old_keys <= final_keys and {rid for rid, config in final_keys - old_keys} == set(registry),
          'Old configuration missing or unexpected new configuration')
    spec_locations, entry_locations = _locations(compiled_arsc)
    _need(set(spec_locations) == set(final['specs']) and set(entry_locations) == final_keys,
          'Address inventory differs from fixed parser')
    output = bytearray(compiled_arsc)
    touched, patches, replacements, bindings = set(), [], {}, []
    old_to_new, new_to_old = {}, {}

    def patch(offset, before_bytes, after_bytes, reason):
        _need(type(offset) is int and len(before_bytes) == len(after_bytes)
              and compiled_arsc[offset:offset + len(before_bytes)] == before_bytes,
              'Patch preimage/length differs')
        if before_bytes == after_bytes:
            return
        cells = set(range(offset, offset + len(before_bytes)))
        _need(not touched.intersection(cells), 'Overlapping byte patch rejected')
        touched.update(cells)
        output[offset:offset + len(after_bytes)] = after_bytes
        patches.append({'offset': offset, 'beforeHex': before_bytes.hex(),
                        'afterHex': after_bytes.hex(), 'reason': reason})

    def typed_patch(old, new, location, rid, map_key):
        _admit_typed(old, new, rid, map_key)
        if old == new:
            return
        _need(old[0] != 3 and new[0] != 3, 'String pool index patch forbidden')
        patch(location + 3, struct.pack('<B', new[0]), struct.pack('<B', old[0]), 'old-res-value-type')
        patch(location + 4, struct.pack('<I', new[1]), struct.pack('<I', old[1]), 'old-res-value-data')

    for rid, old_flags in stock['specs'].items():
        flags = final['specs'][rid]
        _need(flags in (old_flags, old_flags | PUBLIC_SPEC), 'Unrecognized old spec flag change')
        patch(spec_locations[rid], struct.pack('<I', flags), struct.pack('<I', old_flags), 'old-spec-flags')
    for key in sorted(old_keys):
        rid, config = key
        old, new = stock['variants'][key], final['variants'][key]
        _need(old[0] == new[0] and old[3][0] == new[3][0], 'Old identity/value shape changed')
        permitted = {old[2], old[2] | PUBLIC_ENTRY}
        if old[0][0] == 'attr' and old[2] == 5:
            permitted.add(3)
        _need(new[2] in permitted and (old[2] & 1) == (new[2] & 1), 'Unrecognized old entry flag change')
        location = entry_locations[key]
        patch(location['flags'], struct.pack('<H', new[2]), struct.pack('<H', old[2]), 'old-entry-flags')
        old_file, new_file = _file(old), _file(new)
        if old_file is not None or new_file is not None:
            _need(old_file is not None and new_file is not None, 'File locator/type missing')
            _need(old_to_new.get(old_file, new_file) == new_file
                  and new_to_old.get(new_file, old_file) == old_file, 'Non-bijective compiled member mapping')
            old_to_new[old_file], new_to_old[new_file] = new_file, old_file
            _need(old_file in captured_old_files and old_file in capture['files'], 'Missing admitted stock file bytes')
            fact = capture['files'][old_file]
            payload = captured_old_files[old_file]
            _need(type(fact) is dict and set(fact) == {'sha256', 'bytes'}
                  and type(fact['bytes']) is int and type(payload) is bytes
                  and len(payload) == fact['bytes'] and _sha(payload) == fact['sha256'],
                  'Actual captured stock file bytes differ')
            _need(new_file not in replacements or replacements[new_file] == payload, 'Conflicting replacement payload')
            replacements[new_file] = payload
            bindings.append({'id': '0x%08x' % rid, 'configHex': config.hex(),
                             'stockMember': old_file, 'compiledMember': new_file,
                             'stockPayloadSha256': fact['sha256'], 'bytes': fact['bytes']})
            continue
        ov, nv = old[3], new[3]
        if ov[0] == 'scalar':
            _need(set(location['values']) == {None}, 'Unexpected scalar addresses')
            typed_patch(ov[1], nv[1], location['values'][None], rid, None)
        else:
            _need(ov[1] == nv[1] and tuple(x[0] for x in ov[2]) == tuple(x[0] for x in nv[2]),
                  'Bag parent/keys/order changed')
            _need(set(location['values']) == {x[0] for x in nv[2]}, 'Bag address keys differ')
            for (map_key, old_value), (_, new_value) in zip(ov[2], nv[2]):
                typed_patch(old_value, new_value, location['values'][map_key], rid, map_key)
    _need(set(captured_old_files) == set(capture['files']) == set(old_to_new), 'Extra/missing stock capture members')
    final_names = {kind + '/' + name: rid for rid, (kind, name) in final['names'].items()}
    new_member_paths = set()
    for rid, row in sorted(registry.items()):
        entries = [(config, value) for (resource_id, config), value in final['variants'].items() if resource_id == rid]
        _need(len(entries) == 1 and final['names'][rid] == ('drawable', row['name']), 'New resource identity/config count differs')
        config, value = entries[0]
        _config_for_qualifier(config, row['qualifier'])
        _need(value[1] == PUBLIC_SPEC and value[2] == PUBLIC_ENTRY
              and value[3][0] == 'scalar' and value[3][1][0] == 3, 'New public flags/value differs')
        member = _file(value)
        suffix = '.xml' if row['archivePath'].endswith('.xml') else '.png'
        _need(member == 'res/' + row['qualifier'] + '/' + row['name'] + suffix
              and member not in new_member_paths and member not in replacements
              and member in compiled_new_files, 'New compiled member coordinate differs')
        new_member_paths.add(member)
        actual = compiled_new_files[member]
        source = approved_source_assets[rid]
        if suffix == '.png':
            _need(type(actual) is bytes and actual == source, 'Approved new PNG bytes differ')
        else:
            _need(parse_axml(actual) == _source_vector(source, final_names), 'Approved new XML semantics differ')
    _need(set(compiled_new_files) == new_member_paths, 'Extra/missing new compiled member evidence')
    restored_bytes = bytes(output)
    restored = parse_arsc(restored_bytes)
    _need(restored['package'] == final['package'] and restored['typeNames'] == final['typeNames']
          and restored['names'] == final['names'] and set(restored['variants']) == final_keys,
          'Reparse identity/config changed')
    for rid in final['specs']:
        _need(restored['specs'][rid] == (stock['specs'][rid] if rid in stock['specs'] else final['specs'][rid]),
              'Reparse spec restoration differs')
    for key in old_keys:
        original, actual = stock['variants'][key], restored['variants'][key]
        _need(actual[:3] == original[:3], 'Reparse old identity/spec/entry flags differ')
        path = _file(original)
        if path is not None:
            _need(_file(actual) == old_to_new[path] and actual[3] == final['variants'][key][3],
                  'Reparse bound file locator changed')
        else:
            _need(actual[3] == original[3], 'Reparse old typed values differ')
    for key in final_keys - old_keys:
        _need(restored['variants'][key] == final['variants'][key], 'New resource bytes/semantics changed')
        loc = entry_locations[key]
        _need(not any(offset in touched for offset in range(loc['flags'] - 2, loc['flags'] + 6)),
              'New entry bytes touched')
        for position in loc['values'].values():
            _need(not any(offset in touched for offset in range(position, position + 8)), 'New value bytes touched')
        position = spec_locations[key[0]]
        _need(not any(offset in touched for offset in range(position, position + 4)), 'New spec bytes touched')
    _need(len(restored_bytes) == len(compiled_arsc), 'Binary length changed')
    return {'arscBytes': restored_bytes, 'oldFileReplacements': replacements,
            'fileBindings': bindings, 'bytePatches': patches,
            'observation': {'profile': profile, 'enhancementId': enhancement_id,
                            'stockArscSha256': STOCK_ARSC_SHA256,
                            'compiledArscSha256': _sha(compiled_arsc),
                            'preservedArscSha256': _sha(restored_bytes),
                            'captureSha256': approved_capture_sha256,
                            'oldVariantsPreservedExceptBoundFileLocator': len(old_keys),
                            'newResourceIds': tuple(sorted(registry)),
                            'newResourcesUnchanged': True, 'manifestHandledHere': False,
                            'actualAPKAuthorityVerifiedHere': False,
                            'finalSameArtifactVerificationStillRequired': True}}
