"""Finite L131 lyrics successor inputs for the original producer and verifier."""
import json
import os
import sys
from datetime import datetime
from pathlib import Path

from lyrics_r7_direct import Inputs as R7Inputs, ROOT, bound, read, sha, _independent, _relative

BATCH = Path('E:/muwindown/.work/l131-lyrics-feedback-20261211-r1')
CONTROL = BATCH / 'package-prep'
BINDING = CONTROL / 'binding.json'
KIND = 'l131-lyrics-feedback-direct-successor'
PARENT = Path('E:/muwindown/.work/lyrics-production-20261209-r7/bindings/1.3.1-full.input.json')
PARENT_SHA = '1250fbad5790c5107b19cb246f86bf621ecbbad9b4f6b6cb4dd330eef11f023d'
GENERATION = ROOT / '.work/l121-lyrics-feedback-20261211-r1/generation-r2/report.json'
BUILD_ID = 'multiwindow-full-05.33.33-20261212-lyrics-feedback-131-full'
TIME_TOKEN = 'L131' + '_BUILD_TIME_TOKEN'
FAMILIES = frozenset(('ExternalLyrics', 'HistoricalLyricsClient', 'LyricDiagnosticStore',
                      'LyricDocument', 'OfflineMusicDiagnostics', 'AlbumTieDiagnostics'))
MEDIA = 'Lcom/hozonauto/netahome/dockcard/media/'


def matches(path):
    return Path(path) == BINDING


def exact(ref, path):
    assert Path(ref['path']) == path, ('Unexpected successor reference', str(path))
    return bound(ref)


def load(path, pin):
    assert matches(path) and sha(path) == pin
    assert not sys.flags.optimize and not os.environ.get('PYTHONOPTIMIZE')
    return Inputs(Path(path), read(path))


def materialized(template, actual, build_time):
    if isinstance(template, str):
        assert actual == template.replace(TIME_TOKEN, build_time)
    elif isinstance(template, dict):
        assert isinstance(actual, dict) and actual.keys() == template.keys()
        for key in template:
            materialized(template[key], actual[key], build_time)
    elif isinstance(template, list):
        assert isinstance(actual, list) and len(actual) == len(template)
        for expected, observed in zip(template, actual):
            materialized(expected, observed, build_time)
    else:
        assert actual == template


