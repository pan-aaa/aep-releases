"""Bound Music-only exact-stock resource/ZIP adapter; candidate, not authority.

Only a separately reviewed source descendant may fill the absent admission
facts below. A CLI contract never supplies its own capture/policy acceptance.
No runner or command-line entry point is provided by this module.
"""
import copy
import hashlib
import importlib.util
import json
import re
import stat
import sys
import zipfile
import zlib
from pathlib import Path
from types import SimpleNamespace

P = Path('E:/muwindown/HozonMultiWindow-app-enhance')
SCRIPTS = P / '.tools/app-enhance/scripts'
HERE = Path(__file__).resolve().parent
STOCK_SHA = '2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'
# New independent reception required. Old components authority is not reused.
MUSIC_COMPONENTS = {
  "path": "E:\\muwindown\\.work\\music-revision\\control\\assembly-data\\metadata\\package-managed-inputs\\COMPONENTS.fresh-layout.json",
  "sha256": "47a1de0b0ca1e007ce4d97aa47a107c682f3970168ba07aa51177b2fad6aba45"
}
PURE = {'path': 'E:/muwindown/.work/version-portability/入口/整包/resource-verification/music_stock_resource_preservation.py',
        'sha256': 'df0f341857a349dac9f60fcc5fb4c3c566fac0b6280e6d998e0ca39006c122c8'}
PARSER = {'path': 'E:/muwindown/.work/version-portability/入口/整包/resource-verification/binary_resource_types_count_ready.py',
          'sha256': '75235ffb2f63679ef288562946645f46d661e4345ef2a99ffe6a35a3fcf9b1fc'}
PROFILES = {'music-enhancement': ('music-enhancement', 'com.hozonauto.multiwindow.music-enhancement', 'E:/muwindown/.work/r121/music-enhancement-workspace')}
# Only a separately independently reviewed source descendant may bind actual
# accepted assembly, technical inputs, capture, policy and stock Manifest.
# Each context has exactly assembly/technicalInputs/capture/policyReview/
# manifestUnchanged/stockManifest; ACTUAL_POLICY is the one accepted policy ref.
# Neither a future producer/authority SHA nor a CLI assertion is an admission.
ACTUAL_CONTEXTS = {
  "music-enhancement": {
    "assembly": {"path":"E:/muwindown/.work/sr-first-button-source-r2-20261128/connection-fix/available/R121-MUSIC-MATERIALIZE-MAINLINE-RECEPTION.json","sha256":"c36d4c2850ada2463a4b3ec267fa8b01278cf1ff2a6f9a1ae0844785afd60f87"},
    "technicalInputs": {"path":"E:/muwindown/.work/music-revision/control/assembly-data/metadata/package-managed-inputs/r121-music/technical-inputs.release-firmware-corrected.json","sha256":"9358641559698c41c06e6eded46ce42be998f5b050c0243e76c77609a23df864"},
    "capture": {
      "path": "E:\\muwindown\\.work\\version-portability\\入口\\整包\\resource-verification\\stock-resource-capture.json",
      "sha256": "5a6a15a97d2da5fe7fceec1de8f90919b3411cbd5caf532f5572c3c2766cc8e1"
    },
    "policyReview": {
      "path": "E:\\muwindown\\.work\\music-revision\\control\\resource-release-next\\RESOURCE-POLICY-CONSUMERS-ACCEPTED-INDEPENDENT-REVIEW.json",
      "sha256": "b67a3b5ca87ce9a09cb8d53c1cbf37d2799e5967d347620da1005805d8886017"
    },
    "manifestUnchanged": {
      "path": "E:\\muwindown\\.work\\music-revision\\control\\resource-release-next\\RESOURCE-POLICY-CONSUMERS-ACCEPTED-INDEPENDENT-REVIEW.json",
      "sha256": "b67a3b5ca87ce9a09cb8d53c1cbf37d2799e5967d347620da1005805d8886017"
    },
    "stockManifest": {
      "path": "E:\\muwindown\\.work\\version-portability\\入口\\整包\\resource-verification\\stock30814-manifest.axml.bin",
      "sha256": "86343e729c1ac255ee548911ae7caa60f488c9039ee5c03c114e3f5f55fd2c5f"
    },
    "overlayReview": {
      "path": "E:\\muwindown\\.work\\music-revision\\control\\layout-build-hook\\compiled-layout.overlay-review.json",
      "sha256": "a9a4d50e71080919fedb9b0f4a900f1f9d50628006c9247c1a22126a379b1bed"
    }
  }
}
ACTUAL_POLICY = {
  "path": "E:\\muwindown\\.work\\music-revision\\control\\resource-release-next\\RESOURCE-POLICY-CONSUMERS-ACCEPTED-INDEPENDENT-REVIEW.json",
  "sha256": "b67a3b5ca87ce9a09cb8d53c1cbf37d2799e5967d347620da1005805d8886017"
}
# Fixed only by a separately reviewed source descendant; never CLI self-admission.
ACTUAL_OVERLAY = {
  "path": "E:\\muwindown\\.work\\music-revision\\control\\layout-build-hook\\compiled-layout.overlay-review.json",
  "sha256": "a9a4d50e71080919fedb9b0f4a900f1f9d50628006c9247c1a22126a379b1bed"
}
PURE_REVIEW = {'path': 'E:/muwindown/.work/version-portability/入口/整包/resource-verification/MUSIC-STOCK-RESOURCE-PRESERVATION-INDEPENDENT-REVIEW.json',
               'sha256': 'f62cf08aa600d98177bd46bfe4a1b62fa598628b6819a5a5803d24b57524a802'}
