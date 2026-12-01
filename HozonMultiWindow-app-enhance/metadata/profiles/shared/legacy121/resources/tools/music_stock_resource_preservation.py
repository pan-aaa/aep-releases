"""Pure exact-stock resource restoration for old music-enhancement only.

No file, ZIP, process, signing, authority or acceptance operations occur here.
The admitted caller supplies bytes from the same actual unsigned artifact and
independently accepted stock captures; returned maps are an installation plan.
"""
import hashlib
import json

from binary_resource_types_count_ready import parse_arsc

PARSER_SHA256 = '75235ffb2f63679ef288562946645f46d661e4345ef2a99ffe6a35a3fcf9b1fc'
STOCK_APK_SHA256 = '2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'
STOCK_ARSC_SHA256 = '805f45319fc84f534c90f7bd3387e1645a5157eb4dceb05b86c628a633559cb9'
MUSIC_COMPONENTS_SHA256 = '42217a3f164c2ddbabcd4186dac0cd370c9602ba48ef2ab8a28d5eb1def46758'
PROFILE = 'music-enhancement'
ENHANCEMENT_ID = 'com.hozonauto.multiwindow.music-enhancement'
STOCK_FILE_COUNT = 3475
MAX_MEMBERS = 50000
MAX_MEMBER_BYTES = 64 * 1024 * 1024
MAX_RESOURCE_BYTES = 256 * 1024 * 1024


def _need(value, message):
    if not value:
        raise ValueError(message)


def _sha(data):
    _need(type(data) is bytes, 'Actual bytes required')
    return hashlib.sha256(data).hexdigest()


def _pin(value):
    _need(type(value) is str and len(value) == 64
          and all(char in '0123456789abcdef' for char in value),
          'Explicit external lowercase SHA256 required')
    return value


def _member(path):
    _need(type(path) is str and path.startswith('res/')
          and len(path.encode('utf-8')) <= 1024
          and ':' not in path and chr(92) not in path
          and all(ord(char) >= 32 and ord(char) != 127 for char in path)
          and all(part not in ('', '.', '..') for part in path.split('/')),
          'Unsafe or unsupported exact resource member')
    return path


def _json_unique(data):
    _need(type(data) is bytes and 0 < len(data) <= 8 * 1024 * 1024,
          'Bounded actual capture JSON bytes required')

    def pairs(items):
        result = {}
        for key, value in items:
            _need(key not in result, 'Duplicate capture JSON key')
            result[key] = value
        return result

    def constant(value):
        raise ValueError('Non-finite JSON constant rejected')

    return json.loads(data.decode('utf-8'), object_pairs_hook=pairs,
                      parse_constant=constant)


def _payload_map(files):
    _need(type(files) is dict and 0 < len(files) <= MAX_MEMBERS,
          'Bounded actual resource member dictionary required')
    total = 0
    for path, payload in files.items():
        _member(path)
        _need(type(payload) is bytes and 0 < len(payload) <= MAX_MEMBER_BYTES,
              'Bounded nonempty member bytes required')
        total += len(payload)
        _need(total <= MAX_RESOURCE_BYTES, 'Resource payload byte budget exceeded')
    return total


def _file(value):
    typed = value[3]
    if typed[0] != 'scalar' or typed[1][0] != 3:
        return None
    text, styles = typed[1][1]
    if not text.startswith('res/'):
        return None
    _need(not styles, 'Styled resource file locator rejected')
    return _member(text)


