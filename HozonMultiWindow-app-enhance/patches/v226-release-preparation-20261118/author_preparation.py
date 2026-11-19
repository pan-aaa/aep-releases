"""Author local release preparation; no feature generation or release execution.

For initial preparation only. Reproduction uses adapt_v225.py and preview_metadata.py.
All filesystem writes are confined to this script's directory and refuse replacement.
"""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import hashlib
import json
import ast

R = Path.cwd().resolve()
P = Path(__file__).resolve().parent
assert P == R / 'patches/v226-release-preparation-20261118'


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def encode(value):
    return (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8')


def put(name, raw):
    path = P / name
    assert path.resolve().is_relative_to(P)
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists():
        assert path.read_bytes() == raw, 'Refuse replacement: ' + name
        return
    with path.open('xb') as stream:
        stream.write(raw)


def save(name, value):
    put(name, encode(value))


receipt_name = 'patches/v225-final-reception-root-20261115/FINAL-RECEPTION.json'
receipt_raw = (R / receipt_name).read_bytes()
receipt = json.loads(receipt_raw)
receipt_sha = digest(receipt_raw)
assert receipt['status'] == 'accepted-new-v225-local-release'
assert receipt['buildId'] == 'multiwindow-05.33.33-20261115-191709351'
record = next(row for row in receipt['artifacts'] if Path(row['path']).name == receipt['buildId'] + '.json')
record_path = Path(record['path'])
record_raw = record_path.read_bytes()
assert len(record_raw) == record['size'] and digest(record_raw) == record['sha256']
base = 'patches/v225-release-freeze-20261115/'
prep = 'patches/v225-release-preparation-20261115/'
files = [(base + 'freeze_inputs.py', 'freeze_inputs.py'), (base + '_v225_inputs.py', '_v226_inputs.py'),
         (prep + 'capture_preimages.py', 'capture_preimages.py'),
         (prep + 'prepare_metadata_candidate.py', 'prepare_metadata_candidate.py'), (base + 'seal.py', 'seal.py')]
rows, origins = [], {}
for source, output in files:
    raw = (R / source).read_bytes()
    put('sources/' + source, raw)
    origins[source] = dict(sha256=digest(raw), bytes=len(raw))
    text, changes = raw.decode('utf-8'), []
    newline = '\r\n' if '\r\n' in text else '\n'

    def replace(before, after, required=True):
        global text
        count = text.count(before)
        if required:
            assert count, (output, before)
        if count:
            changes.append(dict(before=before, after=after, count=count))
            text = text.replace(before, after)

    replace('v225', 'v226', required=False)
    replace('V225', 'V226', required=False)
    replace('V2.0.25', 'V2.0.26', required=False)
    if output in ('freeze_inputs.py', 'capture_preimages.py', 'prepare_metadata_candidate.py'):
        replace('V2.0.24', 'V2.0.25')
    if output in ('freeze_inputs.py', 'capture_preimages.py'):
        replace('multiwindow-05.33.33-20261114-190655486', 'multiwindow-05.33.33-20261115-191709351')
    if output == '_v226_inputs.py':
        replace('patches/v224-final-reception-root-20261114/FINAL-RECEPTION.json', receipt_name)
        replace('4c3dddcf6f3ac04c9f9af7077f88523b795535892a5ef254245faf0a796e0ae3', receipt_sha)
        replace('patches/v226-release-preparation-20261115', 'patches/v226-release-preparation-20261118')
        replace("'descriptionPrefix', 'requiredEvidence', 'delegateInputs'",
                "'descriptionPrefix', 'requiredEvidence', 'delegateInputs', 'expectedCumulativeWhitelist'")
        replace('    values = read(parameter_path)', '    values = read(parameter_path)' + newline
                + "    require(type(values.get('expectedCumulativeWhitelist')) is int" + newline
                + "            and values['expectedCumulativeWhitelist'] > 0, 'Explicit final cumulative whitelist count required')")
    if output == 'capture_preimages.py':
        replace('v224', 'v225')
        replace('docs/media-v225-v223-comparison.md', 'docs/media-v225-v224-comparison.md')
        replace("assert len(plan['allowedChanges']) == 246",
                "assert len(plan['allowedChanges']) == parameters['expectedCumulativeWhitelist']")
        replace('【增强修订】V2.0.25（OEM包关联诊断与发行资源环境）',
                '【增强修订】V2.0.25（播放会话恢复、跨源卡片跟随与专辑严格消歧）')
    if output in ('capture_preimages.py', 'prepare_metadata_candidate.py'):
        replace("'INPUTS.json'", "'FINAL-PREIMAGES.json'")
        replace("'before'", "'final-before'", required=False)
        replace("'before/", "'final-before/", required=False)
    if output == 'prepare_metadata_candidate.py':
        replace('    candidate = dict(plan, reviewed=False,',
                "    require(len(new_rows) == configuration['parameters']['expectedCumulativeWhitelist']," + newline
                + "            'Explicit final cumulative whitelist count differs')" + newline
                + '    candidate = dict(plan, reviewed=False,')
    if output == 'seal.py':
        replace('Root metadata application and three actual pins', 'Root metadata application and five actual final pins')
    ast.parse(text, filename=output)
    rows.append(dict(source=source, sourceSha256=digest(raw), output=output,
                     candidateSha256=digest(text.encode()), replacements=changes))

for name in ['scripts/build_release.py', 'scripts/release_contract.py', 'scripts/verify_release.py',
             'scripts/reverify_release.py', 'scripts/snapshot_log_methods.py']:
    raw = (R / name).read_bytes()
    put('sources/' + name, raw)
    origins[name] = dict(sha256=digest(raw), bytes=len(raw))
save('ADAPTATION.json', dict(scope='v226-literal-only-script-adaptation', files=rows,
                             productionWritten=False, originalAssertionsRetained=True))
save('ORIGINS.json', dict(scope='v226-freeze-driver-read-only-origins', files=origins,
                         productionWritten=False, gitWritten=False))

prefix = '''V1.3.1
【增强修订】V2.0.26（暂停边界诊断、媒体绑定恢复与成员意图保留）
【新增诊断】增加v10/stage58暂停边界诊断，区分观察拒绝、退休超时及退休结果；保留原暂停保词、身份、时钟和会话门槛。该诊断用于取得真实边界，不代表暂停消词根因已修复。
【11月18日修补】ExternalLyrics遇到已关闭的Binding时允许后续真实观察重新建立绑定；Browser成功attach后补交当前严格seed，供已有观察责任继续核验；NetaControls单独关闭后，仅在当前会话合法的真实metadata/playback callback中重建可重试控件。保留旧回调、身份、token、成员与租约门槛，不主动启动或控制播放器。三项为已接收源码修补，实车效果待验。
【待合入修补】成员意图r2修订SourceDirectory的members与membership：恢复暂时返回null时保留managed_apps_v2原JSON意图；保存签名与目录项签名不等时同样保留旧行但不加入实际成员。只有用户真实Add才可更新异签同包记录，新增或替换身份的安装检查失败时在写prefs前返回。失败或签名不匹配的行当次仍不进入joined或实际音源列表，后续须有既有真实merge及合法身份才可能恢复。同签名重装后可能再次恢复旧加入意图，原身份、安装、签名与会话门仍独立成立。先前单方法v1因跨签名继承和Add身份更新缺口已拒绝，不属于交付候选。r2尚待最终审查、合入及新生成绑定，实车待验。
【仍在评估】暂不可见时selected_key/ordered_keys被fallback永久覆盖另由主线评估，可能同轮追加候选；当前不冻结最终业务集合，也不承诺选源或顺序已恢复。成员修补不新增轮询，不保证可见性恢复后立即merge。
【比较与沿用】本版相邻本地成品比较基线为V2.0.25；Pan1857仍是累计变更合同基线。暂停保词、连续滚动、吒友循环/收藏及V225严格专辑消歧等沿用，不重复计为本版新增。车辆实际挂载版本以现场摘要为准。产品V1.3.1、作者公钥、稳定增强ID、VIN激活和原厂兼容条件保持。
【待验证与遗留】最终生产组合与成品核验、整版审查批准及新冻结尚未完成；上述新增诊断、绑定恢复和成员意图修补均须真实装车验收。匹配歧义、严格原生供词、多源切换、自然冷启动、暂停恢复、连续换行/rest/seek、吒友request/reply/metadata闭环及SR仍按实际证据验收；不宣称匹配、多源或冷启动问题已根治，也不以静态检查替代运行结果。偶发歌词空白继续独立追踪，ACK不等于控制状态成功。
【前版保留】以下是V2.0.25的历史说明，非本版新增；其中发行、车辆版本、正样本和待验文字只代表原记录时点，当前状态以上述说明及各自真实收据为准。
'''
put('DESCRIPTION-PREFIX.txt', prefix.encode())
metadata = {}
for name in ['metadata/aep.json', 'metadata/release-plan.json']:
    raw = (R / name).read_bytes()
    put('before/' + name, raw)
    metadata[name] = dict(sha256=digest(raw), bytes=len(raw))
plan = json.loads((P / 'before/metadata/release-plan.json').read_bytes())
assert plan['reviewed'] is False and plan['enhancementRevision'] == 'V2.0.25'
assert plan['previousRecord'] == dict(path='out/multiwindow-05.33.33-20261106-185723972.json',
    sha256='edadec5523b5713ceb852b4bbc212d661ae00ad60600dab8bdbb76868a35e39f',
    buildId='multiwindow-05.33.33-20261106-185723972')
round2 = json.loads((R / 'patches/media-recovery-round2-20261118/INTEGRATION.json').read_bytes())
project_reads = list(origins) + ['metadata/aep.json', 'metadata/release-plan.json', receipt_name,
    'patches/v225-production-independent-review-20261115/RESULT.json',
    'patches/v225-production-independent-review-20261115/SEAL.json',
    'patches/v225-production-independent-review-20261115/ROOT-PINS.json',
    'patches/v225-production-independent-review-20261115/AUDIT.json',
    'patches/v225-root-binding-audit-20261115/REPORT.md',
    'patches/v225-release-freeze-20261115/FREEZE.json',
    'patches/v225-release-freeze-20261115/REVIEW-RECEIPT.json',
    'patches/release-closeout-20261118/REPORT.md',
    'patches/media-recovery-round2-20261118/INTEGRATION.json',
    'patches/coldstart-closeout-20261118/REPORT.md',
    'patches/coldstart-closeout-20261118/VERIFY.json',
    'patches/coldstart-closeout-20261118/candidate/SourceDirectory.java',
    'patches/coldstart-closeout-20261118/candidate.diff',
    'patches/coldstart-closeout-20261118-r2/REPORT.md',
    'patches/coldstart-closeout-20261118-r2/VERIFY.json',
    'patches/coldstart-closeout-20261118-r2/candidate/SourceDirectory.java',
    'patches/coldstart-closeout-20261118-r2/candidate.diff',
    '.work/feature-generation-2dmdukg6/report.json',
    'docs/media-static-closure-20261116.md', 'docs/media-static-recovery-20261118.md',
    'docs/media-static-recovery-round2-20261118.md', 'docs/release-comparison-policy.md',
    'docs/media-v225-v224-comparison.md',
    'target/java/com/hozonauto/netahome/dockcard/media/ExternalLyrics.java',
    *('target/java/com/hozonauto/netahome/dockcard/media/sources/' + name + '.java'
      for name in ['BrowserSession', 'SourceRuntime', 'NetaControls', 'SourceDirectory']),
    record_path.relative_to(R).as_posix(), plan['previousRecord']['path']]
external_reads = [Path('E:/muwindown/specs/enhancement-roadmap/spec.md'),
    Path('E:/muwindown/specs/enhancement-roadmap/map.md'),
    *(Path('C:/Users/W/.agents/skills/app-enhance') / name for name in
      ['SKILL.md', 'references/sop.md', 'references/aep.md', 'references/metadata.md'])]
inputs = []
for path in [*(R / name for name in dict.fromkeys(project_reads)), *external_reads]:
    raw = path.read_bytes()
    inputs.append(dict(path=path.as_posix(), bytes=len(raw), sha256=digest(raw),
                       evidenceScope='actual-file-read-and-hash-only'))
description_prefix = dict(path=(P / 'DESCRIPTION-PREFIX.txt').relative_to(R).as_posix(), sha256=digest(prefix.encode()))
save('INPUTS.json', dict(scope='v226-release-preparation-observed-inputs-only',
    at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='seconds'),
    mainCommitReportedByRoot='0bcf341563d84ad79a576a89b377c23f198d4e15', gitQueried=False,
    metadataPreviewPreimages=metadata, descriptionPrefix=description_prefix, inputs=inputs,
    observedGeneration=plan['featureGeneration'], observedCumulativeWhitelist=len(plan['allowedChanges']),
    observedCountsFromRound2Receipt=dict(sources=round2['sourceFiles'], classes=round2['generatedClasses'],
                                        productionInputs=round2['productionInputs']), observedCountsAreFinal=False,
    pendingRootFinalInputs=['SourceDirectory r2 members/membership final reception/application; v1 rejected',
      'selected_key/ordered_keys fallback investigation final scope and any additional candidate',
      'new installed feature-generation report after member intent change',
      'final actual host/SDK/strict-readback validation',
      'exact final cumulative rows, method/outside hashes and 14 historical protections',
      'business binding/source snapshot/metadata preimages',
      'metadata application and complete final inventory/snapshot',
      'independent whole-release Standards/Spec reception including driver',
      'five final root pins', 'new sourceCommit after precise root commit'],
    productionWritten=False, approvalExecuted=False, freezeExecuted=False, fullBuildStarted=False,
    unitTestsRun=False, deviceOperations=0, networkUsed=False))