LAYOUT_INPUT = {'path': 'E:/muwindown/.work/music-revision/control/layout-build-hook/layout_build_inputs.py',
                'sha256': '7e825f0ade27d7d9792ad27ae38749d9b2dc112c4d6222e6377586c4f6ffa1ec'}
LAYOUT_SOURCE = {'path': 'E:/muwindown/.work/music-revision/input/target/decoded/res/layout/dock_card_item_media.xml',
                 'sha256': 'c3fccc783d1f014c29789fc57059cacf55963268ff38957e1e0b354da8697c44'}
LAYOUT_PROVIDER = Path('E:/muwindown/.work/music-revision/provider')
OVERLAY_TOOLS = (
    {'path': str(LAYOUT_PROVIDER/'resource_overlay.py'), 'sha256': 'c421c1238851f9ada368b9da239cefc0fa1c39b1cbff5386ea125a7ed87ccdad'},
    {'path': str(LAYOUT_PROVIDER/'layout_binary.py'), 'sha256': '1f9b45ba2bc139850d5ce53ffe3fdaf13418be28fe75f2ba60a57a1afa422141'},
    {'path': str(LAYOUT_PROVIDER/'original-ids.json'), 'sha256': '207f89834f4a76e7eb9da450613c0d758cfd41ade333b68166d55970d3eee421'},
    {'path': str(LAYOUT_PROVIDER/'revision.json'), 'sha256': '61b1e50b7f1350e21fe52ae7cf5cd5c9bb678e2ce330afe0a9e9f5b11c315090'},
)
MAX_MEMBERS = 50000
MAX_MEMBER_BYTES = 64 * 1024 * 1024
MAX_ARCHIVE_BYTES = 1024 * 1024 * 1024


def need(ok, why):
    if not ok:
        raise ValueError(why)


def digest_bytes(raw):
    return hashlib.sha256(raw).hexdigest()


def digest_file(path):
    with plain(path).open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def plain(value):
    path = Path(value)
    need(path.is_absolute() and '..' not in path.parts, 'Absolute non-traversing path required')
    for item in (path, *path.parents):
        if item.exists() or item.is_symlink():
            need(not item.is_symlink() and not getattr(item, 'is_junction', lambda: False)()
                 and not getattr(item.lstat(), 'st_file_attributes', 0) & stat.FILE_ATTRIBUTE_REPARSE_POINT,
                 'Linked resource input/output refused')
    return path


def json_bytes(raw):
    def pairs(items):
        out = {}
        for key, value in items:
            need(key not in out, 'Duplicate JSON field')
            out[key] = value
        return out
    return json.loads(raw.decode('utf-8'), object_pairs_hook=pairs)


def read(binding):
    need(type(binding) is dict and set(binding) == {'path', 'sha256'}, 'Exact input binding required')
    need(type(binding['sha256']) is str and re.fullmatch('[0-9a-f]{64}', binding['sha256']), 'Input digest required')
    raw = plain(binding['path']).read_bytes()
    need(digest_bytes(raw) == binding['sha256'], 'Protected resource input changed')
    return raw


