"""Bounded stock30814 binary resource semantics; candidate, not installed.

Original ARSC/AXML bytes only. No file access, ZIP enumeration, subprocess,
build, signing, dynamic import or source-selected exception. All unknown binary
forms reject. APK/source/authority binding remains the original caller's job.
AOSP ResourceTypes.h is the format reference; this is original bounded code.
"""
import hashlib
import json
import struct
import xml.etree.ElementTree as ET

NO = 0xffffffff
ANDROID = 'http://schemas.android.com/apk/res/android'
PACKAGE = 'com.hozonauto.multiwindow'
MAX_BYTES = 32 * 1024 * 1024
# Filled below from the already received shared13 source mapping, as source
# literals. A caller cannot add resources or replace expected hashes.
REGISTRY = tuple(json.loads(r'''[{"id":"0x7f070a94","name":"ss_acc_on","type":"drawable","qualifier":"drawable","archivePath":"res/drawable/ss_acc_on.png","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-ss_acc_on.png","sourceSha256":"2355330ab563ecba283825784c4689f242b088cd26b73d78575bd18f4ce882c4","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-buttons-CHANGES.json","sha256":"54f0680727e12a7011046a6eb806f57e04758d5ebfb1568799191a05fe5f8734"}},{"id":"0x7f070a95","name":"ss_acc_off","type":"drawable","qualifier":"drawable","archivePath":"res/drawable/ss_acc_off.png","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-ss_acc_off.png","sourceSha256":"c1efe0b175b1176e9d63c22c220fb8438517d90e6c691a3110ef5e32f3331155","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-buttons-CHANGES.json","sha256":"54f0680727e12a7011046a6eb806f57e04758d5ebfb1568799191a05fe5f8734"}},{"id":"0x7f070a96","name":"adas_icon_nnp_nca_active","type":"drawable","qualifier":"drawable-mdpi","archivePath":"res/drawable-mdpi/adas_icon_nnp_nca_active.xml","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-adas_icon_nnp_nca_active.xml","sourceSha256":"7d0219a74371558b86f70cb90b8de50502ce262c1c36a994ae2051a7a82d2fd4","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-buttons-CHANGES.json","sha256":"54f0680727e12a7011046a6eb806f57e04758d5ebfb1568799191a05fe5f8734"}},{"id":"0x7f070a97","name":"adas_icon_nnp_noa_active","type":"drawable","qualifier":"drawable-mdpi","archivePath":"res/drawable-mdpi/adas_icon_nnp_noa_active.xml","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-adas_icon_nnp_noa_active.xml","sourceSha256":"2c5a498dfad4435551b1909c3459505af2e4e96e5f070d3d3af2cbdc45214abc","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-buttons-CHANGES.json","sha256":"54f0680727e12a7011046a6eb806f57e04758d5ebfb1568799191a05fe5f8734"}},{"id":"0x7f070a98","name":"adas_icon_nnp_mmp_active","type":"drawable","qualifier":"drawable","archivePath":"res/drawable/adas_icon_nnp_mmp_active.xml","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-adas_icon_nnp_mmp_active.xml","sourceSha256":"114656d08aa43b7725fc74b4e9d8faf615c2d631f817cdaedfb00ce8aed78f40","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-buttons-CHANGES.json","sha256":"54f0680727e12a7011046a6eb806f57e04758d5ebfb1568799191a05fe5f8734"}},{"id":"0x7f070a99","name":"lcc_band_on","type":"drawable","qualifier":"drawable-mdpi","archivePath":"res/drawable-mdpi/lcc_band_on.png","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-lcc_band_on.png","sourceSha256":"88b2a6016d381ab720b7932e3425dd6747b1e456a333c317d8b0dde2f63c9789","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-buttons-CHANGES.json","sha256":"54f0680727e12a7011046a6eb806f57e04758d5ebfb1568799191a05fe5f8734"}},{"id":"0x7f070a9a","name":"lcc_band_off","type":"drawable","qualifier":"drawable-mdpi","archivePath":"res/drawable-mdpi/lcc_band_off.png","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-lcc_band_off.png","sourceSha256":"f88701303a0a74c7d3321389de55a1a5deb50dbcd822083759866a8d45a1d9d5","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-buttons-CHANGES.json","sha256":"54f0680727e12a7011046a6eb806f57e04758d5ebfb1568799191a05fe5f8734"}},{"id":"0x7f070a9b","name":"adas_icon_nnp_nca_standby","type":"drawable","qualifier":"drawable-mdpi","archivePath":"res/drawable-mdpi/adas_icon_nnp_nca_standby.xml","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-adas_icon_nnp_nca_standby.xml","sourceSha256":"676bd8eb1cf35efaec8a21e5c53fed7875b6a33ca8e77742a1b6aac7194bb53f","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-modes-RECEIPT.json","sha256":"9a62e4aebefa974f2ca914133331438c9fa6b63745c5987868fd0282b19c9de3"}},{"id":"0x7f070a9c","name":"adas_icon_nnp_nca_suspend","type":"drawable","qualifier":"drawable-mdpi","archivePath":"res/drawable-mdpi/adas_icon_nnp_nca_suspend.xml","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-adas_icon_nnp_nca_suspend.xml","sourceSha256":"357676bec38da7149bed8c9f8f4400cf80aeb55d8d45c84fd39bbc04470ad5bb","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-modes-RECEIPT.json","sha256":"9a62e4aebefa974f2ca914133331438c9fa6b63745c5987868fd0282b19c9de3"}},{"id":"0x7f070a9d","name":"adas_icon_nnp_noa_standby","type":"drawable","qualifier":"drawable-mdpi","archivePath":"res/drawable-mdpi/adas_icon_nnp_noa_standby.xml","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-adas_icon_nnp_noa_standby.xml","sourceSha256":"845a29f65b419f6b1fc4c67df4b730f2480efa9be80416bc546777cabad5af19","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-modes-RECEIPT.json","sha256":"9a62e4aebefa974f2ca914133331438c9fa6b63745c5987868fd0282b19c9de3"}},{"id":"0x7f070a9e","name":"adas_icon_nnp_noa_suspend","type":"drawable","qualifier":"drawable-mdpi","archivePath":"res/drawable-mdpi/adas_icon_nnp_noa_suspend.xml","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-adas_icon_nnp_noa_suspend.xml","sourceSha256":"51883eecbd69c4c443601a40410b1956ca830603300ffadac7a4d0c78ad63907","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-modes-RECEIPT.json","sha256":"9a62e4aebefa974f2ca914133331438c9fa6b63745c5987868fd0282b19c9de3"}},{"id":"0x7f070a9f","name":"adas_icon_nnp_mmp_standby","type":"drawable","qualifier":"drawable","archivePath":"res/drawable/adas_icon_nnp_mmp_standby.xml","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-adas_icon_nnp_mmp_standby.xml","sourceSha256":"c030213ac824628bb606091d1ccd7ed62b487e550229ca941f0d273f6fd06f86","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-modes-RECEIPT.json","sha256":"9a62e4aebefa974f2ca914133331438c9fa6b63745c5987868fd0282b19c9de3"}},{"id":"0x7f070aa0","name":"adas_icon_nnp_mmp_suspend","type":"drawable","qualifier":"drawable","archivePath":"res/drawable/adas_icon_nnp_mmp_suspend.xml","source":"E:\\muwindown\\.work\\version-portability\\sr\\next-adas_icon_nnp_mmp_suspend.xml","sourceSha256":"128a496c01d526d4a26456b06ce0111952e5c8821555f7e1330a9d3927dc8e60","sourceReceipt":{"path":"E:/muwindown/.work/version-portability/sr/next-modes-RECEIPT.json","sha256":"9a62e4aebefa974f2ca914133331438c9fa6b63745c5987868fd0282b19c9de3"}}]'''))
ATTR = {'height': (0x01010155, 1), 'width': (0x01010159, 1),
        'viewportWidth': (0x01010402, 4), 'viewportHeight': (0x01010403, 4),
        'fillColor': (0x01010404, 1), 'pathData': (0x01010405, 3),
        'fillType': (0x0101051e, 16)}


