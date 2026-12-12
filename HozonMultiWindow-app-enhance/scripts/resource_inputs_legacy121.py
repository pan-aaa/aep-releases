"""Maintained 1.2.1 resource inputs for the original builder, never build authority.

The original pure functions and archive writers retain their protection rules.
Historical assembly/technical/producer coordinates are deliberately not inputs.
"""
import copy
import hashlib
import json
import stat
import types
import zipfile
import zlib
from pathlib import Path

P = Path(__file__).resolve().parent.parent
CURRENT = 'metadata/profiles/shared/legacy121/resources/current.json'
BASE = 'metadata/profiles/shared/legacy121/resources/'
STOCK = '2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'
REGISTRY_PIN = 'c072edd9eaeb4c8a9b1c9d39aa897a3f718518ad3e1206f49c80087667cd9728'
MEMBER = 'res/layout/dock_card_item_media.xml'
COMPILED_LAYOUT = 'c1520adbdc1a45e6f91dc72dc6d4b76c76ac774008411fcc3fa7edd09877ed3f'
MAX_MEMBERS = 50000
MAX_MEMBER_BYTES = 64 * 1024 * 1024
MAX_ARCHIVE_BYTES = 1024 * 1024 * 1024
IDENTITIES = {'full': ('full', 'com.hozonauto.multiwindow'),
              'sr': ('sr-sample', 'com.hozonauto.multiwindow.sr-sample'),
              'music': ('music-enhancement', 'com.hozonauto.multiwindow.music-enhancement')}
COMMON_PINS = {
    'parserModule': '75235ffb2f63679ef288562946645f46d661e4345ef2a99ffe6a35a3fcf9b1fc',
    'capture': '5a6a15a97d2da5fe7fceec1de8f90919b3411cbd5caf532f5572c3c2766cc8e1',
}
OLD_PINS = {
    'pureModule': 'a62dd397948a22f23bfceb7c2e5485546314e08f112affe72be70c2b9ff86450',
    'pureReview': 'c042a5620dd5955680790cac9eff38bfacae7efa96aa797a14ac51073926c739',
    'policyReview': '2139532436e0f143780f28b4044262dd5f4e550c7c4de31ef2dc10e1bb114fae',
}
MUSIC_PINS = {
    'pureModule': 'df0f341857a349dac9f60fcc5fb4c3c566fac0b6280e6d998e0ca39006c122c8',
    'pureReview': 'f62cf08aa600d98177bd46bfe4a1b62fa598628b6819a5a5803d24b57524a802',
    'policyReview': 'b67a3b5ca87ce9a09cb8d53c1cbf37d2799e5967d347620da1005805d8886017',
    'stockManifest': '86343e729c1ac255ee548911ae7caa60f488c9039ee5c03c114e3f5f55fd2c5f',
}
OVERLAY_PINS = {
    'resource_overlay.py': 'c421c1238851f9ada368b9da239cefc0fa1c39b1cbff5386ea125a7ed87ccdad',
    'layout_binary.py': '1f9b45ba2bc139850d5ce53ffe3fdaf13418be28fe75f2ba60a57a1afa422141',
    'original-ids.json': '207f89834f4a76e7eb9da450613c0d758cfd41ade333b68166d55970d3eee421',
    'revision.json': '61b1e50b7f1350e21fe52ae7cf5cd5c9bb678e2ce330afe0a9e9f5b11c315090',
    'layout_build_inputs.py': '7e825f0ade27d7d9792ad27ae38749d9b2dc112c4d6222e6377586c4f6ffa1ec',
    'stock-layout.xml': '655a0d4d2dfb08791b088cdb37d105d15c0df071dd33f852b737499330ca2b83',
    'candidate-layout.xml': 'c3fccc783d1f014c29789fc57059cacf55963268ff38957e1e0b354da8697c44',
}


def need(ok, why):
    if not ok:
        raise ValueError(why)


def plain(path):
    path = Path(path)
    need(path.is_absolute() and '..' not in path.parts, 'Absolute resource path required')
    for parent in (path, *path.parents):
        if parent.exists() or parent.is_symlink():
            need(not parent.is_symlink() and not getattr(parent, 'is_junction', lambda: False)()
                 and not getattr(parent.lstat(), 'st_file_attributes', 0) & stat.FILE_ATTRIBUTE_REPARSE_POINT,
                 'Linked resource path refused')
    return path


def checked(root, relative):
    need(type(relative) is str and relative and chr(92) not in relative and ':' not in relative
         and all(piece not in ('', '.', '..') for piece in relative.split('/')),
         'Canonical relative resource locator required')
    return plain(Path(root) / relative)