def tool(binding, name):
    raw = read(binding)
    need(name not in sys.modules, 'Fresh explicit resource module name required')
    module = importlib.util.module_from_spec(importlib.util.spec_from_loader(name, loader=None))
    module.__file__ = str(plain(binding['path']))
    module.__package__ = ''
    sys.modules[name] = module
    try:
        exec(compile(raw, module.__file__, 'exec'), module.__dict__)
    except BaseException:
        del sys.modules[name]
        raise
    return module


def enabled(args):
    path = getattr(args, 'resource_preservation_contract', None)
    sha = getattr(args, 'resource_preservation_contract_sha256', None)
    need(bool(path) == bool(sha), 'Resource preservation CLI must be paired')
    return bool(path)


def producer_scope(args, root):
    return {'workspaceRoot': str(root), 'buildId': args.build_id,
            'audit': str(plain(args.producer_receipt).parent), 'target': args.target,
            'enhancementId': args.enhancement_id, 'decoded': str(plain(args.decoded)),
            'originalApk': str(plain(args.original_apk)), 'metadata': str(plain(args.metadata)),
            'output': str(plain(args.output_dir)), 'work': str(plain(args.work_dir)),
            'sign': str(plain(args.sign_work_dir)), 'receipt': str(plain(args.producer_receipt)),
            'framework': {'path': str(plain(args.framework_source)), 'sha256': args.framework_sha256}}


def load_contract(args):
    need(enabled(args), 'Resource preservation is not selected')
    need(type(ACTUAL_CONTEXTS) is dict and type(ACTUAL_POLICY) is dict
         and type(ACTUAL_OVERLAY) is dict and type(MUSIC_COMPONENTS) is dict,
         'Actual independent Music capture/Manifest/policy admission is not fixed')
    binding = {'path': str(plain(args.resource_preservation_contract)),
               'sha256': args.resource_preservation_contract_sha256}
    value = json_bytes(read(binding))
    fields = {'schemaVersion', 'kind', 'profile', 'scopeId', 'workspaceRoot', 'stock',
              'assembly', 'technicalInputs', 'producerScope', 'musicComponents',
              'pureModule', 'parserModule', 'pureReview', 'capture',
              'stockManifest', 'policyReview', 'manifestUnchanged', 'overlayReview'}
    need(type(value) is dict and set(value) == fields
         and type(value['schemaVersion']) is int and value['schemaVersion'] == 1
         and value['kind'] == 'old-stock30814-music-reviewed-layout-overlay',
         'Exact eighteen-field Music revision preservation contract differs')
    profile = value['profile']
    need(type(profile) is str and profile == 'music-enhancement'
         and set(ACTUAL_CONTEXTS) == {profile}, 'Only exact admitted Music scope supported')
    scope, identity, root_text = PROFILES[profile]
    root = plain(root_text)
    need(value['scopeId'] == scope and plain(value['workspaceRoot']) == root
         and args.target == 'stock-30814' and args.enhancement_id == identity,
         'Music resource scope/root/target/stable identity differs')
    need(not plain(binding['path']).resolve().is_relative_to(root.resolve()),
         'External preservation contract required')
    need(value['producerScope'] == producer_scope(args, root), 'Actual producer arguments differ')
    need(plain(args.decoded) == root/'target/decoded' and plain(args.output_dir) == root/'out'
         and plain(args.producer_receipt).parent.parent == root/'.work'
         and plain(args.work_dir) == plain('E:/muwindown/.work/r121/bm/build-work')
         and plain(args.sign_work_dir) == plain('E:/muwindown/.work/r121/bm/sign-work'),
         'Music producer roots escaped original scope')
    need(value['stock'] == {'path': str(plain(args.original_apk)), 'sha256': STOCK_SHA}
         and digest_file(args.original_apk) == STOCK_SHA, 'Exact original stock required')
    fixed = ACTUAL_CONTEXTS[profile]
    need(type(fixed) is dict and set(fixed) == {'assembly', 'technicalInputs', 'capture',
         'policyReview', 'manifestUnchanged', 'stockManifest', 'overlayReview'},
         'Actual independent Music admission schema differs')
    need(value['policyReview'] == ACTUAL_POLICY,
         'Resource policy must be independently fixed outside the CLI contract')
    need(all(type(fixed[key]) is dict for key in ('assembly', 'technicalInputs')), 'Fresh r121 assembly/technical admission absent')
    for key in fixed:
        need(value[key] == fixed[key], 'Actual Music source admission differs: '+key)
        read(value[key])
    need(value['musicComponents'] == MUSIC_COMPONENTS and value['pureModule'] == PURE
         and value['parserModule'] == PARSER and value['pureReview'] == PURE_REVIEW,
         'Fixed Music components/pure/parser/source review differs')
    need(value['overlayReview'] == ACTUAL_OVERLAY,
         'Layout overlay review must be fixed outside the CLI contract')
    overlay_review = json_bytes(read(ACTUAL_OVERLAY))
    need(type(overlay_review) is dict and set(overlay_review) == {
         'schemaVersion', 'kind', 'member', 'stockLayoutSha256', 'compiledLayoutSha256', 'tools'}
         and overlay_review['schemaVersion'] == 1
         and overlay_review['kind'] == 'independently-reviewed-music-layout-overlay'
         and overlay_review['member'] == 'res/layout/dock_card_item_media.xml'
         and overlay_review['tools'] == list(OVERLAY_TOOLS)
         and all(type(overlay_review[key]) is str and re.fullmatch('[0-9a-f]{64}', overlay_review[key])
                 for key in ('stockLayoutSha256', 'compiledLayoutSha256')),
         'Exact reviewed same-unsigned layout and tools required')
    components = json_bytes(read(MUSIC_COMPONENTS))
    operations = components['decodedOperations']
    need(components['profile'] == profile
         and components['targetBase'] == 'stock-30814-2bed85df'
         and components['stockApkSha256'] == STOCK_SHA
         and type(operations) is list and len(operations) == 30
         and all(type(row) is dict and row['path'].startswith('target/decoded/smali')
                 and row['path'].endswith('.smali') and row['action'] in ('edit', 'add')
                 for row in operations)
         and components['removals'] == [],
         'Received Music components do not authorize resource/Manifest changes')
    protected = [binding, value['stock'], MUSIC_COMPONENTS, PURE, PARSER, PURE_REVIEW,
                 *[value[key] for key in fixed], *OVERLAY_TOOLS, LAYOUT_INPUT, LAYOUT_SOURCE]
    for item in protected:
        read(item)
    return {'contract': value, 'binding': binding, 'root': root,
            'stockManifestBytes': read(value['stockManifest']), 'protected': protected,
            'overlayReview': overlay_review}


