"""Read-only fixed-manifest verification of a verification-only independent tools review."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CAND = 'patches/v219-const16-verifier-candidate-20261111'
CAND_SHA = '20a3a4f291338185a386642ebc36bad215466c392d42d69ca8d92fe3784368d2'
BASE = 'patches/sr-routing-release-tools-preparation-r3-20261111/execution/FREEZE.json'
BASE_SHA = 'fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e'
FAILED = 'patches/v219-sr-routing-diagnostics-release-20261111'
FAILED_SHA = 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19'
ALLOWED = {'scripts/verify_release.py', 'scripts/reverify_release.py'}


def need(ok, why):
    if not ok:
        raise ValueError(why)


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def load(path):
    def unique(pairs):
        result = {}
        for key, value in pairs:
            need(key not in result, 'Duplicate JSON key')
            result[key] = value
        return result
    return json.loads(path.read_bytes(), object_pairs_hook=unique)


def located(base, name):
    need(isinstance(name, str) and name and ':' not in name and '\\' not in name and not name.startswith('/')
         and not set(name.split('/')) & {'', '.', '..'}, 'Unsafe path')
    path = base / name
    need(path.resolve().is_relative_to(base.resolve()), 'Escaped root')
    for item in (path, *path.parents):
        need(not item.is_symlink() and not getattr(item, 'is_junction', lambda: False)(), 'Linked evidence')
        if item == base:
            break
    return path


def verify_rows(base, mapping, row_mode=True):
    def one(item):
        name, row = item
        path = located(base, name)
        raw = path.read_bytes()
        if row_mode:
            need(row == {'bytes': len(raw), 'sha256': digest(raw)}, 'Changed file: ' + name)
        else:
            need(row == digest(raw), 'Changed artifact: ' + name)
    with ThreadPoolExecutor(max_workers=8) as pool:
        list(pool.map(one, mapping.items()))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--preseal', action='store_true')
    parser.add_argument('--expected-sha256')
    parser.add_argument('--check-current-unapplied', action='store_true')
    options = parser.parse_args()
    need(not sys.flags.optimize, 'Do not disable assertions')
    manifest_sha, payload = None, None
    if options.preseal:
        need(not (HERE / 'SHA256.json').exists() and not (HERE / 'SEAL.json').exists()
             and options.expected_sha256 is None, 'Already sealed or wrong preseal mode')
    else:
        need(isinstance(options.expected_sha256, str) and re.fullmatch('[0-9a-f]{64}', options.expected_sha256),
             'Explicit fixed --expected-sha256 required')
        manifest_sha = digest((HERE / 'SHA256.json').read_bytes())
        need(manifest_sha == options.expected_sha256, 'Wrong fixed review manifest')
        manifest, seal = load(HERE / 'SHA256.json'), load(HERE / 'SEAL.json')
        need(manifest['algorithm'] == 'SHA-256' and manifest['exclusions'] == ['SEAL.json', 'SHA256.json'], 'Wrong manifest contract')
        payload = manifest['files']
        actual = {p.relative_to(HERE).as_posix() for p in HERE.rglob('*') if p.is_file()
                  and p.relative_to(HERE).as_posix() not in {'SEAL.json', 'SHA256.json'}}
        need(actual == set(payload), 'Sealed file set differs')
        verify_rows(HERE, payload)
        need(seal['manifestSha256'] == manifest_sha and seal['reviewSha256'] == digest((HERE / 'REVIEW.json').read_bytes())
             and seal['payloadFiles'] == len(payload) and seal['payloadBytes'] == sum(x['bytes'] for x in payload.values()),
             'Seal binding/count differs')
        need(seal['reviewStatus'] == 'passed' and seal['verificationOnlyReview'] is True
             and seal['releaseAccepted'] is False and seal['candidateApplied'] is False, 'Wrong tool-review seal decision')
    review, audit = load(HERE / 'REVIEW.json'), load(HERE / 'AUDIT-RESULT.json')
    need(review['status'] == 'passed' and review['verificationOnlyReview'] is True and review['revision'] == 'V2.0.19'
         and review['releaseAccepted'] is False and review['finalReleaseReview'] is False, 'Wrong independent review type')
    for axis in ['standards', 'spec', 'tools']:
        need(review[axis] == {'status': 'passed', 'findingCount': 0, 'findings': []}, 'Open independent finding')
    need(review['findings'] == [] and review['candidateApplied'] is False
         and review['inputsState'] == 'virtual_inventory_after_exact_two_candidate_tool_replacements',
         'Virtual input boundary is ambiguous')
    pins = load(HERE / 'SOURCE-PINS.json')
    rows = {row['snapshot']: {'bytes': row['bytes'], 'sha256': row['sha256']} for row in pins.values()}
    need(len(rows) == len(pins) == audit['sourceSnapshots'], 'Source snapshot set/count differs')
    verify_rows(HERE, rows)
    def snapshot(name):
        need(name in pins, 'Missing source proof snapshot: ' + name)
        return located(HERE, pins[name]['snapshot'])
    actual_inputs, virtual = [load(HERE / name) for name in ['ACTUAL-UNAPPLIED-INPUTS.json', 'VIRTUAL-APPLIED-INPUTS.json']]
    base = load(snapshot(BASE))
    need(digest(snapshot(BASE).read_bytes()) == BASE_SHA and actual_inputs == base['inputs'] and len(actual_inputs) == 14645,
         'Actual old input inventory differs')
    contract = load(snapshot(CAND + '/CANDIDATE.json'))
    need(set(contract['changes']) == ALLOWED and review['changes'] == contract['changes'], 'Wrong two-file scope')
    computed = dict(actual_inputs)
    for name, row in contract['changes'].items():
        need(row['beforeSha256'] == actual_inputs[name]
             and digest(snapshot(CAND + '/before/' + name).read_bytes()) == row['beforeSha256']
             and digest(snapshot(CAND + '/candidate/' + name).read_bytes()) == row['afterSha256'], 'Before/after tool proof differs')
        computed[name] = row['afterSha256']
    need(computed == virtual == review['inputs'] and len(computed) == 14645
         and {name for name in actual_inputs if actual_inputs[name] != virtual[name]} == ALLOWED, 'Virtual post-apply inventory differs')
    need(review['baseFreeze'] == {'path': BASE, 'sha256': BASE_SHA}
         and review['candidateManifest'] == {'path': CAND + '/SHA256.json', 'sha256': CAND_SHA}
         and review['buildId'] == 'multiwindow-05.33.33-20261111-022802529', 'Wrong review contract binding')
    need(digest(snapshot(CAND + '/SHA256.json').read_bytes()) == CAND_SHA
         and digest((ROOT / CAND / 'SHA256.json').read_bytes()) == CAND_SHA, 'Candidate manifest drift')
    candidate_manifest = load(snapshot(CAND + '/SHA256.json'))
    need(candidate_manifest['scope'] == 'verification-only-candidate' and candidate_manifest['releaseAccepted'] is False
         and len(candidate_manifest['files']) == 405, 'Wrong sealed candidate scope/count')
    original_failure = snapshot(FAILED + '/FAILED-SHA256.json')
    need(digest(original_failure.read_bytes()) == FAILED_SHA and digest((ROOT / FAILED / 'FAILED-SHA256.json').read_bytes()) == FAILED_SHA,
         'Original failure seal changed')
    mandatory = {CAND + '/SHA256.json': CAND_SHA, CAND + '/CANDIDATE.json': digest(snapshot(CAND + '/CANDIDATE.json').read_bytes()),
                 CAND + '/FROZEN-METHOD-COMPARISON.json': digest(snapshot(CAND + '/FROZEN-METHOD-COMPARISON.json').read_bytes()),
                 FAILED + '/FAILED-SHA256.json': FAILED_SHA,
                 FAILED + '/FAILED-RELEASE-RECEIPT.json': '0b7267539f856c0eb8cdfb05aed4b15c1189a1c6868862ca873208248e25dd1d'}
    need(review['artifacts'] and not review['artifacts'].keys() & virtual.keys()
         and all(review['artifacts'].get(name) == value for name, value in mandatory.items()), 'Missing mandatory gate-review artifacts')
    verify_rows(ROOT, review['artifacts'], row_mode=False)
    for key, expected in {'actualInputs': 14645, 'virtualAppliedInputs': 14645, 'candidateChangedInputs': 2,
                          'candidatePayloadFiles': 405, 'candidatePayloadBytes': 16627183, 'verifierAssertsPreserved': 70,
                          'classes': 184, 'methods': 1631, 'originalMismatchingMethods': 5, 'candidateMismatchingMethods': 0,
                          'closedLiteralPairs': 18, 'matchingMethodsRemainMatching': 1626, 'transformedRows': 1794,
                          'realConst16Rows': 1812, 'otherNormalizedLinesChanged': 0, 'originalAuditFiles': 22517,
                          'findings': 0, 'realPositiveSamples': 0}.items():
        need(type(audit[key]) is int and audit[key] == expected, 'Independent count differs: ' + key)
    need(audit['candidateManifestSha256'] == CAND_SHA and audit['baseFreezeSha256'] == BASE_SHA, 'Audit fixed binding')
    for key in ['gateDynamicExecution', 'syntheticOrUnitCasesRun', 'candidateOrProducerImported', 'candidateApplied',
                'releaseAccepted', 'finalVerifierExecuted', 'buildExecuted', 'sameArtifactContinuationExecuted',
                'gitExecuted', 'deviceOperations', 'runtimeVerified', 'srRecoveryProven']:
        need(audit[key] is False, 'Overstated audit action/result')
    command = load(HERE / 'commands/independent-tools-audit/COMMAND.json')
    need(command['exitCode'] == 0 and command['argv'][1:4] == ['-X', 'utf8', '-B']
         and Path(command['argv'][4]).resolve() == HERE / 'audit_tools.py'
         and command['argv'][5:] == ['--candidate-manifest', CAND_SHA]
         and Path(command['cwd']).resolve() == ROOT, 'Wrong actual independent audit command')
    for channel in ['stdout', 'stderr']:
        row = command[channel]
        raw = located(HERE, row['path']).read_bytes()
        need(len(raw) == row['bytes'] and digest(raw) == row['sha256'], 'Actual command output changed')
    need(command['stderr']['bytes'] == 0 and load(located(HERE, command['stdout']['path'])) == audit, 'Independent command did not pass as stated')
    corpus = load(HERE / 'INDEPENDENT-CORPUS.json')
    need(len(corpus['classes']) == 184 and len(corpus['methods']) == 1631 and len(corpus['closedPairs']) == 18
         and len(corpus['transformedRows']) == 1794 and corpus['syntheticCasesRun'] is False, 'Real corpus result differs')
    structure = load(HERE / 'INDEPENDENT-STRUCTURE.json')
    for key in ['onlyConst16AssignmentAndBranchChanged', 'bareMalformedAndOutOfRangeFailClosedByStaticFlow',
                'const4AndHistoricalNormalizerUnchanged', 'historicalRoutesAndPublicRunUnchanged']:
        need(structure[key] is True, 'Structural proof missing')
    state = load(HERE / 'STATE-CHECK.json')
    need(state['originalAuditTree'] == {'sha256': 'eb16f67140149e48b0c93e5103e9d730adec0132a5426191a4ab87dc524141a5', 'files': 22517}
         and state['candidateApplied'] is False and state['actualProductionMatchesOriginalFreeze'] is True,
         'Original audit state changed')
    need(state['virtualInputSetSha256'] == digest(json.dumps(virtual, sort_keys=True, separators=(',', ':')).encode()), 'Virtual inventory digest differs')
    if options.check_current_unapplied:
        verify_rows(ROOT, actual_inputs, row_mode=False)
    print(json.dumps({'status': 'verified_independent_verification_only_review', 'manifestSha256': manifest_sha,
         'reviewSha256': digest((HERE / 'REVIEW.json').read_bytes()), 'payloadFiles': len(payload) if payload else None,
         'payloadBytes': sum(x['bytes'] for x in payload.values()) if payload else None,
         'standardsFindings': 0, 'specFindings': 0, 'toolsFindings': 0, 'virtualAppliedInputs': 14645,
         'actualInputsCheckedUnapplied': options.check_current_unapplied, 'candidateManifestSha256': CAND_SHA,
         'candidateApplied': False, 'verificationOnlyReview': True, 'finalReleaseReview': False,
         'releaseAccepted': False, 'runtimeVerified': False, 'srRecoveryProven': False}, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    main()