def digest_bytes(raw):
    return hashlib.sha256(raw).hexdigest()


def digest_file(path):
    with plain(Path(path)).open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def json_bytes(raw):
    def unique(items):
        result = {}
        for key, value in items:
            need(key not in result, 'Duplicate resource JSON key')
            result[key] = value
        return result
    return json.loads(raw, object_pairs_hook=unique)


def read(binding):
    need(type(binding) is dict and set(binding) == {'path', 'sha256'}
         and binding['path'].startswith(BASE), 'Exact maintained resource binding required')
    raw = checked(P, binding['path']).read_bytes()
    need(digest_bytes(raw) == binding['sha256'], 'Maintained resource input changed: ' + binding['path'])
    return raw


def module_from_raw(binding, name, parser=None):
    """Execute exactly the checked bytes, with one explicit pure-parser dependency."""
    import builtins
    raw = read(binding)
    module = types.ModuleType(name)
    module.__file__ = str(checked(P, binding['path']))
    if parser is not None:
        original_import = builtins.__import__
        def bound_import(name, globals=None, locals=None, fromlist=(), level=0):
            if name == 'binary_resource_types_count_ready' and level == 0:
                return parser
            return original_import(name, globals, locals, fromlist, level)
        module.__dict__['__builtins__'] = {**vars(builtins), '__import__': bound_import}
    exec(compile(raw, module.__file__, 'exec'), module.__dict__)
    return module


