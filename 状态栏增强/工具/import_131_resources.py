"""Bounded import of inspected OEM131 ADAS resources; never decode the APK."""
from pathlib import Path
import hashlib
import json
import re
import xml.etree.ElementTree as ET
import zipfile

ROOT = Path(__file__).resolve().parent.parent
SLOT = Path('E:/muwindown/.work/systemui-build')
APK = ROOT / '基线/1.3.1/HozonSystemUI.apk.1'
DEST = ROOT / '资源/1.2.1/res'
ANDROID = 'http://schemas.android.com/apk/res/android'
ET.register_namespace('android', ANDROID)
REFERENCES = {}  # Bound by final-resource verifier to this signed APK's exact owned IDs.
COLORS = {'0x7f060021': 'sr131_acc_normal', '0x7f06024f': 'sr131_function_color_link_default',
          '0x7f060273': 'sr131_function_color_warning_default'}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def vector(text):
    stack, root = [], None
    for line in text.splitlines():
        element = re.match(r'(\s*)E: (\S+)', line)
        if element:
            depth, name = len(element[1]), element[2]
            if name not in ('vector', 'path', 'group', 'clip-path'):
                raise RuntimeError('uninspected vector node ' + name)
            while stack and stack[-1][0] >= depth:
                stack.pop()
            node = ET.Element(name)
            if stack:
                stack[-1][1].append(node)
            elif root is None:
                root = node
            else:
                raise RuntimeError('multiple vector roots')
            stack.append((depth, node))
        attribute = re.search(r'A: http://schemas.android.com/apk/res/android:([^()]+)\([^)]*\)=(.*)', line)
        if not attribute:
            continue
        name, value = attribute.groups()
        if name not in ('height', 'width', 'viewportHeight', 'viewportWidth', 'fillColor',
                        'fillType', 'pathData', 'strokeColor', 'strokeWidth', 'strokeLineCap', 'fillAlpha'):
            raise RuntimeError('uninspected vector attribute ' + name)
        value = value.split(' (Raw: ', 1)[0]
        if value.startswith('"'):
            value = json.loads(value)
        if value.startswith('@'):
            value = REFERENCES[value[1:]] if value[1:] in REFERENCES else '@color/' + COLORS[value[1:]]
        if name == 'fillType':
            value = {'0': 'nonZero', '1': 'evenOdd'}[value]
        if name == 'strokeLineCap':
            value = {'0': 'butt', '1': 'round', '2': 'square'}[value]
        stack[-1][1].set('{' + ANDROID + '}' + name, value)
    if root is None or root.tag != 'vector':
        raise RuntimeError('missing inspected vector')
    ET.indent(root, space='    ')
    return ET.tostring(root, encoding='utf-8', xml_declaration=True) + b'\n'


