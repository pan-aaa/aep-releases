"""Exact received 121 Full input adapter for verify_release's existing body.

This does not build, approve execution, or implement a DEX comparison.
"""
import hashlib
import json
from pathlib import Path

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
CONTROL = Path('E:/muwindown/.work/desktop-statusbar-parity/control/full')
BUILD_ID = 'multiwindow-full-stock30814-20261202-214124'


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def read(path):
    return json.loads(Path(path).read_text(encoding='utf-8-sig'))


def bound(item):
    from producer_outputs import plain
    path = plain(item['path'])
    assert digest(path) == item['sha256'], ('Direct input changed', str(path))
    return path


def load(path, pin):
    from l121_lyrics_feedback_direct import matches as feedback_matches, load as feedback_load
    if feedback_matches(path):
        return feedback_load(path, pin)
    from lyrics_r7_direct import matches, load as r7_load
    if matches(path, '121'):
        return r7_load(path, pin, '121')
    if Path(path) in (Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261205/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261205-attempt-02/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261205-attempt-04/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261205-attempt-05/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261205-attempt-06/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261206-attempt-09/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261206-historical-binding-successor/input.json"), Path("E:/muwindown/日志/分析/L实施准备/121联动修复-20261206/input.json")):
        from l121_ego_diagnostics import load as load_ego
        return load_ego(path, pin)
    if Path(path)==Path('E:\\muwindown\\日志\\分析\\色带调研\\L实施准备\\121-successor-candidate-20261204\\fresh121\\input.json'):
        from l121_ribbon_successor import load as load_successor
        return load_successor(path,pin)
    if Path(path)==Path('E:/muwindown/日志/分析/L双版优化接续/freeze-121/input.json'):
        from direct131_inputs import optimization_load
        return optimization_load(path,pin,'121')
    from producer_outputs import plain
    import legacy121_release as legacy
    path = plain(path)
    assert path == CONTROL/'121-full-direct-verification-inputs.json'
    assert digest(path) == pin
    binding = read(path)
    review = read(bound(binding['review']))
    assert binding['review']['path'] == str(CONTROL/'121-full-direct-mainline-review.json')
    assert binding['review']['sha256'] == 'c81442b10988ee48856f3eca145aed0bb66bf77ada029476ba645f234ef1c065'
    assert review['decision'] == 'accepted-inputs-and-scoped-seam-implementation'
    assert review['reviewerThreadId'] == '01a233ef-7539-72f3-abcc-913539563662'
    assert review['buildId'] == binding['buildId'] == BUILD_ID
    contract_path = bound(binding['producerContract'])
    contract = read(contract_path)
    assert binding['producerContract']['sha256'] == review['producerContractSha256']
    assert binding['producerCommand']['sha256'] == review['commandSha256']
    command = read(bound(binding['producerCommand']))
    assert binding['initialEvidence']['sha256'] == review['inputEvidenceSha256']
    bound(binding['initialEvidence'])
    assert command['cwd'] == str(ROOT) and contract['workspaceRoot'] == str(ROOT)
    assert contract['buildId'] == BUILD_ID
    assert contract['input']['selectionSha256'] == legacy.SELECTION_SHA256
    assert contract['input']['resourceSha256'] == legacy.RESOURCE_SELECTION_SHA256
    assert contract['input']['metadata'] == binding['metadata']
    assert binding['decodedRoot'] == str(legacy.FULL_ASSEMBLY_DESTINATION/'target/decoded')
    assert binding['metadata'] == legacy.FULL_ASSEMBLY_METADATA
    bound(binding['metadata'])
    assert binding['assemblyReceipt']['sha256'] == legacy.FULL_ASSEMBLY_RECEIPT['sha256']
    receipt = read(bound(binding['assemblyReceipt']))
    assert receipt['planSha256'] == legacy.FULL_ASSEMBLY_PLAN_SHA256
    assert receipt['built'] is False and receipt['generated'] is False and receipt['releaseApproved'] is False
    assert receipt['destination'] == str(legacy.FULL_ASSEMBLY_DESTINATION)
    assert receipt['status'] == 'materialized-not-release-approved'
    rows = {}
    for item in receipt['copyFiles']:
        name = item['destination'].replace('\\', '/')
        assert name not in rows
        rows[name] = item
    assert binding['selection'] == {'path': str(ROOT/legacy.SELECTION_PATH), 'sha256': legacy.SELECTION_SHA256}
    bound(binding['selection'])
    assert binding['resources'] == {'path': str(ROOT/legacy.RESOURCE_SELECTION_PATH), 'sha256': legacy.RESOURCE_SELECTION_SHA256}
    bound(binding['resources'])
    old = read(bound(binding['previousRecord']))
    expected = legacy.ACCEPTED_BASELINES['full']
    assert Path(binding['previousRecord']['path']) == expected['recordPath']
    assert binding['previousRecord']['sha256'] == expected['recordSha256']
    assert old['id'] == expected['buildId'] and old['sha256'] == expected['apkSha256']
    assert old['filesize'] == expected['apkSize']
    assert binding['previousApk'] == {'path': str(expected['recordPath'].parent/old['apk']),
                                     'sha256': old['sha256'], 'size': old['filesize']}
    assert plain(binding['previousApk']['path']).stat().st_size == old['filesize']
    assert binding['stock'] == {'path': str(legacy.STOCK_PATH), 'sha256': legacy.STOCK_SHA256, 'size': legacy.STOCK_SIZE}
    assert plain(binding['stock']['path']).stat().st_size == legacy.STOCK_SIZE
    assert binding['oemRecord'] == {'path': str(legacy.OEM_RECORD_PATH), 'sha256': legacy.OEM_RECORD_SHA256}
    bound(binding['oemRecord'])
    for item in binding['evidence']:
        bound(item)
    recovery_path = CONTROL/'121-full-recovery-acceptance.json'
    recovery = read(recovery_path) if recovery_path.exists() else None
    for name, pin in contract['tools'].items():
        if recovery and name == str(ROOT/'scripts/resource_inputs_legacy121.py'):
            assert pin == recovery['oldHelperSha256'] and digest(name) == recovery['newHelperSha256']
        else: assert digest(name) == pin
    for name, pin in binding['verifierTools'].items():
        if recovery and name == str(Path(__file__)):
            assert digest(CONTROL/'direct121_inputs.py.before-recovery') == pin
        elif recovery and name == str(ROOT/'scripts/verify_release.py'):
            assert pin == recovery['exactStructureVerifierBeforeSha256']
            assert digest(CONTROL/'verify_release.py.before-metadata') == recovery['exactStructureVerifierAfterSha256']
            assert digest(name) == recovery['metadataVerifierAfterSha256']
        else: assert digest(name) == pin
    assert binding['preflight'] == legacy.COMPATIBILITY_EVIDENCE['preflight']
    baseline = read(bound(binding['preflight']))
    pre = baseline['preflight']
    assert pre['compatibility'] == legacy.EXPECTED_COMPATIBILITY
    assert pre['certificateSha256'] in old['runtime']['signature']['certificateSha256']
    assert pre['authorKeyFingerprint'] == old['aep']['authorKeyFingerprint']
    assert pre['authorProfileSha256'] == old['aep']['authorProfileSha256']
    plan = binding['comparison']
    assert plan['targetBase'] == legacy.TARGET_BASE and plan['stockApkSha256'] == legacy.STOCK_SHA256
    assert plan['featureProfile'] == 'full' and plan['enhancementId'] == 'com.hozonauto.multiwindow'
    assert plan['comparisonBaseline']['apk'] == binding['previousApk']
    assert plan['comparisonBaseline']['releaseTarget'] == old['target'] == 'stock-30814'
    assert plan['allowedArchiveChanges'] == binding['archiveExpectation']['allowedChanges']
    result = Direct(path, binding, command, contract, receipt, rows, old, baseline)
    result.recovery = recovery
    normalizer = recovery['normalizer']
    assert normalizer['review']['sha256'] == '6a384f764617d9039c5a55ab04614b017427182216e44f49fb494707e52d09bf'
    normalizer_review = read(bound(normalizer['review']))
    assert normalizer_review['decision'] == 'accepted-as-new-explicit-verification-input'
    assert normalizer['source']['sha256'] == '34c0d15d6834e9f561ac93b6478a8b0c988d2fceed96d3925b4bf9bd0da83629'
    source = read(bound(normalizer['source']))
    assert normalizer['field'] == 'normalizedSource'
    text = source[normalizer['field']]
    assert hashlib.sha256(text.encode('utf-8')).hexdigest() == normalizer['text']['sha256'] == '3ff2bbb6dfab7054d052e76e9db2483c02d239e487859eb91894faf7401ac0df'
    assert bound(normalizer['text']).read_bytes() == text.encode('utf-8')
    result.compatibility['normalizedSource'] = text

    if recovery:
        assert recovery['kind'] == 'authorized-same-leaf-recovered-tail' and recovery['executionApproved'] is True
        assert recovery['authorizationThreadId'] == '01a233ef-7539-72f3-abcc-913539563662'
        assert recovery['buildId'] == BUILD_ID and recovery['originalBuilderExitCode'] == 1
        bound(recovery['originalFailedReceipt']); bound(recovery['originalCleanup'])
        result.contract = read(bound(recovery['recoveryContract']))
    return result


class Direct:
    def __init__(self, path, binding, command, contract, receipt, rows, old, baseline):
        self.path, self.binding, self.command, self.contract = path, binding, command, contract
        self.receipt, self.rows, self.previous, self.baseline = receipt, rows, old, baseline
        self.plan = binding['comparison']
        self.decoded = Path(binding['decodedRoot'])
        self.audit = Path(contract['audit'])
        self.compatibility = {'preflight': baseline['preflight'], 'compatibility': baseline['preflight']['compatibility'],
                              'normalizedSource': baseline['normalizedSource']}

    def assembly(self, name, expected):
        name = name.replace('\\', '/').removeprefix('target/decoded/')
        row = self.rows['target/decoded/'+name]
        assert row['sha256'] == expected == digest(self.decoded/name), name
        return row

    def decoded_file(self, value):
        relative = value.removeprefix('target/decoded/')
        if relative in self.binding['hostLocators']:
            relative = self.binding['hostLocators'][relative]
        return self.decoded/relative

    def sources(self, record):
        """Locate received selections, not a new generation-history schema."""
        from snapshot_log_methods import parse_methods
        from release_contract import file_map
        import package_inputs_legacy121 as package
        assert record['id'] == BUILD_ID and record['buildTime'] == self.contract['buildTime']
        selection = {'path': package.CURRENT, 'sha256': self.binding['selection']['sha256']}
        maintained = package.load_profile(ROOT, 'full', selection)
        targets = read(bound(self.binding['generatedTargets']))
        report = read(bound(self.binding['musicGeneration']))
        assert report['status'] == 'passed' and report['inputsUnchanged'] and not report['stubInDex']
        assert all(c['exitCode'] == 0 for c in report['commands'])
        assert not report['closure']['unresolvedClasses'] and not report['staticChecks']['errors']
        generated = []
        for name, pin in targets.items():
            row = self.assembly(name, pin)
            relative = name.removeprefix('target/decoded/')
            assert file_map(record)[relative] == pin
            owner, _ = parse_methods((self.decoded/relative).read_bytes())
            generated.append({'path': name, 'class': owner, 'sha256': pin})
        logger = []
        for item in self.binding['loggerSources']:
            name, pin = item['path'], item['sha256']
            row = self.assembly(name, pin)
            assert row == item['receiptRow']
            assert file_map(self.previous)[name] == file_map(record)[name] == pin
            logger.append({'path': name})
        assert len(logger) == 5
        return maintained, {'generated': generated}, {'generated_smali': logger}

    def execution(self):
        """Read only real pre-execution capture and real original-producer output."""
        capture = read(self.audit/'direct121-execution-inputs.json')
        assert capture['kind'] == 'direct121-before-producer' and capture['buildId'] == BUILD_ID
        assert capture['verificationBindingSha256'] == digest(self.path)
        assert capture['producerCommandSha256'] == self.binding['producerCommand']['sha256']
        original = read(self.audit/'producer-output.json')
        if self.recovery:
            assert original['buildSucceeded'] is False
            receipt = read(self.audit/'recovered-sign-tail-producer-output.json')
            assert receipt['workingRoot'] == self.recovery['workingRoot']
        else: receipt = original
        assert receipt['kind'] == 'original-build-producer-receipt'
        assert receipt['buildSucceeded'] is True and receipt['buildId'] == BUILD_ID
        assert receipt['contractSha256'] == (self.recovery['recoveryContract']['sha256'] if self.recovery else self.binding['producerContract']['sha256'])
        assert receipt['workRoot'] == str(self.audit/'build-work')
        assert receipt['signRoot'] == str(self.audit/'sign-work')
        from producer_outputs import snapshot
        assert snapshot(Path(receipt['workRoot']), ('aep-build.lock',)) == receipt['work']
        assert snapshot(Path(receipt['signRoot'])) == receipt['sign']
        cleanup = read(Path(receipt['workingRoot'])/('recovery-sign-cleanup-retained.json' if self.recovery else 'cleanup-retained.json'))
        assert cleanup['buildSucceeded'] is True and cleanup['cleanup'] == 'retained'
        assert receipt['releasedLockToVerify'] == str(self.audit/'build-work/aep-build.lock')
        assert Path(receipt['releasedLockToVerify']).is_file()
        expected = {str(ROOT/'.tools/app-enhance/scripts'/name) for name in ('producer_outputs.py','build_aep.py','sign_apk.py')}
        import resource_inputs_legacy121 as resource
        context = resource.load_context(ROOT,'full',{'path':resource.CURRENT,'sha256':self.binding['resources']['sha256']})
        expected |= set(resource.context_tools(context))
        assert set(receipt['tools']) == expected
        for name, pin in receipt['tools'].items():
            assert self.contract['tools'][name] == pin == digest(name)
        protected = dict(capture['protectedHashes'])
        if self.recovery:
            assert digest(Path(__file__)) == self.recovery['recoveryVerifierSha256']
            protected[str(Path(__file__))] = self.recovery['recoveryVerifierSha256']
            verify_path = ROOT/'scripts/verify_release.py'
            assert protected[str(verify_path)] == self.recovery['exactStructureVerifierBeforeSha256']
            assert digest(CONTROL/'verify_release.py.before-metadata') == self.recovery['exactStructureVerifierAfterSha256']
            assert digest(verify_path) == self.recovery['metadataVerifierAfterSha256']
            protected[str(verify_path)] = self.recovery['metadataVerifierAfterSha256']
        return {'releasePlan':str(self.path), 'releasePlanSha256':digest(self.path), 'buildId':BUILD_ID,
                'environment':capture['environment'], 'protectedHashes':protected,
                'outBefore':capture['outBefore']}

    def metadata_identity(self, record, metadata_path):
        import io
        assert metadata_path == Path(self.binding['metadata']['path'])
        assert digest(metadata_path) == '05b8297dc00a6a5606c9cd2991720a0fbbe0d21d649a83852c792ee773f8eec1'
        producer_path = Path(self.recovery['workingRoot'])/'metadata.json'
        actual = producer_path.read_bytes()
        assert len(actual) == 1031
        assert digest(producer_path) == record['metadataSha256'] == 'be971e73b08baf322be0b2cc375051d4afb9b60ac8eb0c64560f0a624b2e396d'
        original = read(metadata_path)
        assert read(producer_path) == original
        buffer = io.BytesIO()
        stream = io.TextIOWrapper(buffer,encoding='utf-8',newline=None)
        stream.write(json.dumps(original,ensure_ascii=False,indent=2)+'\n')
        stream.flush()
        assert buffer.getvalue() == actual
        self.metadata_verification = {'assembly':self.binding['metadata'],
            'producer':{'path':str(producer_path),'sha256':digest(producer_path),'bytes':len(actual)},
            'serialization':'original write_json: UTF8 ensure_ascii=False indent=2 plus newline; Windows newline=None',
            'exactSerializedBytesEqual':True,'completeObjectsEqual':True}

    def resources(self, record, apk):
        import zipfile
        receipt = read(self.audit/('recovered-sign-tail-producer-output.json' if self.recovery else 'producer-output.json'))
        assert Path(record['resourcePreservation']['path']) == Path(receipt['workingRoot'])/'resource-preservation.json'
        fact = read(bound(record['resourcePreservation']))
        assert fact['buildId'] == BUILD_ID and fact['profile'] == 'full'
        assert fact['contract']['sha256'] == self.binding['resources']['sha256']
        assert fact['newThirteenUnchanged'] and fact['manifestExactStock'] and fact['unselectedPayloadsUnchanged']
        assert fact['layoutOverlay']['compiledLayoutSha256'] == self.binding['archiveExpectation']['compiledLayoutSha256']
        assert {'apktool','signature','zipalign16K','finalApkRuntime','aepCreateSelfCheck','aepStructure'} <= set(record['checks'])
        with zipfile.ZipFile(apk) as archive:
            expected = self.binding['archiveExpectation']
            assert sorted(n for n in archive.namelist() if n.startswith('res/') and not n.endswith('/')) == expected['resourceMemberSet']
            for name, pin in expected['expectedResourcePayloads'].items():
                assert hashlib.sha256(archive.read(name)).hexdigest() == pin, name

    def oem(self, maintained, current):
        import legacy121_release as legacy
        assembly_root = Path(self.receipt['destination'])
        assert assembly_root == legacy.FULL_ASSEMBLY_DESTINATION
        assert self.decoded == assembly_root/'target/decoded'
        for operation in maintained['operations']:
            if operation['path'].startswith('src/'):
                row = self.rows[operation['path']]
                assert row['destination'] == operation['path']
                assert row['sha256'] == operation['afterSha256'] == digest(assembly_root/operation['path'])
        return legacy.validate_oem_selection_inputs(assembly_root, self.plan, current,
                  {'profile':'full'}, Path(self.binding['selection']['path']))

    def exact_outside(self, owner, old, source, final):
        review_path = CONTROL/'121-full-exact-outside-mainline-review.json'
        assert digest(review_path) == '8108692c62eff8abc64ff7c9627cb67af0b79d8fb65a7a5f321d26887ef78055'
        review = read(review_path)
        assert review['decision'] == 'accepted-for-exact-121-full-final-comparison' and review['buildId'] == BUILD_ID
        assert review['candidate']['sha256'] == '6891013e33562562fa72b3eb57a04d46c70787b671bb1b93757f04770afde44c'
        candidate = read(bound(review['candidate']))
        expected = {'Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;', 'Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;'}
        assert set(review['owners']) == {i['owner'] for i in candidate['entries']} == expected
        assert len(candidate['entries']) == 2
        if owner not in expected:
            assert old == source == final, ('Class outside methods differs from signed baseline', owner)
            return
        entry = next(i for i in candidate['entries'] if i['owner'] == owner)
        def structure(value):
            return {'classAndAnnotations':list(value[0]), 'fields':{k:list(v) for k,v in sorted(value[1].items())}}
        def pin(value):
            return hashlib.sha256((json.dumps(value,ensure_ascii=False,sort_keys=True,indent=2)+'\n').encode('utf-8')).hexdigest()
        assert pin(entry['before']) == entry['beforeOutsideSha256']
        assert pin(entry['after']) == entry['afterOutsideSha256']
        assert structure(old) == entry['before'], ('Exact signed before structure differs',owner)
        assert structure(source) == structure(final) == entry['after'], ('Exact reviewed after structure differs',owner)
        assert digest(self.decoded/entry['path']) == entry['sourceSha256']

    def historical(self, hosts):
        """121 received host origins; semantic preservation is checked by the shared DEX loop."""
        from release_contract import file_map
        previous = file_map(self.previous)
        protected = {}
        assert len(hosts['files']) == len(self.binding['historicalHosts']) == 6
        assert {x['class'] for x in hosts['files']} == {x['class'] for x in self.binding['historicalHosts']}
        changes = {x['path']:x for x in self.plan['allowedChanges']}
        overlays = []
        for item in self.binding['historicalHosts']:
            name = item['path']
            assert previous[name] == item['previousInputSha256']
            self.assembly(name,item['assemblySha256'])
            if item['assemblySha256'] != item['previousInputSha256']:
                assert changes[name]['beforeSha256'] == item['previousInputSha256']
                assert changes[name]['afterSha256'] == item['assemblySha256']
                overlays.append(name)
            protected[str(self.decoded/name)] = item['assemblySha256']
        return protected, overlays

    def partition(self, owner, features):
        row = next(i for i in features['generated'] if i['class'] == owner)
        partition = row['path'].removeprefix('target/decoded/').split('/',1)[0]
        return ('classes' if partition == 'smali' else partition.replace('smali_',''))+'.dex'


def capture_before(path, pin):
    from l121_lyrics_feedback_direct import matches as feedback_matches, capture_before as feedback_capture
    if feedback_matches(path):
        return feedback_capture(path, pin)
    from lyrics_r7_direct import matches, capture_before as r7_capture_before
    if matches(path, '121'):
        return r7_capture_before(path, pin, '121')
    if Path(path) in (Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261205/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261205-attempt-02/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261205-attempt-04/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261205-attempt-05/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261205-attempt-06/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261206-attempt-09/input.json"), Path("E:/muwindown/日志/分析/车模灯效/实施准备/121诊断出包-20261206-historical-binding-successor/input.json"), Path("E:/muwindown/日志/分析/L实施准备/121联动修复-20261206/input.json")):
        from l121_ego_diagnostics import capture_before as capture_ego
        return capture_ego(path, pin)
    if Path(path)==Path('E:\\muwindown\\日志\\分析\\色带调研\\L实施准备\\121-successor-candidate-20261204\\fresh121\\input.json'):
        from l121_ribbon_successor import capture_before as capture_successor
        return capture_successor(path,pin)
    if Path(path)==Path('E:/muwindown/日志/分析/L双版优化接续/freeze-121/input.json'):
        from direct131_inputs import optimization_capture
        return optimization_capture(path,pin,'121')
    """Explicit execution-time capture, never run by candidate preparation."""
    import os
    from producer_outputs import plain
    direct = load(path, pin)
    audit = direct.audit
    assert not audit.exists(), 'Fresh audit required before producer'
    protected = {}
    for item in direct.binding['protectedFiles']:
        source = bound(item)
        protected[str(source)] = item['sha256']
    out = {}
    for item in (ROOT/'out').iterdir():
        if item.is_file():
            info = item.stat()
            out[item.name] = {'size':info.st_size,'mtimeNs':info.st_mtime_ns}
    assert not any((ROOT/'out'/(BUILD_ID+suffix)).exists() for suffix in ('.apk','.json','.aep.json'))
    audit.mkdir()
    value = {'schemaVersion':1,'kind':'direct121-before-producer','buildId':BUILD_ID,
             'verificationBindingSha256':pin,'producerCommandSha256':direct.binding['producerCommand']['sha256'],
             'environment':{k:v for k,v in os.environ.items() if k in ('JAVA_HOME','ANDROID_HOME','ANDROID_SDK_ROOT','PATH')},
             'protectedHashes':protected,'outBefore':out}
    with plain(audit/'direct121-execution-inputs.json').open('x',encoding='utf-8') as stream:
        json.dump(value,stream,ensure_ascii=False,indent=2)


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--capture-before-producer',action='store_true',required=True)
    parser.add_argument('--binding',type=Path,required=True)
    parser.add_argument('--binding-sha256',required=True)
    args = parser.parse_args()
    capture_before(args.binding,args.binding_sha256)