def load_context(root, slot, binding):
    need(plain(Path(root)).resolve() == P.resolve() and slot in IDENTITIES
         and binding['path'] == CURRENT, 'Explicit maintained resource root/profile required')
    current = json_bytes(read(binding))
    need(set(current) == {'schemaVersion', 'profiles'} and current['schemaVersion'] == 1
         and set(current['profiles']) == set(IDENTITIES), 'Maintained resource profiles differ')
    selected = current['profiles'][slot]
    base_fields = {'pureModule', 'parserModule', 'pureReview', 'capture',
                   'policyReview', 'manifestUnchanged'}
    extra = ({'stockManifest', 'overlayReview', 'overlayTools'} if slot == 'music' else
             {'registry', 'sourceAssets'} | ({'overlayReview', 'overlayTools'} if slot == 'full' else set()))
    need(set(selected) == base_fields | extra, 'Exact 17/18 resource semantics differ')
    pins = {**COMMON_PINS, **(MUSIC_PINS if slot == 'music' else OLD_PINS)}
    need(all(selected[key]['sha256'] == pin for key, pin in pins.items())
         and selected['manifestUnchanged'] == selected['policyReview'], 'Original resource policy pins differ')
    protected = {binding['path']: binding}
    def bind(item):
        raw = read(item)
        old = protected.setdefault(item['path'], item)
        need(old == item, 'Resource locator collision')
        return raw
    for key in base_fields | ({'stockManifest', 'registry', 'overlayReview'} & set(selected)):
        bind(selected[key])
    parser = module_from_raw(selected['parserModule'], '_maintained_121_resource_parser')
    pure = module_from_raw(selected['pureModule'], '_maintained_121_resource_pure', parser)
    context = {'binding': binding, 'slot': slot, 'contract': {**selected,
               'profile': IDENTITIES[slot][0], 'stock': {'sha256': STOCK}},
               'parser': parser, 'pure': pure, 'protected': [], 'registryRows': []}
    if slot == 'music':
        context['stockManifestBytes'] = bind(selected['stockManifest'])
        context['musicComponents'] = {'path': 'metadata/profiles/music/legacy121/COMPONENTS.json',
            'sha256': '47a1de0b0ca1e007ce4d97aa47a107c682f3970168ba07aa51177b2fad6aba45'}
        # This already migrated selection fact is not a resource policy or approval.
        need(digest_file(checked(P, context['musicComponents']['path'])) ==
             context['musicComponents']['sha256'], 'Maintained Music component fact changed')
    else:
        original = {'path': BASE + 'facts/INDEX.original.json', 'sha256': REGISTRY_PIN}
        original_raw = bind(original)
        original_registry = json_bytes(original_raw)
        projected = json_bytes(bind(selected['registry']))
        need(set(projected) == set(original_registry)
             and len(projected['resources']) == len(original_registry['resources']) == 13,
             'Registry locator projection shape differs')
        need({key: value for key, value in projected.items() if key != 'resources'} ==
             {key: value for key, value in original_registry.items() if key != 'resources'},
             'Registry facts changed outside locator projection')
        sources = {row['id']: row for row in selected['sourceAssets']}
        need(len(sources) == len(selected['sourceAssets']) == 13, 'Exact thirteen asset IDs required')
        payloads = {}
        for old, row in zip(original_registry['resources'], projected['resources']):
            need(set(old) == set(row) and {k: v for k, v in old.items() if k not in ('source', 'sourceReceipt')} ==
                 {k: v for k, v in row.items() if k not in ('source', 'sourceReceipt')}
                 and row['id'] in sources, 'Registry ID/name/archive/source SHA facts changed')
            source = sources[row['id']]
            pair = {k: source[k] for k in ('path', 'sha256')}
            need(set(source) == {'id', 'path', 'sha256'} and source['sha256'] == row['sourceSha256']
                 and plain(Path(row['source'])).resolve() == checked(P, source['path']).resolve(),
                 'Thirteen asset maintained locator differs')
            receipt = row['sourceReceipt']
            need(set(receipt) == {'path', 'sha256'} and receipt['sha256'] == old['sourceReceipt']['sha256'],
                 'Resource source receipt identity changed')
            receipt_path = plain(Path(receipt['path']))
            need(receipt_path.resolve().is_relative_to(P.resolve()), 'Resource receipt escaped maintained root')
            bind({'path': receipt_path.relative_to(P).as_posix(), 'sha256': receipt['sha256']})
            payloads[int(row['id'], 16)] = bind(pair)
        context.update(registryBytes=original_raw, registryRows=original_registry['resources'],
                       sourceBytes=payloads, originalRegistry=original)
    if slot != 'sr':
        tools = selected['overlayTools']
        need(set(tools) == set(OVERLAY_PINS)
             and all(tools[key]['sha256'] == pin for key, pin in OVERLAY_PINS.items()),
             'Exact layout dependency pins differ')
        for item in tools.values():
            bind(item)
        review = json_bytes(bind(selected['overlayReview']))
        need(selected['overlayReview']['sha256'] == 'a9a4d50e71080919fedb9b0f4a900f1f9d50628006c9247c1a22126a379b1bed'
             and review['member'] == MEMBER and review['compiledLayoutSha256'] == COMPILED_LAYOUT
             and review['stockLayoutSha256'] == '818d79cbc019e5fbe4e24060d0f4bc69c30a9c4ef8de308bef251496c3283be8'
             and [item['sha256'] for item in review['tools']] ==
                 [tools[key]['sha256'] for key in ('resource_overlay.py', 'layout_binary.py',
                                                  'original-ids.json', 'revision.json')],
             'Original independent single-layout proof differs')
        context['overlayReview'] = review
        context['overlay'] = module_from_raw(tools['resource_overlay.py'], '_maintained_121_overlay')
        context['validator'] = module_from_raw(tools['layout_binary.py'], '_maintained_121_layout_binary')
        context['ids'] = json_bytes(read(tools['original-ids.json']))
        layout = module_from_raw(tools['layout_build_inputs.py'], '_maintained_121_layout_stage')
        # Original stage/assert functions now read the same-byte maintained leaves.
        layout.CANDIDATE = checked(P, tools['candidate-layout.xml']['path'])
        layout.STOCK_TEXT = checked(P, tools['stock-layout.xml']['path'])
        layout.VALIDATOR = checked(P, tools['layout_binary.py']['path'])
        layout.IDS = checked(P, tools['original-ids.json']['path'])
        layout.PROVIDER = layout.VALIDATOR.parent
        context['layout'] = layout
    context['protected'] = list(protected.values())
    return context


def context_tools(context):
    """Actual executing source set, not historical approval/source inventories."""
    names = {Path(__file__).resolve(): digest_file(Path(__file__))}
    for item in context['protected']:
        if item['path'].endswith('.py'):
            names[checked(P, item['path'])] = item['sha256']
    return {str(path): pin for path, pin in names.items()}


def compiled_fact(context, raw, stage):
    if stage is not None:
        context['layout'].assert_staged(stage)
    raw = plain(Path(raw))
    before = digest_file(raw)
    with zipfile.ZipFile(raw) as archive:
        rows = members(archive)
        need(MEMBER in rows and not rows[MEMBER].is_dir()
             and 0 < rows[MEMBER].file_size <= 1024 * 1024, 'Actual compiled layout missing/oversize')
        payload = archive.read(rows[MEMBER])
    need(digest_bytes(payload) == COMPILED_LAYOUT, 'Same artifact compiled layout differs from reviewed pin')
    context['validator'].validate_layout(payload, context['ids'])
    need(digest_file(raw) == before, 'Compiled layout read changed its actual APK')
    return {'member': MEMBER, 'raw': str(raw), 'rawSha256': before,
            'compiledLayoutSha256': COMPILED_LAYOUT, 'binaryValidated': True,
            'independentPinCompared': True, 'authorityIssued': False, 'stage': stage}