def preserve_music_stock_resources(profile, enhancement_id, stock_arsc,
                                   compiled_arsc, captured_old_files,
                                   capture_record_bytes, expected_capture_sha256,
                                   stock_manifest_bytes,
                                   reviewed_stock_manifest_sha256,
                                   compiled_resource_files):
    """Return exact stock bytes/maps and precise compiled-only removals.

    expected_capture_sha256 and reviewed_stock_manifest_sha256 must come from
    the original caller's independently admitted external evidence, not a CLI
    assertion or a digest computed to bless an unreviewed argument. The caller
    binds exact stock APK 2bed, music components 42217 (no resource/Manifest edit),
    this module and parser, and the same actual unsigned ZIP to these arguments.

    Both dictionaries enumerate every actual non-directory res/ ZIP member;
    the caller must check raw member names, duplicates, aliases, unique local
    headers and actual bytes before calling. This pure module cannot establish
    those archive facts. No Full/SR thirteen-resource registry is consumed.
    """
    _need(profile == PROFILE and enhancement_id == ENHANCEMENT_ID,
          'Only exact old music profile and stable identity admitted')
    _need(_sha(stock_arsc) == STOCK_ARSC_SHA256,
          'Exact captured stock30814 ARSC required')
    _need(_sha(capture_record_bytes) == _pin(expected_capture_sha256),
          'Independently admitted stock capture pin differs')
    _need(type(stock_manifest_bytes) is bytes
          and 0 < len(stock_manifest_bytes) <= 8 * 1024 * 1024
          and _sha(stock_manifest_bytes) == _pin(reviewed_stock_manifest_sha256),
          'Separately reviewed original stock Manifest bytes required')
    capture = _json_unique(capture_record_bytes)
    _need(type(capture) is dict
          and set(capture) == {'schemaVersion', 'stockApkSha256',
                              'stockArscSha256', 'files'}
          and type(capture['schemaVersion']) is int
          and capture['schemaVersion'] == 1
          and capture['stockApkSha256'] == STOCK_APK_SHA256
          and capture['stockArscSha256'] == STOCK_ARSC_SHA256
          and type(capture['files']) is dict,
          'Exact existing stock capture schema differs')
    stock_bytes = _payload_map(captured_old_files)
    compiled_bytes = _payload_map(compiled_resource_files)
    _need(len(captured_old_files) == STOCK_FILE_COUNT
          and set(capture['files']) == set(captured_old_files),
          'Exactly all 3475 stock member capture facts required')
    for path, payload in captured_old_files.items():
        fact = capture['files'][path]
        _need(type(fact) is dict and set(fact) == {'sha256', 'bytes'}
              and type(fact['bytes']) is int and fact['bytes'] == len(payload)
              and _sha(payload) == _pin(fact['sha256']),
              'Captured original member length/SHA differs')
    stock, compiled = parse_arsc(stock_arsc), parse_arsc(compiled_arsc)
    _need(stock['fullyConsumed'] is True and compiled['fullyConsumed'] is True
          and stock['package'] == compiled['package']
          and stock['typeNames'] == compiled['typeNames']
          and stock['names'] == compiled['names']
          and set(stock['specs']) == set(compiled['specs'])
          and set(stock['variants']) == set(compiled['variants']),
          'Unapproved resource identity/type/configuration change')
    stock_to_compiled, compiled_to_stock, bindings = {}, {}, []
    for key in sorted(stock['variants']):
        old, new = stock['variants'][key], compiled['variants'][key]
        _need(old[0] == new[0], 'Resource identity changed')
        stock_path, compiled_path = _file(old), _file(new)
        if stock_path is None and compiled_path is None:
            continue
        _need(stock_path is not None and compiled_path is not None,
              'Compiled file locator missing or newly introduced')
        _need(stock_to_compiled.get(stock_path, compiled_path) == compiled_path
              and compiled_to_stock.get(compiled_path, stock_path) == stock_path,
              'Actual ID/config file locator mapping is not bijective')
        stock_to_compiled[stock_path] = compiled_path
        compiled_to_stock[compiled_path] = stock_path
        bindings.append({'id': '0x%08x' % key[0], 'configHex': key[1].hex(),
                         'stockMember': stock_path,
                         'compiledMember': compiled_path})
    stock_paths, compiled_paths = set(stock_to_compiled), set(compiled_to_stock)
    _need(len(stock_paths) == STOCK_FILE_COUNT
          and stock_paths == set(captured_old_files)
          and compiled_paths == set(compiled_resource_files),
          'Actual stock/compiled member dictionaries differ from ARSC locators')
    removed = sorted(compiled_paths - stock_paths)
    added = sorted(stock_paths - compiled_paths)
    # Original stock bytes, not an equality relaxation for compiled metadata.
    # Non-file values/flags and Manifest are restored wholesale from admitted
    # stock; no altered compiled typed values are declared semantically equal.
    return {
        'arscBytes': stock_arsc,
        'manifestBytes': stock_manifest_bytes,
        'resourceFiles': dict(captured_old_files),
        'compiledOnlyRemovals': tuple(removed),
        'stockOnlyAdditions': tuple(added),
        'existingResourceWrites': tuple(sorted(stock_paths & compiled_paths)),
        'fileBindings': bindings,
        'proof': {
            'profile': PROFILE, 'enhancementId': ENHANCEMENT_ID,
            'stockApkSha256': STOCK_APK_SHA256,
            'stockArscSha256': STOCK_ARSC_SHA256,
            'compiledArscSha256': _sha(compiled_arsc),
            'outputArscSha256': STOCK_ARSC_SHA256,
            'stockManifestSha256': reviewed_stock_manifest_sha256,
            'outputManifestSha256': _sha(stock_manifest_bytes),
            'captureSha256': expected_capture_sha256,
            'stockMemberCount': len(stock_paths),
            'compiledMemberCount': len(compiled_paths),
            'stockPayloadBytes': stock_bytes,
            'compiledPayloadBytes': compiled_bytes,
            'oldResourceVariants': len(stock['variants']),
            'fileBindingCount': len(bindings),
            'resourceMembersExactStock': True,
            'outputBytesExactAdmittedStock': True,
            'compiledTypedEquivalenceAccepted': False,
            'actualZipMembershipProvenHere': False,
            'otherEntryPreservationProvenHere': False,
            'executionAuthorized': False,
            'releaseAccepted': False,
        },
    }