class Inputs(R7Inputs):
    def __init__(self, path, binding):
        from producer_outputs import load_contract, plain
        from release_contract import file_map, current_inputs
        assert path == BINDING and binding['schemaVersion'] == 1 and binding['kind'] == KIND
        self.path, self.binding, self.version, self.consumer = path, dict(binding), '131', '1.3.1-full'
        assert binding['consumerId'] == self.consumer
        self.tools = binding['tools']
        required = ('scripts/l131_lyrics_feedback_direct.py', 'scripts/direct121_inputs.py',
                    'scripts/verify_release.py', 'scripts/lyrics_r7_direct.py',
                    'scripts/l121_ribbon_successor.py', '.tools/app-enhance/scripts/producer_outputs.py',
                    '.tools/app-enhance/scripts/build_aep.py', 'scripts/release_contract.py')
        assert {str(ROOT / name) for name in required} <= self.tools.keys()
        for name, pin in self.tools.items():
            assert sha(plain(name)) == pin, name
        self.delegation = read(exact(binding['delegation'], CONTROL / 'delegation.json'))
        assignment = self.delegation
        assert assignment['schemaVersion'] == 1 and assignment['kind'] == 'mainline-l131-lyrics-feedback-assignment'
        assert assignment['mainline'] == {'threadId': 'b8b3ed04-dee9-4eb0-8bb7-1c6a0f925fdc', 'host': 'local'}
        assert assignment['assignmentEffective'] is True
        assert assignment['builderHost'] == assignment['reviewerHost'] == 'local'
        assert assignment['builderId'] != assignment['reviewerId']
        assert assignment['allowedReviewers'] == [assignment['reviewerId']]
        assert assignment['bindingPath'] == str(BINDING) and assignment['consumerId'] == self.consumer
        self.build_id = binding['buildId']
        assert self.build_id == BUILD_ID and 'buildTime' not in binding
        recipe = read(exact(binding['launchRecipe'], CONTROL / 'launch-recipe.json'))
        assert recipe['schemaVersion'] == 1 and recipe['kind'] == 'l131-lyrics-feedback-launch-recipe'
        assert recipe['buildId'] == BUILD_ID and recipe['bindingPath'] == str(BINDING)
        assert recipe['delegation'] == binding['delegation']
        assert recipe['timeToken'] == TIME_TOKEN and recipe['launchTimePath'] == str(CONTROL / 'launch-time.json')
        launcher = exact(recipe['launcher'], CONTROL / 'launch_131.py')
        assert self.tools[str(launcher)] == recipe['launcher']['sha256']
        subject = dict(recipe)
        subject.pop('review')
        _independent(recipe['review'], 'independent-l131-lyrics-launch-recipe-review',
                     subject, assignment, self.tools, binding['delegation'])
        launch = read(CONTROL / 'launch-time.json')
        assert launch['schemaVersion'] == 1 and launch['kind'] == 'l131-lyrics-feedback-launch-time'
        assert launch['buildId'] == self.build_id == assignment['buildId']
        assert launch['bindingPath'] == str(BINDING) and launch['delegation'] == binding['delegation']
        assert launch['bindingSha256'] == sha(BINDING)
        assert launch['recipeSha256'] == binding['launchRecipe']['sha256'] and launch['launcher'] == recipe['launcher']
        self.build_time = launch['buildTime']
        started = datetime.fromisoformat(launch['entryStartedAt'])
        assert started.utcoffset() is not None and started.utcoffset().total_seconds() == 28800
        assert started.strftime('%Y-%m-%d %H:%M:%S') == self.build_time
        approved_day = datetime.strptime(recipe['approvedLaunchDate'], '%Y-%m-%d').strftime('%Y-%m-%d')
        assert approved_day == recipe['approvedLaunchDate'] == started.strftime('%Y-%m-%d')
        for key in ('plan', 'metadata', 'producerCommand'):
            template = read(exact(binding[key + 'Template'], CONTROL / (key + '.template.json')))
            actual = read(exact(launch[key], CONTROL / 'runtime' / (key + '.json')))
            materialized(template, actual, self.build_time)
            self.binding[key] = launch[key]
        subject = dict(binding)
        subject.pop('executionReview')
        self.review = _independent(binding['executionReview'], 'independent-l131-lyrics-execution-review',
                                   subject, assignment, self.tools, binding['delegation'])
        authority = read(exact(binding['releaseAuthority'], CONTROL / 'authority.json'))
        assert authority['workspaceRoot'] == str(ROOT) and authority['toolBindings'] == self.tools
        assert authority['builderId'] == assignment['builderId']
        assert authority['allowedReviewers'] == assignment['allowedReviewers']
        assert authority['delegation'] == binding['delegation']
        assert authority['scopeId'] == assignment['scopeId'] == launch['scopeId']
        subject = dict(authority)
        subject.pop('reviewEvidence')
        _independent(authority['reviewEvidence'], 'independent-direct-input-review',
                     subject, assignment, self.tools, binding['delegation'])
        self.contract = load_contract(ROOT, exact(binding['producerContract'], CONTROL / 'contract.json'),
                                      binding['producerContract']['sha256'], authority, [assignment])
        self.audit = Path(self.contract['audit'])
        assert self.audit == Path(binding['audit']) == ROOT / '.work/release-multiwindow-full-053333-20261212-lyrics-feedback-131-full'
        assert self.contract['buildId'] == self.build_id
        self.plan = read(bound(self.binding['plan']))
        self.command = read(bound(self.binding['producerCommand']))
        assert self.command['argv'].count('--build-time') == 1
        assert self._arg('--build-time') == self.build_time
        assert self.plan['buildId'] == self.build_id and self.plan['buildTime'] == self.build_time
        assert self.plan['featureProfile'] == 'full' and self.plan['target'] == 'ep32-2.0.0'
        assert self.plan['diagnosticTransport'] == 'MWEnhance-logcat-v1'
        self.assembly = read(exact(binding['assembly'], CONTROL / 'assembly.json'))
        assembly = self.assembly
        assert assembly['schemaVersion'] == 1 and assembly['kind'] == 'l131-lyrics-feedback-assembly'
        assert assembly['consumerId'] == self.consumer
        assert assembly['parentBinding'] == binding['parentBinding']
        assert binding['parentBinding']['sha256'] == PARENT_SHA
        parent = read(exact(binding['parentBinding'], PARENT))
        for name, pin in parent['protectedHashes'].items():
            assert binding['protectedHashes'][name] == self.tools.get(name, pin)
        original_command = read(bound(parent['producerCommand']))
        assert self.command['argv'][5::2] == original_command['argv'][5::2]
        mutable = {'--decoded', '--metadata', '--build-id', '--build-time', '--work-dir',
                   '--sign-work-dir', '--producer-receipt', '--producer-contract', '--producer-contract-sha256'}
        original_argv = original_command['argv']
        for index in range(5, len(original_argv), 2):
            if original_argv[index] not in mutable:
                assert self._arg(original_argv[index]) == original_argv[index + 1]
        self.parent_expected = read(bound(parent['expectedInputs']))
        assert assembly['sourceManifest'] == binding['sourceFreeze']
        manifest = read(exact(binding['sourceFreeze'], CONTROL / 'source-manifest.json'))
        body = {key: manifest[key] for key in ('schemaVersion', 'kind', 'buildId', 'profile', 'projectRoot', 'inputs', 'tools')}
        import hashlib
        manifest_sha = hashlib.sha256(json.dumps(body, sort_keys=True, separators=(',', ':'), ensure_ascii=False).encode()).hexdigest()
        assert manifest['inputSetSha256'] == manifest_sha
        assert manifest['kind'] == 'enhancement-incremental-manifest' and manifest['profile'] == 'full'
        assert Path(manifest['projectRoot']) == ROOT
        for ref in manifest['inputs'] + manifest['tools']:
            bound(ref)
        delta_sources = read(exact(assembly['sourceDelta'], CONTROL / 'source-delta.json'))
        for row in delta_sources:
            assert sha(row['path']) == row['sha256']
        generation = read(exact(assembly['generation'], GENERATION))
        assert generation['schema'] == 'feature-generation-report-v1' and generation['status'] == 'passed'
        assert generation['inputsUnchanged'] is True and generation['stubInDex'] is False and generation['installed'] is False
        assert len(generation['commands']) == 9 and all(row['exitCode'] == 0 for row in generation['commands'])
        assert generation['staticChecks']['errors'] == []
        transitions = {row['path']: row for row in assembly['sourceTransition']}
        for row in generation['sources']:
            source_path = ROOT / row['path']
            expected_pin = transitions[str(source_path)]['candidate']['sha256'] if str(source_path) in transitions else row['sha256']
            assert sha(source_path) == expected_pin
        generated = {_relative(row['path']): row for row in generation['generated']}
        assert len(generated) == len(generation['generated'])
        six = {name for name, row in generated.items()
               if row['class'].startswith(MEDIA) and row['class'][len(MEDIA):].split('$', 1)[0].removesuffix(';') in FAMILIES}
        exits = read(exact(assembly['generationExit'], Path('E:/muwindown/.work/l121-lyrics-feedback-20261211-r1/generation-r2-wrapper-exit.json')))
        assert set(exits) == {'wrapperExitCode', 'nativeExitCode', 'probeNativeExitCode',
                              'startedAt', 'completedAt', 'fullBuild', 'installed'}
        assert all(type(exits[key]) is int for key in ('nativeExitCode', 'wrapperExitCode', 'probeNativeExitCode'))
        assert exits['nativeExitCode'] == exits['wrapperExitCode'] == exits['probeNativeExitCode'] == 0
        assert exits['installed'] is False and exits['fullBuild'] is False
        generation_start, generation_end = (datetime.fromisoformat(exits[key]) for key in ('startedAt', 'completedAt'))
        assert all(value.utcoffset() is not None and value.utcoffset().total_seconds() == 28800
                   for value in (generation_start, generation_end))
        assert generation_start <= generation_end
        self.decoded = plain(binding['decodedRoot'])
        assert self.decoded == plain(assembly['decodedRoot'])
        assert self.decoded == Path(parent['decodedRoot']) and self.decoded.name == '1.3.1-full' and self.decoded.is_dir()
        assert binding['expectedInputs'] == assembly['expectedInputs']
        self.expected = read(bound(binding['expectedInputs']))
        assert self.expected == current_inputs(self.decoded)
        after = dict(self.parent_expected)
        lifecycle = {row['targetPathInDecoded']: row for row in assembly['lifecycle']}
        assert len(lifecycle) == 2
        delta = assembly['delta']
        assert len({row['path'] for row in delta}) == len(delta)
        for row in delta:
            relative = _relative(row['path'])
            assert relative == row['path'] and row['beforeSha256'] == after.get(relative)
            assert relative in six or relative in lifecycle or relative == 'assets/lyrics-build.json', 'Change outside six lyric families, lifecycle and build identity'
            assert row['afterSha256'] is not None, 'Removed inputs require a separately reviewed verifier seam'
            assert row['beforeSha256'] != row['afterSha256']
            assert sha(bound(row['source'])) == row['afterSha256'] == sha(self.decoded / relative)
            after[relative] = row['afterSha256']
        assert after == self.expected, 'Change outside exact successor delta'
        for key in ('previousRecord', 'previousApk', 'stock', 'normalizer', 'baselineProviders',
                    'historicalHosts', 'loggerSelection', 'stockDecodedInventory'):
            assert binding[key] == parent[key], ('Inherited input changed', key)
        self.previous = read(bound(binding['previousRecord']))
        self.before = file_map(self.previous)
        providers = read(bound(binding['baselineProviders']))
        rows = providers['found'] if isinstance(providers, dict) else providers
        self.preimages = {}
        for row in rows:
            relative = _relative(row.get('destination', row.get('path', '')))
            assert relative not in self.preimages and row['sha256'] == self.before[relative]
            self.preimages[relative] = plain(row['source'])
        assert self.preimages.keys() == self.before.keys()
        self.overlays = assembly['features']
        assert len({row['path'] for row in self.overlays}) == len(self.overlays)
        assert len({row['classDescriptor'] for row in self.overlays}) == len(self.overlays)
        inherited = {row['path']: row for row in read(bound(parent['overlay']))}
        selected = {row['path']: row for row in self.overlays}
        assert six <= selected.keys()
        assert {row['class'][len(MEDIA):].split('$', 1)[0].removesuffix(';')
                for name, row in generated.items() if name in six} == FAMILIES
        assert selected.keys() == inherited.keys() | six | lifecycle.keys()
        from snapshot_log_methods import parse_methods
        for relative, row in selected.items():
            assert _relative(relative) == relative and relative.endswith('.smali')
            source = bound(row['source'])
            assert sha(source) == row['afterSha256'] == self.expected[relative]
            assert parse_methods(source.read_bytes())[0] == row['classDescriptor']
            if relative in six:
                actual = generated[relative]
                assert source == ROOT / actual['generatedPath'] and row['afterSha256'] == actual['sha256']
                assert row['classDescriptor'] == actual['class']
            elif relative in lifecycle:
                assert row['source'] == lifecycle[relative]['selectedSource']
                assert row['afterSha256'] == lifecycle[relative]['selectedSource']['sha256']
            else:
                assert row['afterSha256'] == inherited[relative]['afterSha256']
                assert row['classDescriptor'] == inherited[relative]['classDescriptor']
        self.changes = {name for name in self.before.keys() | self.expected.keys()
                        if self.before.get(name) != self.expected.get(name)}
        declared = {row['path']: row for row in self.plan['allowedChanges']}
        assert len(declared) == len(self.plan['allowedChanges']) and declared.keys() == self.changes
        assert {name for name in self.changes if name.endswith('.smali')} <= selected.keys()
        for relative, row in declared.items():
            assert row['beforeSha256'] == self.before.get(relative)
            assert row['afterSha256'] == self.expected.get(relative) and row['afterSha256'] is not None
        self.metadata_path = bound(self.binding['metadata'])
        metadata, old_metadata = read(self.metadata_path), read(bound(parent['metadata']))
        assert metadata.keys() == old_metadata.keys()
        assert metadata['description'].endswith('\n【本批发行时间】' + self.build_time)
        for key in old_metadata:
            if key not in ('description', 'offlineAepLabel'):
                assert metadata[key] == old_metadata[key], ('Stable metadata changed', key)
        expected_label = dict(old_metadata['offlineAepLabel'])
        expected_label['productVersion'] = 'V1.3.1-一'
        assert metadata['offlineAepLabel'] == expected_label
        self.baseline = read(bound(binding['normalizer']))
        self.compatibility = {'preflight': self.baseline['preflight'],
                              'compatibility': self.baseline['preflight']['compatibility'],
                              'normalizedSource': self.baseline['normalizedSource']}
        self.inputs = {'original': bound(binding['stock']), 'previousApk': bound(binding['previousApk']),
                       'authorProfile': Path(self._arg('--author-profile'))}
        assert binding['previousApk']['sha256'] == self.previous['sha256']
        assert self.inputs['previousApk'].stat().st_size == self.previous['filesize']
        assert binding['stock']['sha256'] == self.previous['originalApkSha256']
        prior = self.plan['comparisonBaseline']['apk']
        assert Path(prior['path']) == self.inputs['previousApk']
        assert prior['sha256'] == binding['previousApk']['sha256'] and prior['size'] == self.previous['filesize']
        assert self.plan['featureGenerationDelta'] == binding['featureGenerationDelta']
        assert binding['featureGenerationDelta'] == {
            'schemaVersion': 1, 'kind': 'l131-lyrics-feedback-generation-provenance',
            'generation': assembly['generation'], 'generationExit': assembly['generationExit'],
            'sourceManifest': binding['sourceFreeze'], 'sourceDelta': assembly['sourceDelta'],
            'assembly': binding['assembly']}
        identity_path = bound(binding['identityAsset'])
        assert self.expected['assets/lyrics-build.json'] == sha(identity_path)
        identity = read(identity_path)
        assert set(identity) == {'buildId', 'versionProfile', 'packageProfile', 'consumerId',
                                 'generationSha256', 'sourceManifestSha256'}
        assert identity['versionProfile'] == '1.3.1' and identity['packageProfile'] == 'full'
        assert identity['buildId'] == self.build_id and 'buildTime' not in identity
        assert identity['consumerId'] == self.consumer and identity['generationSha256'] == assembly['generation']['sha256']
        assert identity['sourceManifestSha256'] == binding['sourceFreeze']['sha256']
        self.maintained = {'profileId': 'full', 'enhancementId': read(self.metadata_path)['enhancementId'],
                           'expectedInputs': binding['expectedInputs'], 'sourceFreeze': binding['sourceFreeze']}
        self.binding['buildTime'] = self.build_time
        self._arguments()

    def logcat_final(self, classes):
        import re
        from l121_ribbon_successor import Inputs as Original121
        policy = self.binding['logcatAssertions']
        assert policy['sha256'] == 'dd6fae832ec44377cb20ed92dbc12a11732ed2cfab401201bc1ac762498ed1c3'
        bound(policy)
        owner = 'Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;'
        _, methods, _ = classes[owner]
        permitted_types = {'Ljava/io/File;', 'Ljava/io/IOException;', 'Ljava/io/RandomAccessFile;',
                           'Ljava/io/FileOutputStream;', 'Ljava/nio/channels/FileChannel;',
                           'Ljava/nio/channels/FileLock;'}
        io_methods = set()
        for signature, method in methods.items():
            references = set(re.findall(r'L(?:java/io|java/nio/channels)/[^;\s]+;', method['text']))
            if references:
                assert references <= permitted_types, (signature, references)
                io_methods.add(signature)
        assert io_methods == {'journalInitialize()V', 'journal(Ljava/lang/String;)V'}
        return Original121.logcat_final(self, classes)

    def resources(self, record, apk):
        return R7Inputs.resources(self, record, apk)

    def execution(self):
        capture = read(self.audit / 'direct131-execution-inputs.json')
        assert capture['successorKind'] == KIND
        assert capture['launchTimeSha256'] == sha(CONTROL / 'launch-time.json')
        return R7Inputs.execution(self)

    def exact_outside(self, owner, before, source, final):
        row = next(row for row in self.overlays if row['classDescriptor'] == owner)
        relative = row['path']
        assert sha(self.preimages[relative]) == self.before[relative]
        return R7Inputs.exact_outside(self, owner, before, source, final)