def preserve_unsigned(args, context, raw_path, work):
    need(args.enhancement_id == IDENTITIES[context['slot']][1], 'Actual producer enhancement identity differs')
    if context['slot'] == 'music':
        need(digest_file(checked(P, context['musicComponents']['path'])) ==
             context['musicComponents']['sha256'], 'Music selection fact changed before resource restoration')
    result = (_preserve_music if context['slot'] == 'music' else _preserve_old)(
        args, context, raw_path, work)
    if context['slot'] == 'music':
        need(digest_file(checked(P, context['musicComponents']['path'])) ==
             context['musicComponents']['sha256'], 'Music selection fact changed during resource restoration')
    return result


def members(archive):
    rows = archive.infolist()
    need(0 < len(rows) <= MAX_MEMBERS, 'Archive member budget differs')
    out, total, original_names, header_offsets = {}, 0, set(), set()
    for row in rows:
        name = row.filename
        original, offset = row.orig_filename, row.header_offset
        need(type(original) is str and type(name) is str and original == name
             and all(ord(c) >= 32 and ord(c) != 127 for c in original)
             and original not in original_names
             and type(offset) is int and offset >= 0 and offset not in header_offsets,
             'Original ZIP name/control/local-entry alias is not permitted')
        parts = name[:-1].split('/') if name.endswith('/') else name.split('/')
        need(name and chr(92) not in name and ':' not in name and not name.startswith('/')
             and all(part not in ('', '.', '..') for part in parts)
             and name not in out and not row.flag_bits & 1
             and row.compress_type in (zipfile.ZIP_STORED, zipfile.ZIP_DEFLATED)
             and stat.S_IFMT(row.external_attr >> 16) != stat.S_IFLNK,
             'Unsafe/duplicate/unsupported archive member')
        need(0 <= row.file_size <= MAX_MEMBER_BYTES, 'Archive member byte budget exceeded')
        total += row.file_size
        need(total <= MAX_ARCHIVE_BYTES, 'Archive expanded byte budget exceeded')
        original_names.add(original)
        header_offsets.add(offset)
        out[name] = row
    return out


