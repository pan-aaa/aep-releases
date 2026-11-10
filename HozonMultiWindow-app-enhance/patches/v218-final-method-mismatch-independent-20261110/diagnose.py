"""Read fixed inputs and existing final extraction; write independent evidence only."""
import argparse
import ast
import datetime
import difflib
import hashlib
import json
from pathlib import Path
import re
import struct
import sys
import zipfile
import zlib

sys.dont_write_bytecode = True
from literal_candidate import normalized_candidate, CONST4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
AUDIT = ROOT / '.work/release-20261110T204757016'
BUILD = 'multiwindow-05.33.33-20261110-204843727'
OWNER = 'Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;'


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def load(path):
    return json.loads(path.read_bytes())


def save(name, data):
    path = HERE / name
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


class Dex:
    """Read only DEX tables and selected real code items; never execute code."""
    def __init__(self, raw):
        self.raw = raw
        assert raw[:8] in (b'dex\n035\0', b'dex\n037\0', b'dex\n038\0', b'dex\n039\0')
        assert self.u32(32) == len(raw) and self.u32(36) == 112 and self.u32(40) == 0x12345678
        assert raw[12:32] == hashlib.sha1(raw[32:]).digest()
        assert self.u32(8) == zlib.adler32(raw[12:]) & 0xffffffff
        self.str_count, self.str_off = self.u32(56), self.u32(60)
        self.type_count, self.type_off = self.u32(64), self.u32(68)
        self.proto_count, self.proto_off = self.u32(72), self.u32(76)
        self.method_count, self.method_off = self.u32(88), self.u32(92)
        self.class_count, self.class_off = self.u32(96), self.u32(100)

    def u32(self, at):
        return struct.unpack_from('<I', self.raw, at)[0]

    def u16(self, at):
        return struct.unpack_from('<H', self.raw, at)[0]

    def leb(self, at, signed=False):
        value = shift = 0
        for _ in range(5):
            byte = self.raw[at]; at += 1
            value |= (byte & 127) << shift; shift += 7
            if byte < 128:
                if signed and byte & 64:
                    value -= 1 << shift
                return value, at
        raise ValueError('Overlong DEX LEB')

    def string(self, index):
        assert 0 <= index < self.str_count
        at = self.u32(self.str_off + index * 4)
        _, at = self.leb(at)
        end = self.raw.index(0, at)
        return self.raw[at:end].decode('ascii')

    def type(self, index):
        assert 0 <= index < self.type_count
        return self.string(self.u32(self.type_off + index * 4))

    def method(self, index):
        assert 0 <= index < self.method_count
        at = self.method_off + index * 8
        owner, proto = self.type(self.u16(at)), self.u16(at + 2)
        name = self.string(self.u32(at + 4))
        assert proto < self.proto_count
        at = self.proto_off + proto * 12
        result, params = self.type(self.u32(at + 4)), self.u32(at + 8)
        parameters = '' if not params else ''.join(self.type(self.u16(params + 4 + i * 2)) for i in range(self.u32(params)))
        return owner, name + '(' + parameters + ')' + result

    def codes(self, owner):
        found = []
        for i in range(self.class_count):
            at = self.class_off + i * 32
            if self.type(self.u32(at)) == owner:
                found.append(self.u32(at + 24))
        assert len(found) == 1 and found[0]
        at = found[0]; counts = []
        for _ in range(4):
            count, at = self.leb(at); counts.append(count)
        for _ in range(counts[0] + counts[1]):
            _, at = self.leb(at); _, at = self.leb(at)
        result = {}
        for count in counts[2:]:
            index = 0
            for _ in range(count):
                delta, at = self.leb(at); index += delta
                access, at = self.leb(at); code, at = self.leb(at)
                method_owner, signature = self.method(index)
                assert method_owner == owner and signature not in result
                result[signature] = dict(methodIndex=index, accessFlags=access, codeOffset=code)
        return result

    def code(self, row):
        at = row['codeOffset']
        registers, incoming, outgoing, tries = struct.unpack_from('<HHHH', self.raw, at)
        debug, size = struct.unpack_from('<II', self.raw, at + 8)
        units = list(struct.unpack_from('<' + 'H' * size, self.raw, at + 16))
        try_at = at + 16 + size * 2 + (2 if tries and size & 1 else 0)
        handler_at = try_at + tries * 8
        regions = []
        for i in range(tries):
            start, length, offset = struct.unpack_from('<IHH', self.raw, try_at + i * 8)
            count, pos = self.leb(handler_at + offset, signed=True)
            handlers = []
            for _ in range(abs(count)):
                type_index, pos = self.leb(pos); address, pos = self.leb(pos)
                handlers.append(dict(type=self.type(type_index), target=address))
            if count <= 0:
                address, pos = self.leb(pos); handlers.append(dict(type=None, target=address))
            regions.append(dict(start=start, length=length, handlers=handlers))
        return dict(**row, registers=registers, incoming=incoming, outgoing=outgoing,
                    codeUnits=units, codeUnitsHex=['%04x' % unit for unit in units],
                    debugOffset=debug, tryRegions=regions)


