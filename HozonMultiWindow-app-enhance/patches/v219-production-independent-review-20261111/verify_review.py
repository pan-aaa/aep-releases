"""Read-only validation of this real production review; never run producer code."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import struct
import sys
import zlib

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
P_NAME = 'patches/sr-routing-release-tools-preparation-r3-20261111/execution/production-verification.json'
FIXED_P = 'a7a64c849405a6e6fa17deb2285121e53d70260e1f628f96f9705a02f3bb3c3a'
FIXED_TOOL = '719d0431c268c32579210371339fd9fc1adc0f98c2cf871000fbdea498f988ab'
FIXED_G = '302346f23f14120b2e263f4387b3686d994ae2d105024814e9fca942f0d84510'
FIXED_C = '16d2ec7b9bf8a589cb2ac47d03a0222404e1dcf97691bd9c9627f7aa0d2ff484'
FIXED_POINTER = 'a62fce7cd60a6da305e0391fed5b9a413e44216bb5a647aeb869aa2155f21c25'
EXCLUDED = {'SHA256.json', 'SEAL.json'}


def need(ok, why):
    if not ok:
        raise ValueError(why)


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def sha(path):
    return digest(path.read_bytes())


def load(path):
    def unique(pairs):
        value = {}
        for key, item in pairs:
            need(key not in value, 'Duplicate JSON key: ' + key)
            value[key] = item
        return value
    return json.loads(path.read_bytes(), object_pairs_hook=unique)


def path_at(base, name):
    need(isinstance(name, str) and name and not name.startswith('/') and ':' not in name
         and '\\' not in name and not set(name.split('/')) & {'', '.', '..'}, 'Unsafe path: ' + str(name))
    result = base / name
    need(result.resolve().is_relative_to(base.resolve()), 'Path escaped base')
    for item in (result, *result.parents):
        need(not item.is_symlink() and not getattr(item, 'is_junction', lambda: False)(), 'Linked evidence path')
        if item == base:
            break
    return result


def hash_map(value, label):
    need(isinstance(value, dict) and value, label + ' is empty or not an object')
    for name, expected in value.items():
        path_at(ROOT, name)
        need(isinstance(expected, str) and re.fullmatch('[0-9a-f]{64}', expected), label + ' has invalid digest')


def snapshot(name, pins):
    need(name in pins, 'Missing source snapshot: ' + name)
    return path_at(HERE, pins[name]['snapshot'])


def inventory():
    result = {}
    decoded = ROOT / 'target/decoded'
    for path in sorted(decoded.rglob('*')):
        name = path.relative_to(decoded)
        if path.is_file() and not set(name.parts) & {'build', 'dist', '__pycache__'}:
            result['target/decoded/' + name.as_posix()] = sha(path)
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        for path in sorted((ROOT / folder).rglob(pattern)):
            result[path.relative_to(ROOT).as_posix()] = sha(path)
    return dict(sorted(result.items()))


def binary_classes(path):
    raw = path.read_bytes()
    need(len(raw) >= 112 and raw[:4] == b'dex\n' and raw[7] == 0, 'Invalid binary DEX')
    integer = lambda at: struct.unpack_from('<I', raw, at)[0]
    need(integer(32) == len(raw) and integer(36) == 112 and integer(40) == 0x12345678, 'Wrong binary DEX header')
    need(integer(8) == zlib.adler32(raw[12:]) & 0xffffffff
         and raw[12:32] == hashlib.sha1(raw[32:]).digest(), 'Broken binary DEX checksum/signature')
    strings = []
    for index in range(integer(56)):
        at = integer(integer(60) + 4 * index)
        while raw[at] & 0x80:
            at += 1
        at += 1
        strings.append(raw[at:raw.index(b'\0', at)])
    types = [strings[integer(integer(68) + 4 * index)] for index in range(integer(64))]
    classes = [types[integer(integer(100) + 32 * index)].decode('ascii') for index in range(integer(96))]
    need(len(classes) == len(set(classes)), 'Duplicate binary class_defs')
    return sorted(classes)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--preseal', action='store_true')
    parser.add_argument('--live-production', action='store_true')
    parser.add_argument('--expect-manifest')
    options = parser.parse_args()
    manifest_sha = None
    payload = None
    if options.preseal:
        need(not (HERE / 'SHA256.json').exists() and not (HERE / 'SEAL.json').exists(), 'Already sealed')
        need(options.expect_manifest is None, 'Cannot pin an unsealed manifest')
    else:
        manifest = load(HERE / 'SHA256.json')
        seal = load(HERE / 'SEAL.json')
        manifest_sha = sha(HERE / 'SHA256.json')
        if options.expect_manifest is not None:
            need(manifest_sha == options.expect_manifest, 'Receipt manifest digest mismatch')
        need(manifest['algorithm'] == 'SHA-256' and manifest['exclusions'] == sorted(EXCLUDED), 'Wrong manifest contract')
        need(seal['manifestSha256'] == manifest_sha and seal['reviewSha256'] == sha(HERE / 'REVIEW.json'), 'Wrong seal binding')
        payload = manifest['files']
        actual = {p.relative_to(HERE).as_posix() for p in HERE.rglob('*') if p.is_file()
                  and p.relative_to(HERE).as_posix() not in EXCLUDED}
        need(actual == set(payload), 'Unexpected/missing sealed payload')
        for name, row in payload.items():
            raw = path_at(HERE, name).read_bytes()
            need(row == {'bytes': len(raw), 'sha256': digest(raw)}, 'Changed sealed payload: ' + name)
        need(seal['payloadFiles'] == len(payload) and seal['payloadBytes'] == sum(x['bytes'] for x in payload.values()),
             'Seal totals differ')
        need(seal['reviewStatus'] == 'passed' and seal['finalReleaseReview'] is True and seal['findings'] == 0
             and seal['releaseApproved'] is False and seal['runtimeVerified'] is False and seal['srRecoveryProven'] is False,
             'Wrong review seal decision')

    review = load(HERE / 'REVIEW.json')
    result = load(HERE / 'AUDIT-RESULT.json')
    need(review['status'] == 'passed' and review['finalReleaseReview'] is True and review['revision'] == 'V2.0.19',
         'Not a real passed final production review')
    for axis in ['standards', 'spec', 'tools']:
        need(review[axis] == {'status': 'passed', 'findingCount': 0, 'findings': []}, 'Open review axis')
    need(review['findings'] == [] and review['productionVerificationSha256'] == FIXED_P, 'Wrong final decision/production')
    hash_map(review['inputs'], 'inputs')
    hash_map(review['artifacts'], 'artifacts')
    need(not review['inputs'].keys() & review['artifacts'].keys(), 'Artifacts overlap mutable production inputs')
    for name, expected in review['artifacts'].items():
        need(sha(path_at(ROOT, name)) == expected, 'Review artifact changed: ' + name)

    pins = load(HERE / 'SOURCE-PINS.json')
    need(len(pins) == result['sourceSnapshots'] == 1101, 'Snapshot count changed')
    for name, row in pins.items():
        path_at(ROOT, name)
        need(row['snapshot'] == 'inputs/' + name, 'Snapshot path mapping differs')
        raw = snapshot(name, pins).read_bytes()
        need(row['bytes'] == len(raw) and row['sha256'] == digest(raw), 'Source snapshot bytes changed: ' + name)
    p = load(snapshot(P_NAME, pins))
    need(sha(snapshot(P_NAME, pins)) == FIXED_P and p['status'] == 'passed', 'Wrong pinned P')
    need(review['inputs'] == p['inputs'] == load(HERE / 'ACTUAL-INPUTS.json') and len(p['inputs']) == 14645,
         'Review/P/actual historical inventories differ')
    before = load(HERE / 'BASELINE-INPUTS.json')
    need(len(before) == 14634 and not before.keys() - p['inputs'].keys()
         and len(p['inputs'].keys() - before.keys()) == 11, 'Baseline/new input mismatch')
    delta = {name: {'beforeSha256': before.get(name), 'afterSha256': p['inputs'][name]}
             for name in sorted(before.keys() | p['inputs'].keys()) if before.get(name) != p['inputs'].get(name)}
    need(len(delta) == 22 and delta == load(HERE / 'EXACT-PRODUCTION-DELTA.json') == p['changedProductionFiles'],
         'Exact production delta mismatch')
    g_ref, c_ref, pointer_ref = p['featureGeneration'], p['combinedVerification'], p['combinedPointer']
    need(g_ref['sha256'] == FIXED_G and c_ref['sha256'] == FIXED_C
         and pointer_ref['sha256'] == FIXED_POINTER and p['candidateToolManifestSha256'] == FIXED_TOOL, 'Wrong fixed receipt chain')
    g, c = [load(snapshot(x['report'], pins)) for x in [g_ref, c_ref]]
    need(load(snapshot(pointer_ref['report'], pins)) == {'status': 'passed', 'report': c_ref['report'], 'sha256': FIXED_C}
         and c['featureReport'] == g_ref['report'] and c['featureReportSha256'] == FIXED_G, 'Broken actual report pointer')
    run = Path(P_NAME).parent.as_posix()
    tool = Path(run).parent.as_posix()
    combined_dex = str(Path(c_ref['report']).parent / 'combined.dex').replace('\\', '/')
    core = {P_NAME: FIXED_P, run + '/RECEPTION.json': p['receptionSha256'], tool + '/SHA256.json': FIXED_TOOL,
            g_ref['report']: FIXED_G, c_ref['report']: FIXED_C, pointer_ref['report']: FIXED_POINTER,
            combined_dex: c['assembledDexSha256']}
    for row in g['dex']:
        need(row['path'] not in core or core[row['path']] == row['sha256'], 'Core digest conflict')
        core[row['path']] = row['sha256']
    need(core == load(HERE / 'CORE-ARTIFACTS.json') and len(core) == result['mandatoryCoreArtifacts'] == 8,
         'Incomplete mandatory core set')
    for name, expected in core.items():
        need(review['artifacts'].get(name) == expected and sha(path_at(ROOT, name)) == expected
             and sha(snapshot(name, pins)) == expected, 'Unbound mandatory original core: ' + name)

    for key, expected in {'findings': 0, 'actualInputs': 14645, 'baselineInputs': 14634, 'changedInputs': 22, 'newInputs': 11,
                          'preservedInputs': 14623, 'directTargets': 8, 'hostFiles': 4, 'selectedHostMethods': 9,
                          'addedHelpers': 12, 'unchangedHostMethods': 114, 'javaSources': 36, 'generatedClasses': 144,
                          'actualBinaryGeneratedClasses': 144, 'actualBinaryCombinedClasses': 295,
                          'sourceSmaliFiles': 11249, 'protectedOemHosts': 81, 'cumulativeAbiScopeEntries': 282,
                          'historicalAllowlistEntries': 180, 'sourceSealsVerified': 10,
                          'actualExistingCommandRecords': 11, 'realPositiveSamples': 0}.items():
        need(type(result[key]) is int and result[key] == expected, 'Audit count mismatch: ' + key)
    for key in ['candidateOrProducerExecutedByReviewer', 'generationRerun', 'assemblyRerun', 'approvalExecuted',
                'freezeExecuted', 'unitTestsRun', 'finalAPKAccepted', 'aepAccepted', 'deviceOperations', 'gitExecuted',
                'runtimeVerified', 'srRootCauseProven', 'srRecoveryProven']:
        need(result[key] is False, 'Incorrect reviewer/runtime boundary')
    command = load(HERE / 'commands/independent-production-audit/COMMAND.json')
    need(command['exitCode'] == 0 and command['cwd'].replace('\\', '/') == ROOT.as_posix()
         and command['argv'][1:4] == ['-X', 'utf8', '-B']
         and Path(command['argv'][-1]).resolve() == HERE / 'audit_production.py', 'Wrong independent audit command')
    for channel in ['stdout', 'stderr']:
        raw = path_at(HERE, command[channel]['path']).read_bytes()
        need(len(raw) == command[channel]['bytes'] and digest(raw) == command[channel]['sha256'], 'Audit command log changed')
    need(load(path_at(HERE, command['stdout']['path'])) == result
         and path_at(HERE, command['stderr']['path']).stat().st_size == 0, 'Audit actual output mismatch')
    commands = load(HERE / 'COMMAND-EVIDENCE.json')
    need(len(commands) == 11 and sum(x['stage'] == 'generation' for x in commands) == 9
         and sum(x['stage'] == 'combined' for x in commands) == 2
         and all(x['exitCode'] == 0 for x in commands), 'Original generation/combined command failure')
    for item in commands:
        for channel in ['stdout', 'stderr']:
            row = item[channel]
            raw = snapshot(row['path'], pins).read_bytes()
            need(len(raw) == row['bytes'] and digest(raw) == row['sha256'], 'Original command log bytes changed')
    binary_rows = load(HERE / 'BINARY-DEX-REVIEW.json')
    expected_binary = {row['path']: sorted(row['classes']) for row in g['dex']}
    expected_binary[combined_dex] = None
    need({x['path'] for x in binary_rows} == set(expected_binary) and len(binary_rows) == len(expected_binary),
         'Wrong binary evidence set')
    for row in binary_rows:
        classes = binary_classes(snapshot(row['path'], pins))
        need(classes == row['classes'] and row['headerChecksumAndSignatureValid'] is True
             and row['duplicateClassDefs'] == 0 and row['sha256'] == core[row['path']], 'Binary readback changed')
        if expected_binary[row['path']] is not None:
            need(classes == expected_binary[row['path']], 'Generated class_defs differs')
        else:
            need(len(classes) == c['checkedClasses'] == 295, 'Combined class_defs count differs')
    plan_name = 'metadata/release-plan.json'
    plan = load(snapshot(plan_name, pins))
    need(plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.19'
         and plan['previousRecord'] == p['previousRecord'] and plan['featureGeneration'] == g_ref, 'Wrong preapproval plan')
    if options.live_production:
        need(inventory() == review['inputs'], 'Actual production drift since independent review')
        need(load(ROOT / plan_name)['reviewed'] is False, 'Already approved')
        for forbidden in ['REVIEW-RECEIPT.json', 'FREEZE.json']:
            need(not (ROOT / run / forbidden).exists(), 'Already approved/frozen')
        for name, row in pins.items():
            need(sha(path_at(ROOT, name)) == row['sha256'], 'Live source evidence drift: ' + name)
        external = load(HERE / 'EXTERNAL-TOOL-PINS.json')
        need(len(external) == result['externalToolBinariesRehashed'] == 9, 'External tool pin count')
        for name, expected in external.items():
            need(sha(Path(name)) == expected, 'External tool drift')
    print(json.dumps({'status': 'verified', 'mode': 'preseal' if options.preseal else 'sealed',
                      'manifestSha256': manifest_sha, 'reviewSha256': sha(HERE / 'REVIEW.json'),
                      'payloadFiles': len(payload) if payload is not None else None,
                      'payloadBytes': sum(x['bytes'] for x in payload.values()) if payload is not None else None,
                      'standardsFindings': 0, 'specFindings': 0, 'toolsFindings': 0,
                      'productionInputs': len(review['inputs']), 'mandatoryCoreArtifacts': len(core),
                      'reviewArtifacts': len(review['artifacts']), 'sourceSnapshots': len(pins),
                      'liveProductionVerified': options.live_production, 'producerExecuted': False,
                      'runtimeVerified': False, 'srRecoveryProven': False, 'realPositiveSamples': 0}, ensure_ascii=False))


if __name__ == '__main__':
    main()