def _preserve_old(args, context, raw_path, work):
    raw_path, work = plain(raw_path), plain(work)
    need(work.parent == plain(args.work_dir) and raw_path == work/'unsigned.apk',
         'Preservation input escaped original producer working child')
    for binding in context['protected']:
        read(binding)
    raw_before = digest_file(raw_path)
    capture_raw = read(context['contract']['capture'])
    capture = json_bytes(capture_raw)
    need(type(capture) is dict and set(capture) == {'schemaVersion', 'stockApkSha256',
         'stockArscSha256', 'files'} and type(capture['files']) is dict,
         'Exact admitted capture required')
    # The original parser and the pure restore function retain their actual
    # explicit module identities; no old module path/hash is impersonated.
    parser = context['parser']
    pure = context['pure']
    need(parser.__file__ == str(checked(P, context['contract']['parserModule']['path'])), 'Pure parser source changed')
    output, report_path = work/'unsigned-resource-preserved.apk', work/'resource-preservation.json'
    need(not output.exists() and not report_path.exists(), 'Preservation output already exists')
    before_files, after_files = {}, {}
    with zipfile.ZipFile(plain(args.original_apk)) as stock, zipfile.ZipFile(raw_path) as compiled:
        old_rows, raw_rows = members(stock), members(compiled)
        need({'resources.arsc', 'AndroidManifest.xml'} <= set(old_rows) & set(raw_rows),
             'Actual stock/compiled table and Manifest required')
        captured = {name: stock.read(old_rows[name]) for name in capture['files']}
        new_files = {row['archivePath']: compiled.read(raw_rows[row['archivePath']])
                     for row in context['registryRows']}
        restored = pure.preserve_old_resources(context['contract']['profile'], args.enhancement_id,
            stock.read(old_rows['resources.arsc']), compiled.read(raw_rows['resources.arsc']),
            context['registryBytes'], context['sourceBytes'], new_files, captured, capture_raw,
            context['contract']['capture']['sha256'])
        need(type(restored) is dict and set(restored) == {'arscBytes', 'oldFileReplacements',
             'fileBindings', 'bytePatches', 'observation'}, 'Pure restore result shape differs')
        restored = full_layout_overlay(context, restored, compiled, raw_rows, captured)
        replacements = restored['oldFileReplacements']
        need(type(replacements) is dict and not set(replacements) & set(new_files)
             and all(name.startswith('res/') and name in raw_rows and type(data) is bytes
                     for name, data in replacements.items()), 'Resource replacement domain differs')
        need({name for name in raw_rows if name.startswith('res/') and not raw_rows[name].is_dir()}
             == set(replacements) | set(new_files), 'Unbound compiled resource member')
        replacements = dict(replacements)
        replacements['resources.arsc'] = restored['arscBytes']
        replacements['AndroidManifest.xml'] = stock.read(old_rows['AndroidManifest.xml'])
        need(all(type(data) is bytes for data in replacements.values()), 'Restore payload type differs')
        with zipfile.ZipFile(output, 'x') as outgoing:
            for name, row in raw_rows.items():
                original = compiled.read(row)
                data = replacements.get(name, original)
                before_files[name] = {'sha256': digest_bytes(original), 'bytes': len(original)}
                after_files[name] = {'sha256': digest_bytes(data), 'bytes': len(data)}
                outgoing.writestr(copy.copy(row), data)
    with zipfile.ZipFile(output) as checked_archive:
        checked_rows = members(checked_archive)
        need(set(checked_rows) == set(before_files), 'Resource restoration changed ZIP member set')
        for name, fact in after_files.items():
            payload = checked_archive.read(checked_rows[name])
            need({'sha256': digest_bytes(payload), 'bytes': len(payload)} == fact, 'Restored archive readback differs')
            if name not in replacements:
                need(fact == before_files[name], 'Unapproved DEX/assets/native/other payload change')
        need(all(checked_archive.read(checked_rows[name]) == data for name, data in new_files.items()),
             'Thirteen new compiled resources changed')
    need(digest_file(raw_path) == raw_before, 'Raw unsigned input changed')
    for binding in context['protected']:
        read(binding)
    report = {'schemaVersion': 1, 'kind': 'unsigned-old-resource-preservation-facts',
              'decision': 'proposal-only-awaiting-independent-verification', 'buildId': args.build_id,
              'contract': context['binding'], 'profile': context['contract']['profile'],
              'stock': context['contract']['stock'], 'capture': context['contract']['capture'],
              'pureModule': context['contract']['pureModule'], 'pureReview': context['contract']['pureReview'], 'registry': context['originalRegistry'],
              'raw': {'path': str(raw_path), 'sha256': raw_before},
              'restored': {'path': str(output), 'sha256': digest_file(output)},
              'fileBindings': restored['fileBindings'], 'bytePatches': restored['bytePatches'],
              'observation': restored['observation'], 'rawMembers': before_files, 'restoredMembers': after_files,
              'newThirteenUnchanged': True, 'manifestExactStock': True, 'memberSetUnchanged': True,
              'unselectedPayloadsUnchanged': True, 'runtimeVerified': False, 'releaseReady': False}
    if context['slot'] == 'full':
        report['layoutOverlay'] = {'review': context['contract']['overlayReview'],
        'member': context['overlayReview']['member'],
        'compiledLayoutSha256': context['overlayReview']['compiledLayoutSha256'],
        'pureObservationIsBeforeOverlay': True}
    with report_path.open('xb') as stream:
        stream.write((json.dumps(report, ensure_ascii=False, sort_keys=True, indent=2)+'\n').encode('utf-8'))
    return output, {'path': str(report_path), 'sha256': digest_file(report_path)}


