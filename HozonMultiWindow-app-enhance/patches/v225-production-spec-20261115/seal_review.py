"""Seal only this independent Spec review after a fresh complete hash verification."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R / 'patches/v225-mainline-integration-20261115'
PINS_SHA = 'ee4fe4e476970008c08343e66be91bc34432fa09f6e1d2310ddc16aa8157ffe4'
ROOT_ID = '01a1de30-b0e5-7c60-a4f1-314b6aa48cb0'


def need(ok, message):
    if not ok:
        raise ValueError(message)


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            value.update(block)
    return value.hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def write(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def main():
    need(Path.cwd().resolve() == R, 'Wrong root')
    need(sys.dont_write_bytecode and not sys.flags.optimize, 'Requires -B without -O')
    need(Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve(), 'Wrong Python')
    need(not any((P / name).exists() for name in ['RESULT.json', 'REVIEW.md', 'MANIFEST.json', 'SEAL.json', 'FINAL-VERIFICATION.json']), 'Final review already exists')
    need(sha(I / 'FINAL-REVIEW-PINS.json') == PINS_SHA, 'Final pins moved')
    audit = read(P / 'AUDIT.json')
    need(audit['status'] == 'passed' and audit['productionUnchangedDuringAudit'] is True, 'Audit incomplete')
    need(all(audit[k] == 0 for k in ['reviewerCompilerRuns', 'reviewerLogReplays', 'candidateEntrypointsExecuted', 'deviceOperations']), 'Execution boundary differs')
    need(all(audit[k] is False for k in ['productionWritten', 'metadataWritten', 'releaseApproved', 'fullBuildStarted', 'unitTestsRun', 'simulatedRows', 'runtimeVerified']), 'Execution boundary differs')
    production = read(P / 'PRODUCTION-SNAPSHOT.json')['inputs']
    need(production == read(I / 'FINAL-RELEASE-INPUTS.json'), 'Final inventory moved')
    decoded = R / 'target/decoded'
    paths = [p for p in decoded.rglob('*') if p.is_file()
             and not any(v in {'build', 'dist', '__pycache__'} for v in p.relative_to(decoded).parts)]
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        paths.extend((R / folder).rglob(pattern))
    names = [p.relative_to(R).as_posix() for p in paths]
    need(len(names) == len(set(names)) and set(names) == set(production), 'Fresh production file set differs')
    bound = read(P / 'BOUND-INPUTS.json')
    expected = dict(production)
    for name, digest in bound.items():
        need(expected.setdefault(name, digest) == digest, 'Binding differs from production')
    with ThreadPoolExecutor(max_workers=8) as pool:
        actual = dict(zip(expected, pool.map(lambda name: sha(R / name), expected)))
    need(actual == expected, 'Production or evidence hash moved')
    need(read(R / 'metadata/release-plan.json')['reviewed'] is False, 'Premature approval')
    freeze = R / 'patches/v225-release-freeze-20261115'
    need(not (freeze / 'REVIEW-RECEIPT.json').exists() and not (freeze / 'FREEZE.json').exists(), 'Premature approval/freeze')

    supplementary = {}
    requirements = read(P / 'REQUIREMENTS.json')
    for item in requirements:
        spec = (R / item['specPath']).resolve()
        need(sha(spec) == item['specSha256'], 'Primary specification moved')
        lines = spec.read_text(encoding='utf-8').splitlines()
        need(item['quote'] in lines[item['specLine'] - 1], 'Primary specification quote/line differs')
        supplementary[item['specPath']] = item['specSha256']
    for name in ['../specs/enhancement-roadmap/map.md',
                 'patches/coldstart-recurrence-root-20261114/OPEN-BUGS-20261115.md',
                 '.tools/app-enhance/scripts/aep_runtime.py']:
        supplementary[name] = sha(R / name)
    reused = []
    for directory, expected_seal in [
        ('patches/v225-independent-spec-20261115', None),
        ('patches/v225-album-implementation-spec-20261115-r2', '795ce84c22062993c8a90cbc4e2f1651fc06fa9cc2492f5557c4df2022ad58a3'),
    ]:
        base = R / directory
        digest = sha(base / 'SEAL.json')
        need(expected_seal is None or digest == expected_seal, 'Prior Spec seal differs')
        prior = read(base / 'SEAL.json')
        need(sha(base / 'MANIFEST.json') == prior['manifestSha256'], 'Prior Spec manifest differs')
        rows = read(base / 'MANIFEST.json')
        need(len(rows) == prior['files'] and sum(row['bytes'] for row in rows) == prior['bytes'], 'Prior Spec payload counts differ')
        for row in rows:
            path = base / row['path']
            need(path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], 'Prior Spec payload moved')
            supplementary[directory + '/' + row['path']] = row['sha256']
        supplementary[directory + '/MANIFEST.json'] = prior['manifestSha256']
        supplementary[directory + '/SEAL.json'] = digest
        reused.append(dict(directory=directory, sealSha256=digest, manifestSha256=prior['manifestSha256'], files=prior['files']))
    write('FINAL-VERIFICATION.json', dict(
        status='passed', finalPinsSha256=PINS_SHA, freshlyEnumeratedProductionInputs=len(production),
        freshlyRehashedBoundInputs=len(bound), freshlyRehashedDistinctInputs=len(actual),
        priorSpecPayloadsRehashed=sum(v['files'] for v in reused),
        requirementQuotesVerified=len(requirements), supplementaryInputs=supplementary,
        productionUnchangedSinceFormalAudit=True, reviewedFlag=False, freezeAbsent=True,
        productionWritten=False, compileOrAssemblyExecuted=False, logReplayExecuted=False,
        runtimeVerified=False))
    for item in requirements:
        item['finalAudit'] = 'passed-final-fixed-input-spec-review'
        item['finalEvidence'] = ['AUDIT.json', 'METADATA-STATE.json', 'FINAL-VERIFICATION.json']
    requirements[0]['review'] = 'Exact V224 delta, complete1857 cumulative method contract,14 historical protected files and stable metadata identity passed against final14729 inputs; whitelist248,303 method rows,39 existing smali overlays.'
    requirements[5]['review'] = 'Final driver matches the independently reviewed9-script code-only candidates; actual54-file629690-byte seal/origins, root parameters, two metadata preimages and54 final pins verified. No review receipt/FREEZE exists and reviewed remainsfalse; this reviewer executes no candidate entrypoint.'
    # This is the reviewer's own initially preparatory checklist, not a production input.
    with (P / 'REQUIREMENTS.json').open('w', encoding='utf-8', newline='\n') as stream:
        json.dump(requirements, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

    result = dict(
        reviewDate='2026-11-15', axis='Spec', kind='independent-final-production-and-metadata-review',
        status='passed-independent-production-spec-review-with-runtime-open',
        sourceThreadId=ROOT_ID, reviewScope='v225-unified-production-and-metadata-independent-review',
        priorityCounts={'P1': 0, 'P2': 0}, findings=[],
        finalPins={'path': 'patches/v225-mainline-integration-20261115/FINAL-REVIEW-PINS.json', 'sha256': PINS_SHA, 'items': 54},
        baseline={'kind': 'adjacent-formal-V224', 'path': 'patches/v224-release-freeze-20261113/FREEZE.json', 'sha256': '9bfb792f48858e56a2e04524f50625b503f89a4d15384ee15acbbd4f6ab363a5', 'frozenInputs': 14724},
        cumulativeBaseline={'path': 'out/multiwindow-05.33.33-20261106-185723972.json', 'sha256': 'edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f'},
        finalReleaseInputs={'path': 'patches/v225-mainline-integration-20261115/FINAL-RELEASE-INPUTS.json', 'sha256': '4264e252a14b67a32239b785df3f78930e0e4358564c1b5cf27f4a40dedd4147', 'files': 14729},
        finalProductionSnapshot={'path': 'patches/v225-mainline-integration-20261115/FINAL-PRODUCTION-SNAPSHOT.json', 'sha256': 'b0a5291b7b0e5213cc1d4daa156e5bd5db5c5a3adf39a3fd80cab81d5a4487be'},
        generation={'path': '.work/feature-generation-ka_x46ao/report.json', 'sha256': '974eae827d59f789f7bcf9c391d9b2444b3df4573aa54fbace7c23518c3f843f', 'sources': 47, 'classes': 207, 'matchesReviewedAlbumR2': True},
        formalAudit={'script': 'audit_spec.py', 'exitCode': 0, 'result': 'AUDIT.json', 'freshSealVerification': 'FINAL-VERIFICATION.json'},
        delta={'changedFrozenInputs': 46, 'newProductionInputs': 5, 'removedProductionInputs': 0, 'unexpectedProductionDeltas': 0, 'shipping': {'java': 9, 'scripts': 4, 'docs': 4}},
        cumulativeContract={'whitelist': 248, 'methodOverlayRows': 303, 'existingSmaliOverlays': 39, 'historicalProtectedFiles': 14, 'originalReadOnlyGates': audit['originalReleaseGatesExecuted']},
        actualHostEvidence={'hosts': 11312, 'sdkDefinitions': 6270, 'commandsInspected': 5, 'allExitCodesZero': True, 'strictReadbacksIndependentlyCompared': 207, 'abiErrors': 0, 'readbackMismatches': 0, 'assembledDexSha256': audit['assembledDexSha256'], 'completeReflectionAbiClaimed': False},
        metadata={'releasePlanSha256': 'db3e4f9675010b1f7522c5733ffddedfef36ec725731d1c50d04cf0b845c2687', 'aepSha256': '82130eb7390864fd89e366e065a73583c18253fae365bf8305e40450b0b8e201', 'changedFiles': 2, 'reviewed': False, 'aepOnlyDescriptionChanged': True, 'priorV224DescriptionTailPreserved': True, 'unrelatedInputsChanged': 0},
        reusedIncrementalSpecReviews=reused,
        albumR1Finding={'id': 'ALBUM-SPEC-01', 'priority': 'P2', 'state': 'closed-by-r2', 'r1ReviewUnmodified': True, 'newV9RuntimePositiveSamples': 0},
        freezeDriver={'path': 'patches/v225-release-freeze-20261115/freeze_inputs.py', 'sha256': '7016a93e0b1354782dba1c99f5aede7019e0e25e0d73b2d2f2c8238f2243d4e8', 'candidateSealSha256': 'a3f3bd1a32d4d6bd471447f7401800e2c0b47a95b2c66b72205484db6a145910', 'payloads': 54, 'bytes': 629690, 'reviewReceiptAbsent': True, 'formalFreezeAbsent': True, 'candidateEntryPointsExecuted': 0},
        manualSpecAssessment=[
            'Incomplete initial identity is not cached. Only unknown initial anchor fields may be filled after two stable real reads >=150ms; known UID/install/update anchors cannot rotate.',
            'Delegated passive reconciliation retains exact owner/browser/card/stamp lease and bounded complete token/package reads. UNKNOWN resets confirmation; missing/replaced/ambiguous requires an identical token set twice >=1500ms plus fresh metadata-state-metadata fence.',
            'A complete unique legal actually joined public session wins card display under independent OEM validation. Manual selection, identity, membership, stamp and confirmation protections remain. There is no forced mapping, removed-source restoration or audio-focus proof.',
            'Album resolution keeps first3/title/artist/valid-ID/duration<=8000ms gates and only final-minimum multi-ID ties. Every tied row, both advertised album fields and same-ID consistency must be complete; conservative NFKC/case/whitespace exact matching must yield exactly one distinct ID. Unique-ID path is unchanged.',
            'Typed transient/deadline failures retain15s/60s timed retry opportunities. They are not a global cap on all requests for a song. Numeric bounded diagnostics and r2 real-directory truncation reporting retain privacy boundaries.',
            'Version/author/activation/compatibility/certificate/stock-SO fields and historical method scopes remain intact; final descriptions accurately separate V223 existing behavior from V225 changes.',
        ],
        runtimeBoundaries=[
            'Cold start, actual independent-app/OEM bidirectional switching and callback silence still require natural vehicle acceptance on the final package. Public PLAYING evidence proves display policy only.',
            '20 old logs contain no complete eligible pause/document/retirement/display/resume window; events38/39/40 and neta_control are zero. Existing V223 behavior is retained; new runtime success is not inferred.',
            'Car2 historical video is V220, before V223 scroll repair, and its installed package is unknown. Controls require natural request/reply/metadata evidence; ACK-only is insufficient. User-confirmed V223 SR still needs final-package regression.',
            'New album-v9 positive runtime samples remain0. Natural complete/absent/conflicting/multiple album cases remain open. Occasional lyric blank is tracked separately.',
            'The user condition to handle other listed issues before packaging remains a root release decision. This static Spec pass does not close natural acceptance, approve release or authorize the builder.',
        ],
        reviewOutputs={'requirements': 'REQUIREMENTS.json', 'audit': 'AUDIT.json', 'allProductionInputs': 'PRODUCTION-SNAPSHOT.json', 'boundInputs': 'BOUND-INPUTS.json', 'metadataState': 'METADATA-STATE.json', 'exactV224Delta': 'V224-DELTA.json', 'freshVerification': 'FINAL-VERIFICATION.json'},
        staticSpecReviewPassed=True, wholeReleaseReviewPassed=False,
        standardsFinalReportRead=False, productionWritten=False, gitWritten=False, metadataWritten=False,
        compilerOrAssemblyRuns=0, logReplays=0, candidateEntrypointsExecuted=0,
        unitTestsRun=False, syntheticRows=False, deviceOperations=0,
        releaseApproved=False, freezeExecuted=False, fullBuildStarted=False, runtimeVerified=False,
    )
    write('RESULT.json', result)
    review = ('Spec独立终审：P1=0、P2=0。固定最终pins并只读核对14729项生产输入；相对正式V224变化46项、新增5项，删除及越权0。'
              '1857累计248项、303方法覆盖和14历史保护通过；47源/207类与r2受审候选一致，11312宿主证据及207类严格回读匹配。'
              '两份metadata精确落地，reviewed=false；冻结驱动54项封存与受审代码一致。'
              '冷启动、跨源、暂停保词、车2滚动、吒友控制和最终包SR仍按自然场景待验；静态通过不代表运行闭环或发行批准。'
              '未编译、回放、单测、模拟、操作设备、修改生产或执行审批/冻结/构建。\n')
    need(len(review) <= 400, 'Human review exceeds400 characters')
    with (P / 'REVIEW.md').open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(review)
    files = sorted(p for p in P.rglob('*') if p.is_file() and p.name not in {'MANIFEST.json', 'SEAL.json'})
    rows = [dict(path=p.relative_to(P).as_posix(), bytes=p.stat().st_size, sha256=sha(p)) for p in files]
    write('MANIFEST.json', rows)
    seal = dict(scope=result['reviewScope'], axis='Spec', status='sealed-independent-final-spec-review',
                priorityCounts={'P1': 0, 'P2': 0}, finalPinsSha256=PINS_SHA,
                manifestSha256=sha(P / 'MANIFEST.json'), resultSha256=sha(P / 'RESULT.json'),
                reviewSha256=sha(P / 'REVIEW.md'), files=len(rows), bytes=sum(row['bytes'] for row in rows),
                productionInputs=len(production), boundInputs=len(bound), productionUnchanged=True,
                staticSpecReviewPassed=True, runtimeVerified=False, releaseApproved=False,
                productionWritten=False, freezeExecuted=False, fullBuildStarted=False)
    write('SEAL.json', seal)
    print(json.dumps(dict(status='sealed', files=seal['files'], bytes=seal['bytes'],
                         resultSha256=seal['resultSha256'], sealSha256=sha(P / 'SEAL.json'),
                         manifestSha256=seal['manifestSha256'], reviewCharacters=len(review),
                         productionInputs=len(production), boundInputs=len(bound)), ensure_ascii=False))


if __name__ == '__main__':
    main()
