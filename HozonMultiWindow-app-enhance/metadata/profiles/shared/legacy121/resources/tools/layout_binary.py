"""Bounded AXML admission for the single old-music layout, including XML identity."""
import struct

ANDROID = 'http://schemas.android.com/apk/res/android'
APP = 'http://schemas.android.com/apk/res-auto'
NONE = 0xffffffff
# Framework attr names actually present in the input layout. Numeric IDs from
# SDK android-36.1/data/res/values/public-final.xml, SHA256
# 5e4cf63fe1865562d26db2a289a444126e12b9b2e6577c8f139a8b04c755dbea.
FRAMEWORK_ATTRS = {
    'background': 0x010100d4, 'contentDescription': 0x01010273,
    'ellipsize': 0x010100ab, 'gravity': 0x010100af, 'id': 0x010100d0,
    'layout_above': 0x01010184, 'layout_alignParentBottom': 0x0101018e,
    'layout_alignParentEnd': 0x010103bc, 'layout_height': 0x010100f5,
    'layout_marginBottom': 0x010100fa, 'layout_marginLeft': 0x010100f7,
    'layout_marginStart': 0x010103b5, 'layout_marginTop': 0x010100f8,
    'layout_weight': 0x01010181, 'layout_width': 0x010100f4,
    'max': 0x01010136, 'orientation': 0x010100c4, 'paddingEnd': 0x010103b4,
    'paddingHorizontal': 0x0101053d, 'paddingStart': 0x010103b3,
    'paddingTop': 0x010100d7, 'paddingVertical': 0x0101053e,
    'progress': 0x01010137, 'progressDrawable': 0x0101013c,
    'singleLine': 0x0101015d, 'splitTrack': 0x0101044c,
    'text': 0x0101014f, 'textColor': 0x01010098, 'textSize': 0x01010095,
    'thumb': 0x01010142, 'thumbOffset': 0x01010143, 'visibility': 0x010100dc,
}