def main():
    if (DEST.parent / '来源.json').exists():
        raise RuntimeError('reviewed import exists; never overwrite')
    records = []
    data = (SLOT / '131-resources.txt').read_text(encoding='utf-8')
    blocks = {m[1]: (m[2], m[3]) for m in re.finditer(
        r'^    resource (0x[0-9a-f]+) (\S+)\n(.*?)(?=^    resource |\Z)', data, re.M | re.S)}
    def source_file(resource_id):
        matches = re.findall(r'\(file\) (res/\S+) type=PNG', blocks[resource_id][1])
        if len(matches) != 1:
            raise RuntimeError('unexpected PNG configuration ' + resource_id)
        return matches[0]
    def save(relative, payload, original, original_bytes):
        path = DEST / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        if path.exists() and path.read_bytes() != payload:
            raise RuntimeError('partial import differs: ' + relative)
        if not path.exists():
            path.write_bytes(payload)
        records.append(dict(path=relative, bytes=len(payload), sha256=sha(payload),
                            source=original, sourceSha256=sha(original_bytes)))
    with zipfile.ZipFile(APK) as archive:
        for resource_id, target in [('0x7f0e0051', 'speed_limit'), ('0x7f0e0052', 'speed_camera')]:
            source = source_file(resource_id)
            payload = archive.read(source)
            save('drawable-mdpi/sr131_' + target + '.png', payload, source, payload)
        animation_dump = (SLOT / '131-speed-animation.xmltree.txt').read_text(encoding='utf-8')
        ids = re.findall(r':drawable\([^)]*\)=@(0x[0-9a-f]+)', animation_dump)
        durations = re.findall(r':duration\([^)]*\)=(\d+)', animation_dump)
        if len(ids) != 47 or durations != ['33'] * 47 or ':oneshot(0x01010197)=false' not in animation_dump:
            raise RuntimeError('inspected animation contract changed')
        animation = ET.Element('animation-list', {'{' + ANDROID + '}oneshot': 'false'})
        for index, resource_id in enumerate(ids):
            if blocks[resource_id][0] != 'drawable/anim_speed_limit_' + str(index):
                raise RuntimeError('OEM frame order mismatch')
            source = source_file(resource_id)
            payload = archive.read(source)
            save('drawable-nodpi/sr131_speed_frame_' + str(index) + '.png', payload, source, payload)
            ET.SubElement(animation, 'item', {'{' + ANDROID + '}drawable': '@drawable/sr131_speed_frame_' + str(index),
                                             '{' + ANDROID + '}duration': '33'})
        ET.indent(animation, space='    ')
        save('drawable/sr131_speed_exceed.xml', ET.tostring(animation, encoding='utf-8', xml_declaration=True) + b'\n',
             'res/kH.xml', archive.read('res/kH.xml'))
        visual_dump = (SLOT / '131-adas-visuals.xmltree.txt').read_text(encoding='utf-8')
        selected = {}
        for part in re.split(r'^RESOURCE ', visual_dump, flags=re.M)[1:]:
            header, body = part.split('\n', 1)
            match = re.fullmatch(r'(\S+) CONFIG (\S+) FILE (\S+) EXIT 0', header)
            if not match:
                raise RuntimeError('failed inspected ADAS dump')
            name, config, source = match.groups()
            selected.setdefault(name, {})[config] = (source, body)
        if len(selected) != 7:
            raise RuntimeError('unexpected ADAS vector set')
        for name, configs in selected.items():
            day, night = configs['default'], configs['night']
            original = archive.read(day[0])
            if original != archive.read(night[0]) or vector(day[1]) != vector(night[1]):
                raise RuntimeError('deduplicated ADAS night vector changed')
            save('drawable/sr131_' + name.removeprefix('svg_ic_statusbar_') + '.xml', vector(day[1]), day[0], original)
        for direction, day, night in [('up', 'res/Wo1.xml', 'res/yd.xml'), ('down', 'res/Uz1.xml', 'res/ZF1.xml')]:
            for config, original in [('day', day), ('night', night)]:
                body = (SLOT / ('131-arrow-' + direction + '-' + config + '.xmltree.txt')).read_text(encoding='utf-8')
                save(('drawable' if config == 'day' else 'drawable-night') + '/sr131_accarrow_' + direction + '.xml',
                     vector(body), original, archive.read(original))
    for directory, values in [('values', {'sr131_acc_normal': '#ffadb1c2',
                   'sr131_function_color_link_default': '#ff006cff', 'sr131_function_color_warning_default': '#ffe77e33'}),
                   ('values-sw1600dp', {'sr131_function_color_warning_default': '#ffe0ab38'}),
                   ('values-sw1600dp-night', {'sr131_function_color_warning_default': '#ffd67f33'})]:
        root = ET.Element('resources')
        for name, value in values.items():
            ET.SubElement(root, 'color', {'name': name}).text = value
        ET.indent(root, space='    ')
        payload = ET.tostring(root, encoding='utf-8', xml_declaration=True) + b'\n'
        save(directory + '/sr131_colors.xml', payload, 'resources.arsc:selected-three-colors', b'')
    identity = json.loads((ROOT / '配置/软件身份.json').read_text(encoding='utf-8-sig'))['baseline131']['sha256']
    if {p.relative_to(DEST).as_posix() for p in DEST.rglob('*') if p.is_file()} != {r['path'] for r in records}:
        raise RuntimeError('unrelated resource in bounded import')
    manifest = dict(oemApk='基线/1.3.1/HozonSystemUI.apk.1', oemSha256=identity, resources=records)
    (DEST.parent / '来源.json').write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print('BOUNDED_131_RESOURCE_IMPORT_OK files=' + str(len(records)) + ' png=49 vector=11 animation=1 colors=3')


if __name__ == '__main__':
    main()