def capture_before(path, pin):
    from aep import aep_name
    instance = load(path, pin)
    assert instance.audit.is_dir() and {entry.name for entry in instance.audit.iterdir()} == {'temp'}
    assert (instance.audit / 'temp').is_dir()
    assert {key: os.environ.get(key) for key in instance.command['environment']} == instance.command['environment']
    for name, pin_value in instance.binding['protectedHashes'].items():
        assert sha(name) == pin_value
    metadata = read(instance.metadata_path)
    label = tuple(metadata['offlineAepLabel'][key] for key in ('application', 'model', 'productVersion'))
    names = [instance.build_id + suffix for suffix in ('.apk', '.json', '.aep.json')]
    names.append(aep_name({'target': instance.plan['target'], 'buildTime': instance.build_time}, label))
    assert not any((ROOT / 'out' / name).exists() for name in names)
    before = {entry.relative_to(ROOT / 'out').as_posix(): {'size': entry.stat().st_size, 'mtimeNs': entry.stat().st_mtime_ns}
              for entry in (ROOT / 'out').rglob('*') if entry.is_file()}
    value = {'kind': 'lyrics-r7-before-producer', 'successorKind': KIND,
             'launchTimeSha256': sha(CONTROL / 'launch-time.json'),
             'buildId': instance.build_id, 'bindingSha256': sha(path),
             'commandSha256': instance.binding['producerCommand']['sha256'],
             'environment': instance.command['environment'], 'protectedHashes': instance.binding['protectedHashes'],
             'outBefore': before}
    with (instance.audit / 'direct131-execution-inputs.json').open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