def validate_layout(payload, original_ids):
    def need(value, message):
        if not value:
            raise ValueError(message)

    need(type(payload) is bytes and 8 <= len(payload) <= 1024*1024, 'Bounded binary XML required')

    def unpack(fmt, offset, limit=None):
        size = struct.calcsize(fmt)
        need(0 <= offset <= (len(payload) if limit is None else limit)-size, 'Truncated binary XML')
        return struct.unpack_from(fmt, payload, offset)

    need(unpack('<HHI', 0) == (3, 8, len(payload)), 'Invalid binary XML root')
    strings, resource_map = None, None
    position, roots = 8, 0
    stack, nodes, namespaces = [], [], []
    closed_root = False
    known = set(original_ids.values())

    def text(index):
        need(strings is not None and 0 <= index < len(strings), 'Invalid string index')
        return strings[index]

    def namespace(index):
        if index == NONE:
            return None
        uri = text(index)
        seen = set()
        for prefix, active_uri, depth in reversed(namespaces):
            if prefix not in seen:
                seen.add(prefix)
                if active_uri == uri:
                    return uri
        raise ValueError('Undeclared or shadowed namespace URI')

    while position < len(payload):
        kind, header, size = unpack('<HHI', position)
        need(8 <= header <= size and size % 4 == 0 and position+size <= len(payload), 'Invalid chunk bounds')
        end = position+size
        if kind == 1:
            need(position == 8 and strings is None and header == 28, 'Unexpected string pool')
            count, styles, flags, start, style_start = unpack('<IIIII', position+8, end)
            need(count <= 8192 and styles == 0 and style_start == 0
                 and flags & ~0x101 == 0 and 28+count*4 <= start < size, 'Unsupported string pool')
            strings = []
            for n in range(count):
                offset = position+start+unpack('<I', position+28+n*4, end)[0]
                need(offset < end, 'Invalid string offset')

                def length(at, wide=False):
                    width, mask = (2, 0x8000) if wide else (1, 0x80)
                    need(at+width <= end, 'Truncated string length')
                    value = int.from_bytes(payload[at:at+width], 'little')
                    at += width
                    if value & mask:
                        need(at+width <= end, 'Truncated long string length')
                        value = ((value & (mask-1)) << (15 if wide else 8)) | int.from_bytes(payload[at:at+width], 'little')
                        at += width
                    return value, at

                if flags & 256:
                    utf16_size, offset = length(offset)
                    amount, offset = length(offset)
                    need(offset+amount < end and payload[offset+amount] == 0, 'Unterminated UTF8 string')
                    value = payload[offset:offset+amount].decode('utf-8')
                    need(len(value.encode('utf-16le'))//2 == utf16_size, 'UTF8 character length differs')
                else:
                    amount, offset = length(offset, True)
                    amount *= 2
                    need(offset+amount+2 <= end and payload[offset+amount:offset+amount+2] == b'\0\0', 'Unterminated UTF16 string')
                    value = payload[offset:offset+amount].decode('utf-16le')
                strings.append(value)
        elif kind == 0x180:
            need(header == 8 and strings is not None and resource_map is None and not nodes and not namespaces
                 and 0 < (size-8)//4 <= len(strings), 'Invalid or late resource map')
            resource_map = list(unpack('<'+'I'*((size-8)//4), position+8, end))
            for index, value in enumerate(resource_map):
                if value != 0:
                    name = text(index)
                    need(value == FRAMEWORK_ATTRS.get(name) or value == original_ids.get('attr/'+name),
                         'Resource-map attribute ID/name ownership differs')
        elif kind in (0x100, 0x101):
            need(header == 16 and size == 24 and resource_map is not None, 'Invalid namespace chunk')
            prefix_index, uri_index = unpack('<II', position+16, end)
            prefix = '' if prefix_index == NONE else text(prefix_index)
            uri = text(uri_index)
            need(uri in (ANDROID, APP), 'Unexpected layout namespace')
            if kind == 0x100:
                need(not closed_root and not any(p == prefix and depth == len(stack) for p, u, depth in namespaces),
                     'Duplicate/out-of-scope namespace declaration')
                namespaces.append((prefix, uri, len(stack)))
            else:
                need(namespaces and namespaces[-1] == (prefix, uri, len(stack)), 'Unbalanced namespace scope')
                namespaces.pop()
        elif kind == 0x102:
            need(header == 16 and size >= 36 and resource_map is not None and not closed_root, 'Invalid start tag')
            ns, name, attr_start, attr_size, count, id_index, class_index, style_index = unpack('<IIHHHHHH', position+16, end)
            element_ns = namespace(ns)
            need(element_ns is None, 'Layout widget tag must be unqualified')
            need(attr_size == 20 and attr_start == 20 and count <= 256
                 and all(0 <= index <= count for index in (id_index, class_index, style_index)), 'Invalid attribute table')
            need(position+16+attr_start+count*20 == end, 'Attribute outside chunk')
            attrs, names, attribute_keys = {}, set(), []
            for n in range(count):
                off = position+16+attr_start+n*20
                ns_index, attr_index, raw, typed_size, zero, data_type, value = unpack('<IIIHBBI', off, end)
                need(typed_size == 8 and zero == 0, 'Invalid typed attribute')
                ns_uri, attr_name = namespace(ns_index), text(attr_index)
                key = (ns_uri, attr_name)
                need(attr_name not in names, 'Duplicate or aliased attribute name')
                names.add(attr_name)
                mapped = resource_map[attr_index] if attr_index < len(resource_map) else 0
                if ns_uri == ANDROID:
                    need(mapped != 0 and mapped == FRAMEWORK_ATTRS.get(attr_name), 'Android attribute map/namespace mismatch')
                elif ns_uri == APP:
                    need(mapped != 0 and mapped == original_ids.get('attr/'+attr_name), 'App attribute map/namespace mismatch')
                else:
                    need(mapped == 0 and attr_name in ('style', 'class', 'layout'), 'Unqualified attribute is not admitted')
                if raw != NONE:
                    text(raw)
                if data_type in (1, 2):
                    need(value == 0 or value in known or value >> 24 == 1, 'Unknown original resource ID')
                need(data_type not in (7, 8), 'Dynamic references not admitted')
                attrs[key] = (data_type, text(value) if data_type == 3 else value)
                attribute_keys.append(key)
            for index, key in ((id_index, (ANDROID, 'id')), (class_index, (None, 'class')), (style_index, (None, 'style'))):
                need(index == 0 or attribute_keys[index-1] == key, 'Special attribute index differs')
            node = {'tag': text(name), 'ns': element_ns, 'attrs': attrs, 'parent': stack[-1] if stack else None}
            if not stack:
                roots += 1
            nodes.append(node)
            stack.append(node)
        elif kind == 0x103:
            need(header == 16 and size == 24 and stack, 'Invalid end tag')
            ns, name = unpack('<II', position+16, end)
            need(stack[-1]['tag'] == text(name) and stack[-1]['ns'] == namespace(ns), 'Mismatched XML tags')
            need(not any(depth == len(stack) for prefix, uri, depth in namespaces), 'Namespace leaked out of child scope')
            stack.pop()
            if not stack:
                closed_root = True
        else:
            raise ValueError('Unsupported binary XML chunk')
        position = end
    need(strings is not None and resource_map is not None and not stack and not namespaces and roots == 1,
         'Incomplete binary XML or namespace scope')

    def anchor(name):
        key = 'id/'+name
        need(key in original_ids, 'Missing original ID '+key)
        found = [node for node in nodes if node['attrs'].get((ANDROID, 'id')) == (1, original_ids[key])]
        need(len(found) == 1, 'Missing or duplicate anchor '+name)
        return found[0]

    def inside(node, ancestor):
        while node is not None:
            if node is ancestor:
                return True
            node = node['parent']
        return False

    small, title = anchor('rl_small_content'), anchor('tv_music_title')
    artist, cover = anchor('tv_music_subtitle'), anchor('iv_small_cover')
    need(small['tag'] == 'RelativeLayout', 'Binding root type changed')
    need(small['attrs'].get((APP, 'layout_constraintTop_toTopOf')) in ((3, 'parent'), (0x10, 0)), 'Metadata not at parent top')
    need((APP, 'layout_constraintBottom_toTopOf') not in small['attrs'], 'Old bottom anchor remains')
    need(title['tag'] == artist['tag'] == 'TextView', 'Old binding text types changed')
    need(cover['tag'] == 'com.hozonauto.commonbase.widget.RoundAngleImageView', 'Old cover binding type changed')
    container = title['parent']
    need(container is artist['parent'] and container is not None and container is not small
         and inside(container, small) and inside(cover, small), 'Text/cover escaped small subtree')
    need(nodes.index(title) < nodes.index(artist) < nodes.index(cover), 'Cover must follow title and artist')