# Full alone: preserve the complete original restore result, then replace one
# proven compiled locator. This function has no ZIP writer or build authority.
def full_layout_overlay(context, restored, compiled, raw_rows, captured):
    if context['slot'] == 'sr':
        return restored
    review = context['overlayReview']
    need(type(review) is dict and set(review) == {'schemaVersion', 'kind', 'member',
         'stockLayoutSha256', 'compiledLayoutSha256', 'tools'}
         and review['schemaVersion'] == 1
         and review['kind'] == 'independently-reviewed-music-layout-overlay'
         and review['member'] == 'res/layout/dock_card_item_media.xml'
         and review['stockLayoutSha256'] == '818d79cbc019e5fbe4e24060d0f4bc69c30a9c4ef8de308bef251496c3283be8'
         and review['compiledLayoutSha256'] == 'c1520adbdc1a45e6f91dc72dc6d4b76c76ac774008411fcc3fa7edd09877ed3f'
         and [item['sha256'] for item in review['tools']] == [context['contract']['overlayTools'][name]['sha256'] for name in ('resource_overlay.py','layout_binary.py','original-ids.json','revision.json')], 'Exact Full layout proof differs')
    for binding in context['contract']['overlayTools'].values():
        read(binding)
    member = review['member']
    rows = [row for row in restored['fileBindings'] if row['stockMember'] == member]
    locators = {row['compiledMember'] for row in rows}
    need(rows and len(locators) == 1, 'Exactly one Full layout locator required')
    locator = next(iter(locators))
    need(locator in raw_rows and not raw_rows[locator].is_dir()
         and 0 < raw_rows[locator].file_size <= 1024*1024
         and locator in restored['oldFileReplacements']
         and all(row['stockMember'] == member for row in restored['fileBindings']
                 if row['compiledMember'] == locator), 'Full layout locator alias differs')
    need(member in captured and digest_bytes(captured[member]) == review['stockLayoutSha256']
         and restored['oldFileReplacements'][locator] == captured[member],
         'Full layout must follow the exact original stock restore')
    payload = compiled.read(raw_rows[locator])
    need(type(payload) is bytes and 0 < len(payload) <= 1024*1024
         and digest_bytes(payload) == review['compiledLayoutSha256'], 'Full compiled layout pin differs')
    validator = context['validator']
    validator.validate_layout(payload, context['ids'])
    result = dict(restored)
    result['oldFileReplacements'] = dict(restored['oldFileReplacements'])
    result['oldFileReplacements'][locator] = payload
    need(set(result) == set(restored)
         and set(result['oldFileReplacements']) == set(restored['oldFileReplacements'])
         and all(result['oldFileReplacements'][name] == value
                 for name, value in restored['oldFileReplacements'].items() if name != locator)
         and all(result[key] is restored[key] for key in restored if key != 'oldFileReplacements'),
         'Full overlay escaped its unique replacement')
    return result
def _zip_metadata(row):
    # Physical stream offsets/compressed sizes may move during ZIP rewrite.
    # All per-entry content/attributes below must survive exact-copy readback.
    fields = ('filename', 'orig_filename', 'date_time', 'compress_type', 'comment',
              'extra', 'create_system', 'create_version', 'extract_version',
              'reserved', 'flag_bits', 'volume', 'internal_attr', 'external_attr',
              'CRC', 'file_size')
    return tuple(getattr(row, field) for field in fields)


class _MusicPreservedZipInfo(zipfile.ZipInfo):
    """Preserve the two admitted actual UTF-8 flag layouts via ZIP writer APIs."""
    __slots__ = ('_preserved_flag_bits',)

    def __init__(self, source):
        need(type(source.flag_bits) is int and source.flag_bits in (0x800, 0x808)
             and source.compress_type in (zipfile.ZIP_STORED, zipfile.ZIP_DEFLATED),
             'Music ZIP writer only admits actual UTF-8/descriptor metadata layouts')
        super().__init__(source.filename, source.date_time)
        # The fixed runtime ZipInfo slots include the compression level and
        # read-side metadata; all initialized original slots are copied.
        for field in zipfile.ZipInfo.__slots__:
            if hasattr(source, field):
                setattr(self, field, getattr(source, field))
        self._preserved_flag_bits = source.flag_bits

    def _encodeFilenameFlags(self):
        need(self.flag_bits == self._preserved_flag_bits
             and self.orig_filename == self.filename,
             'Music ZIP filename flags/name changed during serialization')
        return self.filename.encode('utf-8'), self._preserved_flag_bits

    def FileHeader(self, zip64=None):
        # ZipFile._open_to_write resets flags before writing the local header.
        # Restore before the original FileHeader chooses bit-3 zero CRC/sizes;
        # close will use the same bit to emit a genuine data descriptor.
        self.flag_bits = self._preserved_flag_bits
        return super().FileHeader(zip64)


def _write_preserved_member(outgoing, source, payload):
    need(type(payload) is bytes and len(payload) == source.file_size,
         'Music exact member payload size differs before write')
    need(type(source.external_attr) is int and 0 <= source.external_attr <= 0xffffffff,
         'Music original external attributes differ')
    info = _MusicPreservedZipInfo(source)
    original_flags, original_attributes = source.flag_bits, source.external_attr
    with outgoing.open(info, 'w') as stream:
        # open has now written the original local-header representation.
        # Restore zero attributes before central serialization, and retain bit3
        # so the original close path emits the actual data descriptor.
        info.flag_bits = original_flags
        info.external_attr = original_attributes
        need(info.flag_bits in (0x800, 0x808), 'Music ZIP writer flags escaped admitted layouts')
        need(stream.write(payload) == len(payload), 'Music exact ZIP write was incomplete')
    need(info.flag_bits == original_flags and info.external_attr == original_attributes,
         'Music ZIP writer changed protected flag/attribute metadata')

