"""Seal this independent review after read-only checks of its fixed inputs."""
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timedelta, timezone
from pathlib import Path
import difflib
import hashlib
import json
import sys

sys.dont_write_bytecode = True
assert not sys.flags.optimize
P = Path(__file__).resolve().parent
R = P.parents[1]
C = R / 'patches/car2-lyric-gap-implementation-20261112-r2'
Q = R / 'patches/car2-gap-mainline-root-20261112'
SEAL_PIN = 'e319e18ba80182630e04179321e7c54165716408f324dcd1febda53952c5522b'
MANIFEST_PIN = 'a534e2d4d9654e049c4588551902a65c70200b796ba5d6bef0f8228461ff1f7a'
PREPARATION_PIN = 'de22cb30be1e6677dc07fa7a722caee11ee785e05ee84941da222530eebd6ef4'
EXCLUDED = {'MANIFEST.json', 'SEAL.json', 'POST-SEAL-VERIFICATION.json'}


def sha(path):
    digest = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            digest.update(block)
    return digest.hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    assert '/' not in name and '\\' not in name
    with (P / name).open('w', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def files(folder):
    result = {}
    for path in folder.rglob('*'):
        assert not path.is_symlink(), str(path)
        if path.is_file():
            result[path.relative_to(folder).as_posix()] = path
    return result


def verify_manifest(folder, manifest, excluded):
    actual = files(folder)
    assert set(actual) - excluded == set(manifest), 'Payload set changed'

    def check(item):
        relative, row = item
        path = actual[relative]
        assert path.stat().st_size == row['bytes'], relative
        assert sha(path) == row['sha256'], relative
        return row['bytes']

    with ThreadPoolExecutor(max_workers=8) as pool:
        return sum(pool.map(check, manifest.items()))


def main():
    assert all(not (P / name).exists() for name in EXCLUDED), 'Review already sealed'
    assert sha(C / 'SEAL.json') == SEAL_PIN
    assert sha(C / 'MANIFEST.json') == MANIFEST_PIN
    candidate_seal = read(C / 'SEAL.json')
    assert candidate_seal['manifestSha256'] == MANIFEST_PIN
    candidate_manifest = read(C / 'MANIFEST.json')['files']
    candidate_bytes = verify_manifest(C, candidate_manifest, {
        'MANIFEST.json', 'SEAL.json', 'POST-SEAL-VERIFICATION.json', 'SEAL-VERIFICATION.json'})
    assert len(candidate_manifest) == candidate_seal['files'] == 1052
    assert candidate_bytes == 19142341

    result = read(P / 'RESULT.json')
    audit = read(P / 'R2-AUDIT-RESULT.json')
    closure = read(P / 'F2-CLOSURE.json')
    assert audit['status'] == 'passed'
    assert closure['status'] == 'closed' and closure['finding'] == 'F2/P2'
    assert result['findings'] == []
    assert result['standards']['openFindings'] == result['spec']['openFindings'] == 0
    assert set(result['closedFindings']) == {'F1/P2', 'F2/P2'}
    assert result['mainMayIntegrate'] and result['mainMayProceedToUnifiedGeneration']
    assert result['rootCorrectedPreparationSha256'] == PREPARATION_PIN
    assert not result['authorErroneousCaptureNewFileRowMayBeApplied']
    assert not result['releaseApproved'] and not result['finalWholeReleaseApproved']
    assert not result['visualRuntimeVerified'] and not result['pauseRetentionRuntimeVerified']
    assert result['authorSealSha256'] == audit['authorSealSha256'] == SEAL_PIN
    assert result['authorManifestSha256'] == audit['authorManifestSha256'] == MANIFEST_PIN

    for relative, expected in closure['rootPins'].items():
        assert sha(Q / relative) == expected, relative
    preparation = read(Q / 'PREPARATION.json')
    assert sha(Q / 'PREPARATION.json') == PREPARATION_PIN
    assert preparation['authorSealSha256'] == SEAL_PIN
    assert preparation['authorManifestSha256'] == MANIFEST_PIN
    assert preparation['reviewedF2Sha256'] == sha(P / 'F2-CAPTURE-PREIMAGE.json')
    assert preparation['correctedDiffSha256'] == sha(P / 'capture_music_monitor.actual-preimage.diff')
    assert len(preparation['files']) == 10
    existing = new = 0
    for row in preparation['files']:
        source, destination = R / row['source'], R / row['path']
        assert source == C / row['candidate']
        assert row['path'] == row['productionPath']
        assert sha(source) == row['afterSha256'], row['source']
        if row['beforeSha256'] is None:
            assert not destination.exists(), row['path']
            new += 1
        else:
            snapshot = Q / 'before' / row['path']
            assert sha(destination) == sha(snapshot) == row['beforeSha256'], row['path']
            actual_diff = ''.join(difflib.unified_diff(
                snapshot.read_text(encoding='utf-8').splitlines(True),
                source.read_text(encoding='utf-8').splitlines(True),
                fromfile=row['path'], tofile='accepted-r2/' + row['path'])).encode('utf-8')
            diff_path = Q / row['rootActualDiff']
            assert diff_path.read_bytes() == actual_diff
            assert sha(diff_path) == row['rootActualDiffSha256']
            existing += 1
    assert (existing, new) == (8, 2)

    evidence = read(P / 'CODE-EVIDENCE-R2.json')
    assert evidence['missing'] == [] and len(evidence['anchors']) == 64
    for relative, expected in evidence['sourceHashes'].items():
        assert sha(C / relative) == expected, relative
    for anchor in evidence['anchors']:
        lines = (C / anchor['path']).read_text(encoding='utf-8').splitlines()
        actual_hits = [{'line': i + 1, 'text': line} for i, line in enumerate(lines)
                       if anchor['needle'] in line]
        assert actual_hits == anchor['hits'], anchor['needle']
    assert sha(P / 'PRESEAL-FINDINGS.md') == evidence['originalF1EvidenceSha256']
    assert sha(R / 'patches/car2-lyric-gap-followup-plan-root-20261112/PLAN.md') == evidence['planSha256']
    base = read(C / 'CURRENT-BASE-RECEIPT.json')
    assert len(base['inputs']) == 77
    for row in base['inputs']:
        assert sha(Path(row['source'])) == sha(C / row['snapshot']) == row['sha256'], row['source']
    compile_evidence = read(P / 'R2-COMPILE-AND-READBACK.json')
    offline_evidence = read(P / 'R2-METHODS-AND-OFFLINE.json')
    assert sha(C / 'verification-final/REPORT.json') == compile_evidence['verificationSha256']
    assert sha(C / 'evidence-final/REPORT.json') == offline_evidence['evidenceSha256']
    assert read(C / 'verification-final/REPORT.json')['status'] == 'passed'
    assert read(C / 'evidence-final/REPORT.json')['status'] == 'passed'

    stamp = datetime.now(timezone(timedelta(hours=8))).isoformat()
    save('PRE-SEAL-CHECK.json', dict(
        status='passed', checkedAt=stamp, authorSealSha256=SEAL_PIN,
        authorManifestSha256=MANIFEST_PIN, authorFiles=1052, authorPayloadBytes=candidate_bytes,
        rootCorrectedPreparationSha256=PREPARATION_PIN, rootPayloads=10,
        actualProductionPreimages=existing, newProductionPathsAbsent=new,
        rootDiffsIndependentlyRecomputed=existing, sourceAnchorGroups=64,
        ownerActualBaseInputs=77, originalAuditPassed=True, F1='closed', F2='closed',
        applicationExecuted=False, compilerOrAssemblerRun=False, fullBuildRun=False,
        deviceUsed=False, networkUsed=False, productionWritten=False))
    payloads = {relative: dict(bytes=path.stat().st_size, sha256=sha(path))
                for relative, path in sorted(files(P).items()) if relative not in EXCLUDED}
    payload_bytes = sum(row['bytes'] for row in payloads.values())
    save('MANIFEST.json', dict(schemaVersion=1, files=payloads))
    save('SEAL.json', dict(
        schemaVersion=1, sealedAt=stamp,
        scope='car2_lyric_rest_transition_and_pause_retention_r2_independent_review_only',
        status=result['status'], manifestSha256=sha(P / 'MANIFEST.json'),
        reviewSha256=sha(P / 'REVIEW.md'), resultSha256=sha(P / 'RESULT.json'),
        files=len(payloads), bytes=payload_bytes, authorSealSha256=SEAL_PIN,
        authorManifestSha256=MANIFEST_PIN, rootCorrectedPreparationSha256=PREPARATION_PIN,
        standardsOpenFindings=0, specOpenFindings=0, closedFindings=['F1/P2', 'F2/P2'],
        mainMayIntegrate=True, integrationRequiresPinnedRootPreparation=True,
        mainMayProceedToUnifiedGeneration=True, releaseApproved=False,
        finalWholeReleaseApproved=False, currentV222MayChange=False, runtimeVerified=False))
    assert verify_manifest(P, read(P / 'MANIFEST.json')['files'], EXCLUDED) == payload_bytes
    seal = read(P / 'SEAL.json')
    assert seal['manifestSha256'] == sha(P / 'MANIFEST.json')
    assert seal['reviewSha256'] == sha(P / 'REVIEW.md')
    assert seal['resultSha256'] == sha(P / 'RESULT.json')
    verification = dict(status='passed', verifiedAt=datetime.now(timezone(timedelta(hours=8))).isoformat(),
                        files=len(payloads), payloadBytes=payload_bytes, exactPayloadSet=True,
                        manifestSha256=sha(P / 'MANIFEST.json'), sealSha256=sha(P / 'SEAL.json'),
                        resultSha256=sha(P / 'RESULT.json'), reviewSha256=sha(P / 'REVIEW.md'),
                        rootCorrectedPreparationSha256=PREPARATION_PIN,
                        mainMayIntegrate=True, releaseApproved=False, runtimeVerified=False)
    save('POST-SEAL-VERIFICATION.json', verification)
    assert set(files(P)) == set(payloads) | EXCLUDED
    print(json.dumps(verification, ensure_ascii=False))


if __name__ == '__main__':
    main()
