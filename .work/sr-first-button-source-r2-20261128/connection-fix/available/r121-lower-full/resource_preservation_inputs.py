"""Bound lower-only resource preservation input/ZIP adapter; candidate, not authority.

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
from pathlib import Path
from types import SimpleNamespace

P = Path('E:/muwindown/HozonMultiWindow-app-enhance')
SCRIPTS = P / '.tools/app-enhance/scripts'
HERE = Path(__file__).resolve().parent
STOCK_SHA = '2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'
REGISTRY = {'path': 'E:/muwindown/.work/version-portability/入口/整包/resource-verification/INDEX.json',
            'sha256': 'c072edd9eaeb4c8a9b1c9d39aa897a3f718518ad3e1206f49c80087667cd9728'}
PURE = {'path': 'E:/muwindown/.work/version-portability/入口/整包/resource-verification/old_resource_preservation_schema_ready.py',
        'sha256': 'a62dd397948a22f23bfceb7c2e5485546314e08f112affe72be70c2b9ff86450'}
PARSER = {'path': 'E:/muwindown/.work/version-portability/入口/整包/resource-verification/binary_resource_types_count_ready.py',
          'sha256': '75235ffb2f63679ef288562946645f46d661e4345ef2a99ffe6a35a3fcf9b1fc'}
PROFILES = {'full': ('full', 'com.hozonauto.multiwindow', 'E:/muwindown/.work/r121/full-workspace')}
# Actual admitted assembly/INDEX/capture/policy/Manifest evidence is not yet fixed.
# Keys of each future exact profile row: assembly, technicalInputs, capture,
# policyReview, manifestUnchanged. No future producer/authority full SHA belongs
# here or in the resource contract: authority -> contract is one-directional.
ACTUAL_CONTEXTS = {
  "full": {
    "assembly": {"path":"E:/muwindown/.work/sr-first-button-source-r2-20261128/connection-fix/available/R121-FULL-MATERIALIZE-MAINLINE-RECEPTION.json","sha256":"85442a1c8223977493a7a15181032ae5abd0a590aa4c3e3e0ad503647ed4c044"},
    "technicalInputs": {"path":"E:/muwindown/.work/version-portability/metadata/full-package-managed-inputs/r121/technical-inputs.release-firmware-corrected.json","sha256":"e7da4dd1ccd3423d8312ee1c376a7d0217ba81e5b37827d4aa48a4db56719f87"},
    "capture": {
      "path": "E:\\muwindown\\.work\\version-portability\\入口\\整包\\resource-verification\\stock-resource-capture.json",
      "sha256": "5a6a15a97d2da5fe7fceec1de8f90919b3411cbd5caf532f5572c3c2766cc8e1"
    },
    "policyReview": {
      "path": "E:\\muwindown\\.work\\version-portability\\入口\\整包\\resource-verification\\RESOURCE-RESTORATION-POLICY-INDEPENDENT-REVIEW.json",
      "sha256": "2139532436e0f143780f28b4044262dd5f4e550c7c4de31ef2dc10e1bb114fae"
    },
    "manifestUnchanged": {
      "path": "E:\\muwindown\\.work\\version-portability\\入口\\整包\\resource-verification\\RESOURCE-RESTORATION-POLICY-INDEPENDENT-REVIEW.json",
      "sha256": "2139532436e0f143780f28b4044262dd5f4e550c7c4de31ef2dc10e1bb114fae"
    }
  }
}
PURE_REVIEW = {'path': 'E:/muwindown/.work/version-portability/入口/整包/resource-verification/OLD-RESOURCE-PRESERVATION-INDEPENDENT-REVIEW.json',
               'sha256': 'c042a5620dd5955680790cac9eff38bfacae7efa96aa797a14ac51073926c739'}
FULL_OVERLAY_REVIEW = {
  "path": "E:\\muwindown\\.work\\music-revision\\control\\layout-build-hook\\compiled-layout.overlay-review.json",
  "sha256": "a9a4d50e71080919fedb9b0f4a900f1f9d50628006c9247c1a22126a379b1bed"
}
LAYOUT_PROVIDER = Path('E:/muwindown/.work/music-revision/provider')
FULL_OVERLAY_TOOLS = (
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
    need(type(ACTUAL_CONTEXTS) is dict and PURE_REVIEW is not None,
         'Actual resource policy, accepted capture and pure-source review are not fixed')
    binding = {'path': str(plain(args.resource_preservation_contract)),
               'sha256': args.resource_preservation_contract_sha256}
    value = json_bytes(read(binding))
    fields = {'schemaVersion', 'kind', 'profile', 'scopeId', 'workspaceRoot', 'stock',
              'assembly', 'technicalInputs', 'producerScope', 'registry', 'pureModule',
              'parserModule', 'pureReview', 'capture', 'sourceAssets', 'policyReview',
              'manifestUnchanged'}
    need(type(value) is dict and set(value) == fields and type(value['schemaVersion']) is int
         and value['schemaVersion'] == 1 and value['kind'] == 'old-stock30814-resource-preservation',
         'Resource preservation contract shape differs')
    profile = value['profile']
    need(profile in PROFILES and profile in ACTUAL_CONTEXTS, 'Only admitted Full/SR profiles supported')
    scope, identity, root_text = PROFILES[profile]
    root = plain(root_text)
    need(value['scopeId'] == scope and plain(value['workspaceRoot']) == root
         and args.target == 'stock-30814' and args.enhancement_id == identity,
         'Resource scope/root/target/stable identity differs')
    need(not plain(binding['path']).resolve().is_relative_to(root.resolve()), 'External resource contract required')
    need(value['producerScope'] == producer_scope(args, root), 'Actual producer arguments differ')
    need(plain(args.decoded) == root/'target/decoded' and plain(args.output_dir) == root/'out'
         and plain(args.producer_receipt).parent.parent == root/'.work'
         and plain(args.work_dir) == plain('E:/muwindown/.work/r121/bf/build-work')
         and plain(args.sign_work_dir) == plain('E:/muwindown/.work/r121/bf/sign-work'),
         'Resource producer roots escaped original scope')
    need(value['stock'] == {'path': str(plain(args.original_apk)), 'sha256': STOCK_SHA}
         and digest_file(args.original_apk) == STOCK_SHA, 'Exact original stock required')
    fixed = ACTUAL_CONTEXTS[profile]
    need(type(fixed) is dict and set(fixed) == {'assembly', 'technicalInputs', 'capture',
         'policyReview', 'manifestUnchanged'}, 'Actual source admission schema differs')
    need(all(type(fixed[key]) is dict for key in ('assembly', 'technicalInputs')), 'Fresh r121 assembly/technical admission absent')
    for key in fixed:
        need(value[key] == fixed[key], 'Actual resource policy/capture/Manifest evidence differs: '+key)
        read(value[key])
    need(value['registry'] == REGISTRY and value['pureModule'] == PURE
         and value['parserModule'] == PARSER and value['pureReview'] == PURE_REVIEW,
         'Fixed resource module/registry/review differs')
    protected = [binding, value['stock'], REGISTRY, PURE, PARSER, PURE_REVIEW,
                 *[value[key] for key in fixed]]
    protected.extend([FULL_OVERLAY_REVIEW, *FULL_OVERLAY_TOOLS])
    for item in protected:
        read(item)
    registry_raw = read(REGISTRY)
    rows = json_bytes(registry_raw)['resources']
    need(len(rows) == 13 and type(value['sourceAssets']) is list and len(value['sourceAssets']) == 13,
         'Exactly thirteen received sources required')
    expected = [{'id': row['id'], 'path': str(plain(row['source'])), 'sha256': row['sourceSha256']}
                for row in rows]
    need(value['sourceAssets'] == expected, 'Received resource source identity/path/hash differs')
    assets = {}
    for row in expected:
        source = {'path': row['path'], 'sha256': row['sha256']}
        assets[int(row['id'], 16)] = read(source)
        protected.append(source)
    return {'contract': value, 'binding': binding, 'root': root,
            'registryBytes': registry_raw, 'registryRows': rows,
            'sourceBytes': assets, 'protected': protected,
            'overlayReview': json_bytes(read(FULL_OVERLAY_REVIEW))}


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


def preserve_unsigned(args, context, raw_path, work):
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
    parser = tool(PARSER, 'binary_resource_types_count_ready')
    pure = tool(PURE, '_reviewed_old_resource_preservation')
    need(parser.__file__ == str(plain(PARSER['path'])), 'Pure parser source changed')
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
        restored = full_layout_overlay(restored, compiled, raw_rows, captured)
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
    with zipfile.ZipFile(output) as checked:
        checked_rows = members(checked)
        need(set(checked_rows) == set(before_files), 'Resource restoration changed ZIP member set')
        for name, fact in after_files.items():
            payload = checked.read(checked_rows[name])
            need({'sha256': digest_bytes(payload), 'bytes': len(payload)} == fact, 'Restored archive readback differs')
            if name not in replacements:
                need(fact == before_files[name], 'Unapproved DEX/assets/native/other payload change')
        need(all(checked.read(checked_rows[name]) == data for name, data in new_files.items()),
             'Thirteen new compiled resources changed')
    need(digest_file(raw_path) == raw_before, 'Raw unsigned input changed')
    for binding in context['protected']:
        read(binding)
    report = {'schemaVersion': 1, 'kind': 'unsigned-old-resource-preservation-facts',
              'decision': 'proposal-only-awaiting-independent-verification', 'buildId': args.build_id,
              'contract': context['binding'], 'profile': context['contract']['profile'],
              'stock': context['contract']['stock'], 'capture': context['contract']['capture'],
              'pureModule': PURE, 'pureReview': PURE_REVIEW, 'registry': REGISTRY,
              'raw': {'path': str(raw_path), 'sha256': raw_before},
              'restored': {'path': str(output), 'sha256': digest_file(output)},
              'fileBindings': restored['fileBindings'], 'bytePatches': restored['bytePatches'],
              'observation': restored['observation'], 'rawMembers': before_files, 'restoredMembers': after_files,
              'newThirteenUnchanged': True, 'manifestExactStock': True, 'memberSetUnchanged': True,
              'unselectedPayloadsUnchanged': True, 'runtimeVerified': False, 'releaseReady': False}
    report['layoutOverlay'] = {'review': FULL_OVERLAY_REVIEW,
        'member': context['overlayReview']['member'],
        'compiledLayoutSha256': context['overlayReview']['compiledLayoutSha256'],
        'pureObservationIsBeforeOverlay': True}
    with report_path.open('xb') as stream:
        stream.write((json.dumps(report, ensure_ascii=False, sort_keys=True, indent=2)+'\n').encode('utf-8'))
    return output, {'path': str(report_path), 'sha256': digest_file(report_path)}


# Full alone: preserve the complete original restore result, then replace one
# proven compiled locator. This function has no ZIP writer or build authority.
def full_layout_overlay(restored, compiled, raw_rows, captured):
    review = json_bytes(read(FULL_OVERLAY_REVIEW))
    need(type(review) is dict and set(review) == {'schemaVersion', 'kind', 'member',
         'stockLayoutSha256', 'compiledLayoutSha256', 'tools'}
         and review['schemaVersion'] == 1
         and review['kind'] == 'independently-reviewed-music-layout-overlay'
         and review['member'] == 'res/layout/dock_card_item_media.xml'
         and review['stockLayoutSha256'] == '818d79cbc019e5fbe4e24060d0f4bc69c30a9c4ef8de308bef251496c3283be8'
         and review['compiledLayoutSha256'] == 'c1520adbdc1a45e6f91dc72dc6d4b76c76ac774008411fcc3fa7edd09877ed3f'
         and review['tools'] == list(FULL_OVERLAY_TOOLS), 'Exact Full layout proof differs')
    for binding in FULL_OVERLAY_TOOLS:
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
    validator = tool(FULL_OVERLAY_TOOLS[1], '_r121_full_layout_binary')
    validator.validate_layout(payload, json_bytes(read(FULL_OVERLAY_TOOLS[2])))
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