def collect():
    started = datetime.datetime.now(datetime.timezone.utc).isoformat()
    pins = {}

    def read(path, snapshot=True):
        path = Path(path)
        raw = path.read_bytes()
        key = path.relative_to(ROOT).as_posix()
        if key in pins:
            assert pins[key]['sha256'] == sha(raw)
            return raw
        row = dict(path=key, source=str(path), bytes=len(raw), sha256=sha(raw))
        if snapshot:
            target = HERE / 'sources' / key
            target.parent.mkdir(parents=True, exist_ok=True)
            with target.open('xb') as stream:
                stream.write(raw)
            row['snapshot'] = target.relative_to(HERE).as_posix()
        pins[key] = row
        return raw

    def js(path):
        return json.loads(read(path))

    frozen = js(ROOT / 'patches/v218-mainline-integration-20261110/FREEZE.json')
    config = js(ROOT / 'metadata/local-tools.json')
    baseline = js(ROOT / 'metadata/build-baseline.json')
    for name in ['scripts/verify_release.py', 'scripts/release_contract.py', 'scripts/snapshot_log_methods.py']:
        assert sha(read(ROOT / name)) == frozen['inputs'][name]
    assert sha(read(ROOT / 'metadata/build-baseline.json')) == frozen['inputs']['metadata/build-baseline.json']
    runtime_path = ROOT / config['toolRoot'] / 'scripts/aep_runtime.py'
    runtime_raw = read(runtime_path)
    # Load only the actual pure text functions; importing the final verifier would mutate its audit.
    nodes = [node for node in ast.parse(runtime_raw.decode('utf-8')).body
             if isinstance(node, ast.FunctionDef) and node.name in {'uncomment', 'canonical_smali'}]
    assert len(nodes) == 2
    namespace = {'re': re}
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(runtime_path), 'exec'), namespace)
    canonical = namespace['canonical_smali']
    node = next(n for n in ast.parse(baseline['normalizedSource']).body if isinstance(n, ast.FunctionDef) and n.name == 'normalized')
    namespace = {'re': re, 'canonical_smali': canonical}
    exec(compile(ast.Module(body=[node], type_ignores=[]), 'frozen-normalizedSource', 'exec'), namespace)
    normalized = namespace['normalized']
    with (HERE / 'original_normalized.py').open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(baseline['normalizedSource'])
    sys.path.insert(0, str(ROOT / 'scripts'))
    from snapshot_log_methods import parse_methods
    invocation = js(AUDIT / 'invocation.json')
    build_result = js(AUDIT / 'build-result.json')
    entry = js(AUDIT / 'entry-result.json')
    read(AUDIT / 'verify-console.log')
    read(AUDIT / 'build-console.log')
    assert invocation['buildId'] == build_result['buildId'] == entry['buildId'] == BUILD
    assert build_result['exitCode'] == 0 and entry['finalVerificationExitCode'] == entry['exitCode'] == 1
    record = js(ROOT / 'out' / (BUILD + '.json'))
    apk_path = ROOT / 'out' / record['apk']
    apk_raw = read(apk_path, snapshot=False)
    assert sha(apk_raw) == record['sha256'] == '2395cecf4729b7f77d30dd5f575c28798318eb3ca7a97eaae4c19fb862d7a00e'
    assert len(apk_raw) == record['filesize']
    extracted_dex = read(AUDIT / 'final-extracted/classes2.dex')
    with zipfile.ZipFile(apk_path) as archive:
        assert sha(archive.read('classes2.dex')) == sha(extracted_dex)
    runtime_dex = next(row for row in record['runtime']['dex'] if row['dex'] == 'classes2.dex')
    assert sha(extracted_dex) == runtime_dex['sha256']
    dex = Dex(extracted_dex)
    codes = dex.codes(OWNER)
    selected = {name: dex.code(codes[name]) for name in ['sPositionRequest()V', 'sPositionLayout()V', 'sPositionDetach()V']}
    for signature, value in [('sPositionRequest()V', 1), ('sPositionLayout()V', 3)]:
        row = selected[signature]; units = row['codeUnits']
        assert row['registers'] == 2 and row['incoming'] == 1 and row['outgoing'] == 2
        assert len(units) == 7 and units[0] == value << 12 | 0x12
        assert units[1] == 0x206e and units[3] == 1
        assert dex.method(units[2]) == (OWNER, 'sPosition(I)V')
        assert units[4:] == [0x000e, 0x000d, 0x000e]
        assert row['tryRegions'] == [dict(start=0, length=4, handlers=[dict(type='Ljava/lang/Throwable;', target=5)])]
        row['decodedExactShape'] = [f'const/4 v0, {value}', 'invoke-virtual {v1, v0}, ' + OWNER + '->sPosition(I)V',
                                    'return-void', 'move-exception v0', 'return-void']
    save('DEX-METHODS.json', dict(dexSha256=sha(extracted_dex), apkDexBytesEqualExistingExtraction=True,
                                  dexHeaderSha1AndAdler32Verified=True, methods=selected))

    plan = js(ROOT / invocation['releasePlan'])
    assert sha(read(ROOT / invocation['releasePlan'])) == invocation['releasePlanSha256']
    dep = js(ROOT / 'metadata/logging-generation-dependencies.json')
    hosts = js(ROOT / 'patches/logging-hosts/manifest.json')
    generation = js(ROOT / plan['featureGeneration']['report'])
    assert sha(read(ROOT / plan['featureGeneration']['report'])) == plan['featureGeneration']['sha256']
    paths = [row['path'] for row in dep['generated_smali']]
    paths += ['target/decoded/' + row['path'] for row in hosts['files']]
    paths += ['target/decoded/smali_classes2/com/hozonauto/commonbase/base/BaseApplication.smali',
              'target/decoded/smali_classes2/com/hozonauto/multiwindow/App.smali']
    paths += [row['path'] for row in generation['generated']]
    paths += ['target/decoded/' + row['path'] for row in plan['allowedChanges'] if row['path'].endswith('.smali')]
    paths = list(dict.fromkeys(paths))
    rows, mismatches = [], []
    for source_relative in paths:
        source_raw = read(ROOT / source_relative)
        assert frozen['inputs'][source_relative] == sha(source_raw)
        owner, source_methods = parse_methods(source_raw)
        partition = Path(source_relative).parts[2].replace('smali', 'classes', 1).replace('_classes', '')
        # smali_classes2 -> classes2; smali -> classes.
        partition = 'classes' + Path(source_relative).parts[2].removeprefix('smali').removeprefix('_classes')
        final_relative = AUDIT.relative_to(ROOT) / 'final-extracted' / partition / (owner[1:-1] + '.smali')
        final_raw = read(ROOT / final_relative)
        final_owner, final_methods = parse_methods(final_raw)
        assert owner == final_owner and source_methods.keys() == final_methods.keys()
        row = dict(source=source_relative, final=final_relative.as_posix(), owner=owner,
                   methods=len(source_methods), originalMismatchCount=0, candidateMismatchCount=0)
        for signature, method in source_methods.items():
            original_source = normalized(method['text'], signature)
            original_final = normalized(final_methods[signature]['text'], signature)
            candidate_source = normalized_candidate(method['text'], signature, normalized)
            candidate_final = normalized_candidate(final_methods[signature]['text'], signature, normalized)
            if original_source[0] != original_final[0]:
                row['originalMismatchCount'] += 1
                diff = ''.join(difflib.unified_diff(original_source[0].splitlines(keepends=True),
                                                   original_final[0].splitlines(keepends=True), fromfile='source-normalized', tofile='final-normalized'))
                proof = []
                source_lines, final_lines = original_source[0].splitlines(), original_final[0].splitlines()
                assert len(source_lines) == len(final_lines)
                for index, (left, right) in enumerate(zip(source_lines, final_lines)):
                    if left == right:
                        continue
                    a, b = CONST4.fullmatch(left), CONST4.fullmatch(right)
                    assert a and b and a[1] == b[1], (owner, signature, left, right)
                    left_value = int(a[2], 16 if '0x' in a[2] else 10)
                    right_value = int(b[2], 16 if '0x' in b[2] else 10)
                    assert -8 <= left_value == right_value <= 7
                    proof.append(dict(line=index + 1, source=left, final=right, signedValue=left_value,
                                      opcodeAndRegisterUnchanged=True))
                assert candidate_source[0] == candidate_final[0]
                stem = str(len(mismatches) + 1).zfill(3)
                for suffix, text in [('source.smali', method['text']), ('final.smali', final_methods[signature]['text']),
                                     ('source.normalized', original_source[0]), ('final.normalized', original_final[0]),
                                     ('normalized.diff', diff)]:
                    destination = HERE / 'methods' / (stem + '.' + suffix)
                    destination.parent.mkdir(parents=True, exist_ok=True)
                    with destination.open('x', encoding='utf-8', newline='') as stream:
                        stream.write(text)
                mismatches.append(dict(owner=owner, signature=signature, source=source_relative,
                                       sourceStartLine=method['start_line'], final=final_relative.as_posix(),
                                       finalStartLine=final_methods[signature]['start_line'], proof=proof,
                                       exceptionBranchesRegistersAndAllOtherLinesIdentical=True,
                                       originalPaddingSource=original_source[1], originalPaddingFinal=original_final[1],
                                       candidateEqual=True, evidencePrefix='methods/' + stem))
            if candidate_source[0] != candidate_final[0]:
                row['candidateMismatchCount'] += 1
        rows.append(row)
    assert any(row['owner'] == OWNER and row['signature'] == 'sPositionRequest()V' for row in mismatches)
    for row in pins.values():
        assert sha((ROOT / row['path']).read_bytes()) == row['sha256'], row['path']
    save('SOURCE-PINS.json', dict(sources=list(pins.values())))
    result = dict(status='representation-mismatch-reproduced', buildId=BUILD,
                  originalAudit=AUDIT.relative_to(ROOT).as_posix(), sourceClasses=len(paths),
                  comparedMethods=sum(row['methods'] for row in rows), originalMismatches=mismatches,
                  candidateMismatches=sum(row['candidateMismatchCount'] for row in rows), classSurvey=rows,
                  findingCount=1, findingKind='verifier-literal-representation-false-negative',
                  productionCodeDefectProven=False, completeFinalVerificationPassed=False,
                  sharedFilesChanged=False, fullExtractionsRun=0, buildsRun=0, compilationsRun=0,
                  deviceCommandsRun=0, unitTestsRun=0, srRecoveryProven=False,
                  startedAt=started, endedAt=datetime.datetime.now(datetime.timezone.utc).isoformat())
    save('RESULT.json', result)
    print(json.dumps(dict(status=result['status'], sourceClasses=len(paths), comparedMethods=result['comparedMethods'],
                          originalMismatches=[dict(owner=r['owner'], signature=r['signature'], proof=r['proof']) for r in mismatches],
                          candidateMismatches=result['candidateMismatches'], sourcePins=len(pins)), ensure_ascii=False))


if __name__ == '__main__':
    collect()