def _preserve_music(args, context, raw_path, work):
    raw_path, work = plain(raw_path), plain(work)
    need(work.parent == plain(args.work_dir) and raw_path == work/'unsigned.apk',
         'Preservation input escaped original producer working child')
    for binding in context['protected']:
        read(binding)
    raw_before = digest_file(raw_path)
    raw_stat = raw_path.stat()
    capture_raw = read(context['contract']['capture'])
    capture = json_bytes(capture_raw)
    need(type(capture) is dict and set(capture) == {'schemaVersion', 'stockApkSha256',
         'stockArscSha256', 'files'} and type(capture['files']) is dict,
         'Exact admitted existing stock capture required')
    parser = context['parser']
    pure = context['pure']
    need(parser.__file__ == str(checked(P, context['contract']['parserModule']['path'])), 'Pure parser source changed')
    output, report_path = work/'unsigned-resource-preserved.apk', work/'resource-preservation.json'
    need(not output.exists() and not report_path.exists(), 'Preservation output already exists')
    before_files, after_files, expected_metadata = {}, {}, {}
    with zipfile.ZipFile(plain(args.original_apk)) as stock, zipfile.ZipFile(raw_path) as compiled:
        old_rows, raw_rows = members(stock), members(compiled)
        required = {'resources.arsc', 'AndroidManifest.xml'}
        need(required <= set(old_rows) & set(raw_rows)
             and all(not old_rows[name].is_dir() and not raw_rows[name].is_dir()
                     for name in required), 'Actual stock/compiled table and Manifest required')
        stock_res = {name for name, row in old_rows.items()
                     if name.startswith('res/') and not row.is_dir()}
        compiled_res = {name for name, row in raw_rows.items()
                        if name.startswith('res/') and not row.is_dir()}
        need(stock_res == set(capture['files']) and len(stock_res) == 3475,
             'Capture must enumerate every actual stock resource file')
        captured = {name: stock.read(old_rows[name]) for name in stock_res}
        actual_compiled = {name: compiled.read(raw_rows[name]) for name in compiled_res}
        actual_manifest = stock.read(old_rows['AndroidManifest.xml'])
        need(actual_manifest == context['stockManifestBytes'],
             'Actual original stock Manifest differs from independent admitted bytes')
        restored = pure.preserve_music_stock_resources(
            context['contract']['profile'], args.enhancement_id,
            stock.read(old_rows['resources.arsc']), compiled.read(raw_rows['resources.arsc']),
            captured, capture_raw, context['contract']['capture']['sha256'],
            actual_manifest, context['contract']['stockManifest']['sha256'], actual_compiled)
        fields = {'arscBytes', 'manifestBytes', 'resourceFiles', 'compiledOnlyRemovals',
                  'stockOnlyAdditions', 'existingResourceWrites', 'fileBindings', 'proof'}
        need(type(restored) is dict and set(restored) == fields,
             'Exact Music pure restoration result required')
        resources = restored['resourceFiles']
        need(type(resources) is dict and set(resources) == stock_res
             and all(resources[name] == captured[name] for name in stock_res)
             and set(restored['compiledOnlyRemovals']) == compiled_res - stock_res
             and len(restored['compiledOnlyRemovals']) == len(compiled_res - stock_res)
             and set(restored['stockOnlyAdditions']) == stock_res - compiled_res
             and len(restored['stockOnlyAdditions']) == len(stock_res - compiled_res)
             and set(restored['existingResourceWrites']) == stock_res & compiled_res
             and len(restored['existingResourceWrites']) == len(stock_res & compiled_res)
             and restored['manifestBytes'] == actual_manifest
             and restored['arscBytes'] == stock.read(old_rows['resources.arsc']),
             'Music output must be the complete exact stock bytes/member set')
        # Preserve and validate the complete original plan FIRST. Only the
        # independently reviewed one-member compiled overlay may then differ.
        need(digest_bytes(captured[context['overlayReview']['member']])
             == context['overlayReview']['stockLayoutSha256'], 'Reviewed stock layout preimage differs')
        overlay = context['overlay']
        restored = overlay.apply_reviewed_overlay(
            restored, actual_compiled, context['overlayReview']['compiledLayoutSha256'],
            lambda payload: context['validator'].validate_layout(payload, context['ids']))
        resources = restored['resourceFiles']
        overlay_member = context['overlayReview']['member']
        need(set(resources) == stock_res
             and all(resources[name] == captured[name] for name in stock_res if name != overlay_member)
             and digest_bytes(resources[overlay_member]) == context['overlayReview']['compiledLayoutSha256'],
             'Only the independently reviewed music layout may differ from stock')
        selected = compiled_res | required
        unselected = set(raw_rows) - selected
        expected_names = unselected | stock_res | required
        need(not stock_res & unselected, 'Resource/non-resource output name collision')
        replacements = dict(resources)
        replacements['resources.arsc'] = restored['arscBytes']
        replacements['AndroidManifest.xml'] = restored['manifestBytes']
        with zipfile.ZipFile(output, 'x') as outgoing:
            outgoing.comment = compiled.comment
            for name, row in raw_rows.items():
                original = compiled.read(row)
                before_files[name] = {'sha256': digest_bytes(original), 'bytes': len(original)}
                if name in selected:
                    continue
                expected_metadata[name] = _zip_metadata(row)
                after_files[name] = before_files[name]
                _write_preserved_member(outgoing, row, original)
            for name in sorted(replacements):
                data, row = replacements[name], copy.copy(old_rows[name])
                if name == overlay_member:
                    # Content changed only for this exact approved member.
                    # Other entry attributes remain stock; CRC/size follow bytes.
                    row.CRC = zlib.crc32(data) & 0xffffffff
                    row.file_size = len(data)
                expected_metadata[name] = _zip_metadata(row)
                after_files[name] = {'sha256': digest_bytes(data), 'bytes': len(data)}
                _write_preserved_member(outgoing, row, data)
        raw_comment = compiled.comment
    with zipfile.ZipFile(output) as checked:
        checked_rows = members(checked)
        need(set(checked_rows) == expected_names and set(after_files) == expected_names
             and checked.comment == raw_comment, 'Music restored exact member set/comment differs')
        for name, fact in after_files.items():
            payload = checked.read(checked_rows[name])
            need({'sha256': digest_bytes(payload), 'bytes': len(payload)} == fact
                 and _zip_metadata(checked_rows[name]) == expected_metadata[name],
                 'Restored archive payload/entry-metadata readback differs')
            if name in unselected:
                need(fact == before_files[name], 'Unapproved DEX/native/assets/other payload change')
            else:
                need(payload == replacements[name], 'Restored resource/Manifest bytes differ')
        need({name for name, row in checked_rows.items()
              if name.startswith('res/') and not row.is_dir()} == stock_res,
             'Output resource namespace differs from exact original stock')
    current_stat = raw_path.stat()
    need((raw_stat.st_dev, raw_stat.st_ino, raw_stat.st_size, raw_stat.st_mtime_ns)
         == (current_stat.st_dev, current_stat.st_ino, current_stat.st_size, current_stat.st_mtime_ns)
         and digest_file(raw_path) == raw_before, 'Raw unsigned input changed')
    for binding in context['protected']:
        read(binding)
    report = {'schemaVersion': 1, 'kind': 'unsigned-music-reviewed-layout-overlay-facts',
              'decision': 'proposal-only-awaiting-independent-verification', 'buildId': args.build_id,
              'contract': context['binding'], 'profile': context['contract']['profile'],
              'stock': context['contract']['stock'], 'capture': context['contract']['capture'],
              'stockManifest': context['contract']['stockManifest'],
              'musicComponents': context['musicComponents'], 'pureModule': context['contract']['pureModule'], 'pureReview': context['contract']['pureReview'],
              'raw': {'path': str(raw_path), 'sha256': raw_before},
              'restored': {'path': str(output), 'sha256': digest_file(output)},
              'fileBindings': restored['fileBindings'], 'proof': restored['proof'],
              'overlayReview': context['contract']['overlayReview'], 'overlayTools': list(context['contract']['overlayTools'].values()),
              'stockResourceExceptions': [overlay_member], 'otherResourcesExactStock': True,
              'rawMembers': before_files, 'restoredMembers': after_files,
              'compiledOnlyRemovals': restored['compiledOnlyRemovals'],
              'stockOnlyAdditions': restored['stockOnlyAdditions'],
              'manifestExactStock': True, 'arscExactStock': True, 'resMemberSetExactStock': True,
              'unselectedPayloadsAndEntryMetadataUnchanged': True,
              'rawUnsignedUnchanged': True, 'runtimeVerified': False, 'releaseReady': False}
    with report_path.open('xb') as stream:
        stream.write((json.dumps(report, ensure_ascii=False, sort_keys=True, indent=2)+'\n').encode('utf-8'))
    return output, {'path': str(report_path), 'sha256': digest_file(report_path)}