def invocation_context(root, audit, invocation, approved):
    command = invocation['command']
    def option(flag):
        need(command.count(flag) == 1 and command.index(flag)+1 < len(command), 'Exact preservation argv required: '+flag)
        return command[command.index(flag)+1]
    need(plain(command[4]) == HERE/'build_aep.py', 'Actual reviewed descendant lower required')
    args = SimpleNamespace(**{key.replace('-', '_'): option('--'+key) for key in
        ('resource-preservation-contract', 'resource-preservation-contract-sha256',
         'build-id', 'target', 'enhancement-id', 'decoded', 'original-apk', 'metadata',
         'output-dir', 'work-dir', 'sign-work-dir', 'producer-receipt', 'framework-source',
         'framework-sha256')})
    context = load_contract(args)
    need(context['root'] == plain(root) and plain(args.producer_receipt).parent == plain(audit),
         'Preservation invocation root/audit differs')
    fact = json_bytes(read(approved['reviewEvidence']))
    reads = fact['supplementalBindings']['reads']
    need(type(reads) is list and context['binding'] in reads,
         'Actual imported release review did not bind preservation input')
    return context


def producer_tools():
    return (HERE/'producer_outputs.py', HERE/'build_aep.py', SCRIPTS/'sign_apk.py')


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

def preserve_unsigned(args, context, raw_path, work):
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
    parser = tool(PARSER, 'binary_resource_types_count_ready')
    pure = tool(PURE, '_reviewed_music_stock_resource_preservation')
    need(parser.__file__ == str(plain(PARSER['path'])), 'Pure parser source changed')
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
        overlay = tool(OVERLAY_TOOLS[0], '_reviewed_music_layout_overlay')
        restored = overlay.apply_pinned_overlay(
            restored, actual_compiled, context['overlayReview']['compiledLayoutSha256'])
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
              'musicComponents': MUSIC_COMPONENTS, 'pureModule': PURE, 'pureReview': PURE_REVIEW,
              'raw': {'path': str(raw_path), 'sha256': raw_before},
              'restored': {'path': str(output), 'sha256': digest_file(output)},
              'fileBindings': restored['fileBindings'], 'proof': restored['proof'],
              'overlayReview': ACTUAL_OVERLAY, 'overlayTools': list(OVERLAY_TOOLS),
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