params = dict(scope='v226-release-preparation-parameters', sourceThreadId='01a1de30-b0e5-7c60-a4f1-314b6aa48cb0',
    revision='V2.0.26', businessBinding=dict(path='patches/v226-mainline-integration-20261118/V226-METADATA-BINDING.json', sha256=None),
    metadataPreimages={'metadata/release-plan.json': None, 'metadata/aep.json': None},
    integrationDirectory='patches/v226-mainline-integration-20261118',
    reviewDirectory='patches/v226-production-independent-review-20261118',
    materializedDirectory='patches/v226-release-preparation-20261118/materialized',
    reviewScope='v226-unified-production-and-metadata-independent-review', descriptionPrefix=description_prefix,
    requiredEvidence=[], delegateInputs=dict(musicDelegateSchema=dict(path='scripts/export_delegate.py', sha256=None),
    musicDelegateExporter=dict(path='scripts/export_delegate.py', sha256=None)), expectedCumulativeWhitelist=None)
save('ROOT-PARAMETERS.template.json', params)
save('BUSINESS-BINDING.template.json', dict(scope='v226-metadata-candidate-inputs',
    sourceThreadId=params['sourceThreadId'], revision='V2.0.26', businessInputsFinalized=False,
    productionReviewed=False, generation=dict(path=None, sha256=None),
    validation=dict(path=params['integrationDirectory'] + '/validation-candidate/REPORT.json', sha256=None),
    sourceSnapshot=dict(path=None, sha256=None), actualHostInputs=dict(path=None, sha256=None),
    abi=dict(path=None, sha256=None), readbackMismatches=dict(path=None, sha256=None), evidence=[], trustedPreimages={}))
save('FINAL-APPROVAL-PINS.template.json', {key: dict(path=path, sha256=None) for key, path in [
    ('metadataApplication', params['integrationDirectory'] + '/METADATA-APPLICATION.json'),
    ('finalReleaseInputs', params['integrationDirectory'] + '/FINAL-RELEASE-INPUTS.json'),
    ('finalProductionSnapshot', params['integrationDirectory'] + '/FINAL-PRODUCTION-SNAPSHOT.json'),
    ('reviewResult', params['reviewDirectory'] + '/RESULT.json'), ('reviewSeal', params['reviewDirectory'] + '/SEAL.json')]})
print(json.dumps(dict(status='preparation-inputs-and-adaptation-spec-authored', inputFiles=len(inputs),
    adaptedScripts=len(rows), adjacentReceiptSha256=receipt_sha, productionWritten=False, finalGenerationBound=False)))