def need(ok, message):
    if not ok:
        raise ValueError(message)


class Binary:
    def __init__(self, data):
        need(type(data) is bytes and 8 <= len(data) <= MAX_BYTES, 'Binary size/type')
        self.data = data

    def region(self, offset, size, end=None):
        limit = len(self.data) if end is None else end
        need(type(offset) is int and type(size) is int and 0 <= offset <= limit
             and 0 <= size <= limit - offset <= len(self.data), 'Binary range')
        return self.data[offset:offset + size]

    def u16(self, offset):
        return struct.unpack('<H', self.region(offset, 2))[0]

    def u32(self, offset):
        return struct.unpack('<I', self.region(offset, 4))[0]

    def chunk(self, offset, end):
        self.region(offset, 8, end)
        kind, header, size = struct.unpack('<HHI', self.data[offset:offset + 8])
        need(offset % 4 == 0 and header >= 8 and header % 4 == 0
             and size >= header and size % 4 == 0 and size <= end - offset, 'Chunk bounds/alignment')
        return kind, header, offset + size


def _zero(reader, start, end):
    need(not any(reader.region(start, end - start)), 'Nonzero unsupported padding')


def _text16(data):
    return data.decode('utf-16-le', errors='strict')


def _pool(reader, start, end):
    kind, header, stop = reader.chunk(start, end)
    need(kind == 1 and header == 28, 'Unsupported string-pool header')
    count, style_count, flags, strings_start, styles_start = struct.unpack('<IIIII', reader.region(start + 8, 20))
    need(count <= 200000 and style_count <= count and flags & ~0x101 == 0, 'String-pool count/flags')
    offsets_end = 28 + 4 * (count + style_count)
    need(offsets_end <= strings_start <= stop - start and strings_start % 4 == 0, 'String-pool offsets')
    need((style_count == 0 and styles_start == 0) or
         (style_count > 0 and strings_start <= styles_start < stop - start and styles_start % 4 == 0), 'Style-pool offsets')
    _zero(reader, start + offsets_end, start + strings_start)
    string_end = start + styles_start if style_count else stop
    strings, intervals = [], set()
    decoded_units = 0

    def length8(at):
        first = reader.region(at, 1, string_end)[0]
        if first & 0x80:
            second = reader.region(at + 1, 1, string_end)[0]
            number = ((first & 0x7f) << 8) | second
            need(number > 0x7f, 'Nonminimal UTF8 length')
            return number, at + 2
        return first, at + 1

    def length16(at):
        first = struct.unpack('<H', reader.region(at, 2, string_end))[0]
        if first & 0x8000:
            second = struct.unpack('<H', reader.region(at + 2, 2, string_end))[0]
            number = ((first & 0x7fff) << 16) | second
            need(number > 0x7fff, 'Nonminimal UTF16 length')
            return number, at + 4
        return first, at + 2

    for index in range(count):
        offset = reader.u32(start + 28 + 4 * index)
        at = start + strings_start + offset
        begin = at
        need(at < string_end, 'String offset out of bounds')
        if flags & 0x100:
            units, at = length8(at)
            length, at = length8(at)
            raw = reader.region(at, length, string_end)
            text = raw.decode('utf-8', errors='strict')
            need(len(text.encode('utf-16-le')) // 2 == units and reader.region(at + length, 1, string_end) == b'\0', 'UTF8 length/terminator')
            finish = at + length + 1
        else:
            units, at = length16(at)
            raw = reader.region(at, units * 2, string_end)
            text = _text16(raw)
            need(reader.region(at + units * 2, 2, string_end) == b'\0\0', 'UTF16 terminator')
            finish = at + units * 2 + 2
        decoded_units += len(text.encode('utf-16-le')) // 2
        need(len(text) <= 262144 and decoded_units <= 16 * 1024 * 1024, 'Decoded string budget')
        strings.append(text)
        intervals.add((begin, finish))
    # Shared exact string offsets are legal; partial overlap or hidden payload is
    # not in the supported domain. Alignment tail must be zero.
    cursor = start + strings_start
    for begin, finish in sorted(intervals):
        need(begin == cursor, 'String-pool overlap/gap/alias into another string')
        cursor = finish
    need(string_end - cursor <= 3, 'String-pool trailing payload')
    _zero(reader, cursor, string_end)
    spans, style_ranges = [()] * count, set()
    if style_count:
        span_budget = 0
        for index in range(style_count):
            offset = reader.u32(start + 28 + 4 * count + 4 * index)
            if offset == NO:
                continue
            at = start + styles_start + offset
            begin = at
            rows = []
            while True:
                need(len(rows) <= 65536, 'Style-span budget')
                name = reader.u32(at)
                if name == NO:
                    at += 4
                    break
                name, first, last = struct.unpack('<III', reader.region(at, 12, stop))
                at += 12
                need(name < count and first <= last < len(strings[index].encode('utf-16-le')) // 2, 'Style span name/range')
                span_budget += 1
                need(span_budget <= 1000000, 'Total style-span budget')
                rows.append((strings[name], first, last))
            spans[index] = tuple(rows)
            style_ranges.add((begin, at))
        cursor = start + styles_start
        for begin, finish in sorted(style_ranges):
            need(begin == cursor, 'Style range overlap/gap')
            cursor = finish
        # AAPT emits extra END sentinels as alignment/storage tail. Exact END
        # words are the only permitted tail, not arbitrary skipped bytes.
        tail = reader.region(cursor, stop - cursor)
        need(len(tail) % 4 == 0 and all(word == NO for word in struct.unpack('<' + 'I' * (len(tail) // 4), tail)), 'Style tail differs')
    if flags & 1:
        need(strings == sorted(strings, key=lambda text: text.encode('utf-16-be')), 'SORTED pool flag differs')
    return {'strings': tuple(strings), 'styles': tuple(spans), 'stop': stop}


def _s(pool, index, optional=False):
    if optional and index == NO:
        return None
    need(0 <= index < len(pool['strings']), 'String reference out of bounds')
    return (pool['strings'][index], pool['styles'][index])


def _plain(pool, index):
    text, styles = _s(pool, index)
    need(not styles, 'Styled identifier unsupported')
    return text


def _value(reader, at, end, strings):
    size, reserved, kind, data = struct.unpack('<HBBI', reader.region(at, 8, end))
    need(size == 8 and reserved == 0, 'Res_value header differs')
    need(kind in (0, 1, 2, 3, 4, 5, 6, 16, 17, 18, 28, 29, 30, 31), 'Unsupported raw value type')
    if kind == 3:
        return (kind, _s(strings, data))
    return (kind, data)


def parse_arsc(data):
    reader = Binary(data)
    kind, header, end = reader.chunk(0, len(data))
    need(kind == 2 and header == 12 and end == len(data) and reader.u32(8) == 1, 'ARSC root differs')
    global_pool = _pool(reader, 12, end)
    package_start = global_pool['stop']
    kind, header, package_end = reader.chunk(package_start, end)
    need(kind == 0x200 and header == 288 and package_end == end, 'Unsupported package structure')
    need(reader.u32(package_start + 8) == 0x7f, 'Package ID differs')
    raw_name = reader.region(package_start + 12, 256)
    units = struct.unpack('<128H', raw_name)
    need(0 in units, 'Unterminated package name')
    zero = units.index(0)
    need(not any(units[zero:]), 'Package name tail')
    need(_text16(raw_name[:zero * 2]) == PACKAGE, 'Package name differs')
    type_offset, last_public_type, key_offset, last_public_key, id_offset = struct.unpack('<IIIII', reader.region(package_start + 268, 20))
    need(id_offset == 0 and last_public_type == 0 and last_public_key == 0, 'Unsupported public-index/type-ID offset metadata')
    need(type_offset == header, 'Package type pool offset differs')
    types = _pool(reader, package_start + type_offset, package_end)
    need(key_offset == types['stop'] - package_start, 'Package key pool offset differs')
    keys = _pool(reader, package_start + key_offset, package_end)
    need(not any(types['styles']) and not any(keys['styles']), 'Styled type/key identifiers')
    type_names = types['strings']
    need(len(type_names) <= 255 and len(type_names) == len(set(type_names)), 'Type-name pool differs')
    specs, variants, names, type_ids = {}, {}, {}, set()
    declared_type_counts, actual_type_counts = {}, {}
    at = keys['stop']
    current = None
    while at < package_end:
        kind, chunk_header, stop = reader.chunk(at, package_end)
        if kind == 0x202:
            need(chunk_header == 16, 'Type-spec header')
            type_id, reserved, types_count, count = struct.unpack('<BBHI', reader.region(at + 8, 8))
            need(0 < type_id <= len(type_names) and type_id not in type_ids and reserved == 0
                 and 0 < count <= 65536 and stop - at == 16 + 4 * count, 'Type-spec identity/count')
            need(len(specs) + count <= 200000, 'Type-spec allocation budget')
            type_ids.add(type_id)
            declared_type_counts[type_id] = types_count
            actual_type_counts[type_id] = 0
            current = (type_id, count)
            for index in range(count):
                rid = (0x7f << 24) | (type_id << 16) | index
                specs[rid] = reader.u32(at + 16 + 4 * index)
        elif kind == 0x201:
            need(current is not None and chunk_header == 84, 'Unsupported type header/config size')
            type_id, flags, reserved, count, entries_start = struct.unpack('<BBHII', reader.region(at + 8, 12))
            need(flags == 0 and reserved == 0 and current == (type_id, count), 'Unsupported sparse/offset16 type/count/order')
            actual_type_counts[type_id] += 1
            config = reader.region(at + 20, 64, stop)
            need(struct.unpack('<I', config[:4])[0] == 64, 'Unsupported configuration version')
            need(entries_start == chunk_header + 4 * count and entries_start <= stop - at, 'Type offset table differs')
            occupied, seen = [], set()
            for index in range(count):
                offset = reader.u32(at + chunk_header + 4 * index)
                if offset == NO:
                    continue
                need(offset % 4 == 0, 'Entry offset alignment')
                entry = at + entries_start + offset
                need(at + entries_start <= entry and entry + 8 <= stop, 'Entry offset bounds')
                size, entry_flags, key_index = struct.unpack('<HHI', reader.region(entry, 8, stop))
                need(entry_flags & ~7 == 0, 'Compact/unsupported entry flags')
                name = _plain(keys, key_index)
                need(name and '/' not in name and ':' not in name, 'Malformed key name')
                rid = (0x7f << 24) | (type_id << 16) | index
                identity = (type_names[type_id - 1], name)
                need(rid not in names or names[rid] == identity, 'Resource name changes across configs')
                names[rid] = identity
                if entry_flags & 1:
                    need(size == 16, 'Complex entry size')
                    parent, maps = struct.unpack('<II', reader.region(entry + 8, 8, stop))
                    need(maps <= 65536, 'Bag size budget')
                    reader.region(entry + size, 12 * maps, stop)
                    items, map_keys = [], set()
                    for item in range(maps):
                        position = entry + size + 12 * item
                        key = reader.u32(position)
                        need(key not in map_keys, 'Duplicate bag key')
                        map_keys.add(key)
                        items.append((key, _value(reader, position + 4, stop, global_pool)))
                    value = ('bag', parent, tuple(items))
                    finish = entry + size + 12 * maps
                else:
                    need(size == 8, 'Simple entry size')
                    value = ('scalar', _value(reader, entry + size, stop, global_pool))
                    finish = entry + size + 8
                key = (rid, config)
                need(key not in variants, 'Duplicate resource/configuration')
                need(len(variants) < 500000, 'Resource variant budget')
                variants[key] = (identity, specs[rid], entry_flags, value)
                occupied.append((entry, finish))
                seen.add(rid)
            need(seen, 'Empty unsupported type/configuration')
            cursor = at + entries_start
            for begin, finish in sorted(occupied):
                need(begin == cursor, 'Entry overlap/gap/shared offset unsupported')
                cursor = finish
            need(cursor == stop, 'Type entry bytes not fully consumed')
        else:
            raise ValueError(f'Unknown ARSC package chunk 0x{kind:04x}')
        at = stop
    need(all(declared == 0 or declared == actual_type_counts[type_id]
             for type_id, declared in declared_type_counts.items()), 'Type-spec typesCount differs')
    need(variants and len(set(names.values())) == len(names), 'Missing/duplicate resource identities')
    # Specs for unallocated holes remain preserved separately, including flags.
    return {'package': PACKAGE, 'typeNames': tuple(type_names), 'specs': specs,
            'names': names, 'variants': variants, 'fullyConsumed': True}


def parse_axml(data):
    reader = Binary(data)
    kind, header, end = reader.chunk(0, len(data))
    need(kind == 3 and header == 8 and end == len(data), 'AXML root differs')
    pool = _pool(reader, 8, end)
    at = pool['stop']
    kind, header, stop = reader.chunk(at, end)
    need(kind == 0x180 and header == 8, 'AXML resource map required')
    resource_ids = struct.unpack('<' + 'I' * ((stop - at - 8) // 4), reader.region(at + 8, stop - at - 8))
    need(len(resource_ids) <= len(pool['strings']), 'Resource map out of bounds')
    at = stop
    namespaces, stack, roots = [], [], []
    root_closed = False
    node_budget = 0
    while at < end:
        kind, header, stop = reader.chunk(at, end)
        node_budget += 1
        need(node_budget <= 65536, 'AXML node budget')
        need(header == 16 and stop - at >= 24, 'Unsupported AXML node header')
        line, comment = struct.unpack('<II', reader.region(at + 8, 8))
        need(comment == NO and 0 < line <= 1000000, 'AXML comment/source line unsupported')
        if kind in (0x100, 0x101):
            need(stop - at == 24, 'Namespace node size')
            prefix, uri = struct.unpack('<II', reader.region(at + 16, 8))
            pair = (_s(pool, prefix), _s(pool, uri))
            need(pair[0][1] == pair[1][1] == (), 'Styled namespace unsupported')
            if kind == 0x100:
                need(not stack and not roots and not namespaces and pair == (('android', ()), (ANDROID, ())), 'Limited namespace declaration differs')
                namespaces.append(pair)
            else:
                need(root_closed and not stack and namespaces and namespaces[-1] == pair, 'Namespace scope mismatch')
                namespaces.pop()
        elif kind == 0x102:
            need(namespaces and not root_closed and len(stack) < 64, 'Element outside namespace/root or depth budget')
            ns, name, attr_start, attr_size, attr_count, id_index, class_index, style_index = struct.unpack('<IIHHHHHH', reader.region(at + 16, 20, stop))
            need(attr_start == 20 and attr_size == 20 and attr_count <= 1024 and id_index == class_index == style_index == 0
                 and stop - at == 16 + attr_start + attr_size * attr_count, 'Unsupported attribute layout/index')
            uri = _s(pool, ns, True)
            uri = ('', ()) if uri is None else uri
            element_name = _s(pool, name)
            need(uri[1] == element_name[1] == (), 'Styled element identifier')
            node = {'name': (uri[0], element_name[0]), 'attributes': {}, 'children': []}
            for index in range(attr_count):
                position = at + 16 + attr_start + index * attr_size
                ans, aname, raw = struct.unpack('<III', reader.region(position, 12, stop))
                auri = _s(pool, ans, True)
                auri = ('', ()) if auri is None else auri
                attribute_name = _s(pool, aname)
                need(auri[1] == attribute_name[1] == (), 'Styled attribute identifier')
                rid = resource_ids[aname] if aname < len(resource_ids) else 0
                key = (auri[0], attribute_name[0])
                need(key not in node['attributes'], 'Duplicate XML namespace/name attribute')
                raw_value = _s(pool, raw, True)
                typed = _value(reader, position + 12, stop, pool)
                node['attributes'][key] = (rid, typed, raw_value)
            if stack:
                stack[-1]['children'].append(node)
            else:
                need(not roots, 'Multiple AXML roots')
                roots.append(node)
            need(len(roots) + sum(1 for _ in stack) <= 65, 'AXML depth budget')
            stack.append(node)
        elif kind == 0x103:
            need(stop - at == 24 and stack, 'Unmatched AXML end element')
            ns, name = struct.unpack('<II', reader.region(at + 16, 8))
            uri = _s(pool, ns, True)
            uri = ('', ()) if uri is None else uri
            actual = (uri[0], _plain(pool, name))
            need(uri[1] == () and stack[-1]['name'] == actual, 'AXML end identity mismatch')
            stack.pop()
            root_closed = not stack
        elif kind == 0x104:
            need(stop - at == 28 and stack, 'CDATA size/owner')
            text_index = reader.u32(at + 16)
            stack[-1]['children'].append(('text', _s(pool, text_index), _value(reader, at + 20, stop, pool)))
        else:
            raise ValueError(f'Unknown AXML chunk 0x{kind:04x}')
        at = stop
    need(root_closed and len(roots) == 1 and not stack and not namespaces, 'AXML incomplete nesting')

    def canonical(node):
        if isinstance(node, tuple):
            return node
        attrs = tuple((key, *value) for key, value in sorted(node['attributes'].items()))
        return ('element', node['name'], attrs, tuple(canonical(child) for child in node['children']))
    return canonical(roots[0])


def _source_vector(data, names):
    need(type(data) is bytes and len(data) <= 1024 * 1024 and b'<!' not in data, 'Unsupported source XML declaration/entity/comment')
    text = data.decode('utf-8', errors='strict')
    need('xmlns:android="' + ANDROID + '"' in text, 'Source namespace differs')
    root = ET.fromstring(text)
    need(root.tag == 'vector', 'Source vector root differs')

    source_nodes = [0]
    def canonical(node, depth=0):
        source_nodes[0] += 1
        need(depth <= 64 and source_nodes[0] <= 4096, 'Source XML node/depth budget')
        need(node.tag in ('vector', 'group', 'clip-path', 'path') and not (node.text or '').strip() and not (node.tail or '').strip(), 'Unsupported source element/text')
        attributes = []
        for key, raw in node.attrib.items():
            prefix = '{' + ANDROID + '}'
            need(key.startswith(prefix) and key[len(prefix):] in ATTR, 'Unsupported source attribute')
            name = key[len(prefix):]
            rid, expected_type = ATTR[name]
            if expected_type == 1:
                need(raw.startswith('@') and raw[1:] in names, 'Unresolved exact source resource reference')
                typed, raw_value = (1, names[raw[1:]]), None
            elif expected_type == 4:
                number = float(raw)
                packed = struct.pack('<f', number)
                bits = struct.unpack('<I', packed)[0]
                need(bits & 0x7f800000 != 0x7f800000, 'Nonfinite source float')
                typed, raw_value = (4, bits), None
            elif expected_type == 16:
                need(raw in ('nonZero', 'evenOdd'), 'Unknown source fillType')
                typed, raw_value = (16, {'nonZero': 0, 'evenOdd': 1}[raw]), None
            else:
                typed, raw_value = (3, (raw, ())), (raw, ())
            attributes.append(((ANDROID, name), rid, typed, raw_value))
        return ('element', ('', node.tag), tuple(sorted(attributes)), tuple(canonical(child, depth + 1) for child in node))
    return canonical(root)


def _config_for_qualifier(config, qualifier):
    # Actual stock mdpi archive key has -v4 but its config sdkVersion is zero.
    # Compare density bytes, not filename suffix. Other OEM config bytes are exact.
    expected = bytearray(64)
    struct.pack_into('<I', expected, 0, 64)
    if qualifier == 'drawable-mdpi':
        struct.pack_into('<H', expected, 14, 160)
    need(config == bytes(expected), 'Added resource qualifier/config differs')


def verify_resource_semantics(stock_data, final_data, source_assets, final_assets):
    """Pure same-byte comparison; source pins/actual build handoff required upstream.

    source_assets: exact dict resourceID->approved source bytes.
    final_assets: exact dict compiled resource archive path->member bytes.
    This function never selects a path/reader/parser or an allowlist from JSON.
    """
    stock = parse_arsc(stock_data)
    final = parse_arsc(final_data)
    need(stock['package'] == final['package'] and stock['typeNames'] == final['typeNames'], 'Package/type vocabulary changed')
    registry = {int(row['id'], 16): row for row in REGISTRY}
    need(len(registry) == 13 and set(source_assets) == set(registry), 'Exact thirteen source bytes required')
    need(set(final['names']) - set(stock['names']) == set(registry)
         and set(stock['names']) <= set(final['names']), 'Resource ID delta exceeds approved thirteen')
    need(set(final['specs']) - set(stock['specs']) == set(registry)
         and set(stock['specs']) <= set(final['specs']), 'Resource spec allocation delta differs')
    for rid, flags in stock['specs'].items():
        need(final['specs'][rid] == flags, f'Stock type-spec flags changed {rid:08x}')
    for rid, name in stock['names'].items():
        need(final['names'][rid] == name, f'Stock resource name changed {rid:08x}')
    old_keys, new_keys = set(stock['variants']), set(final['variants'])
    need(old_keys <= new_keys and {rid for rid, config in new_keys - old_keys} == set(registry), 'Resource/config additions/removals differ')
    for key, value in stock['variants'].items():
        need(final['variants'][key] == value, f'Stock raw typed semantics changed {key[0]:08x}')
    names = {kind + '/' + name: rid for rid, (kind, name) in final['names'].items()}
    asset_paths, canonical_added = set(), []
    for rid, row in sorted(registry.items()):
        source = source_assets[rid]
        need(type(source) is bytes and hashlib.sha256(source).hexdigest() == row['sourceSha256'], 'Approved resource source bytes changed')
        entries = [(config, value) for (resource_id, config), value in final['variants'].items() if resource_id == rid]
        need(len(entries) == 1 and final['names'][rid] == ('drawable', row['name']), 'Added resource name/type/config variants differ')
        config, value = entries[0]
        _config_for_qualifier(config, row['qualifier'])
        identity, flags, entry_flags, typed = value
        need(flags == 0 and entry_flags == 0 and typed[0] == 'scalar' and typed[1][0] == 3, 'Added resource flags/value type differ')
        path, styles = typed[1][1]
        need(not styles, 'Styled file path unsupported')
        suffix = '.xml' if row['archivePath'].endswith('.xml') else '.png'
        # Paths come from actual compiled table. The demonstrated mdpi-v4
        # spelling is permitted only for the exact mdpi source configuration.
        allowed_directory = 'drawable-mdpi-v4' if row['qualifier'] == 'drawable-mdpi' else 'drawable'
        need(path == 'res/' + allowed_directory + '/' + row['name'] + suffix
             and path not in asset_paths and path in final_assets, 'Compiled resource path differs')
        asset_paths.add(path)
        actual = final_assets[path]
        if suffix == '.png':
            need(actual == source, 'Approved PNG payload differs')
        else:
            need(parse_axml(actual) == _source_vector(source, names), 'Compiled XML semantics differ from approved source')
        canonical_added.append((rid, path))
    need(set(final_assets) == asset_paths, 'Extra or missing compiled asset evidence')
    return {'existingResourceVariantsPreserved': len(old_keys), 'addedResourceIds': tuple(sorted(registry)),
            'addedResources': tuple(canonical_added), 'rawTypedValuesCompared': True,
            'stringStylesCompared': True, 'archiveVerificationStillRequired': True,
            'actualBuildAuthorityVerifiedHere': False}