"""Read-only artifact verifier; scalar-byte/line checks only, no device or decoder main."""
from pathlib import Path
import argparse
import datetime
import hashlib
import json
import struct
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parent


def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def local(name):
    path = (ROOT / name).resolve()
    assert path.is_relative_to(ROOT), name
    return path


def read(name):
    return json.loads(local(name).read_bytes())


def scalar_bytes(prop):
    tag = prop['type']
    value = prop['value']
    if tag == 'R':
        raw = value.encode('utf-8')
        return b'R' + struct.pack('>h', len(raw)) + raw
    return tag.encode('ascii') + struct.pack({'I': '>i', 'S': '>h', 'F': '>f', 'Z': '>B'}[tag], value)


def verify_content():
    pins = read('SOURCE-PINS.json')['sources'] + read('SUPPLEMENT-SOURCE-PINS.json')['sources']
    assert len(pins) == 50
    snapshots = 0
    for row in pins:
        path = Path(row['source'])
        assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], row['source']
        if 'snapshot' in row:
            path = local(row['snapshot'])
            assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], row['snapshot']
            snapshots += 1
    command = read('commands/compare.json')
    assert command['exitCode'] == 0 and command['deviceCommandsRun'] == 0 and command['targetCodeExecuted'] is False
    assert local(command['stderr']).read_bytes() == b''
    comparison = read('COMPARISON.json')
    scalar_count = line_count = 0
    selected_rows = 0
    allowed = set(read('SOURCE-PINS.json')['emittedPropertiesAllowlist'])
    for label in ['old', 'fresh']:
        current = comparison[label]
        assert current == read('evidence/' + label + '-comparison.json')
        raw = local('evidence/' + label + '-target.encoded').read_bytes()
        assert hashlib.sha256(raw).hexdigest() == current['decode']['targetSha256']
        names = read('evidence/' + label + '-property-index.json')
        commands = read('inputs/' + label + '/COMMANDS.json')
        for row in commands:
            suffix = '' if label == 'old' else '.bin'
            output = local('inputs/' + label + '/' + row['name'] + '.stdout' + suffix)
            assert output.stat().st_size == row['bytes'] and sha(output) == row['sha256']
            assert row['exitCode'] == 0
        rows = current['srAncestorChain'] + current['cardScrollChildrenAndDirectContents'] + current['otherHighLevelCardHosts']
        if label == 'fresh':
            dock = read('evidence/fresh-dock-card-hosts.json')
            rows += dock['hostRows']
            assert dock['parentScreenBounds'] == [6, 666, 588, 990]
        for node in rows:
            selected_rows += 1
            assert raw[node['mapOffset']:node['mapOffset'] + 1] == b'M'
            props = node['properties']
            assert set(props) <= allowed
            assert props['meta:__name__']['value'] == node['className']
            assert format(props['meta:__hash__']['value'] & 0xffffffff, 'x') == node['identity']
            assert props['id']['value'] == node['id']
            assert node['localBounds'] == [props['layout:' + k]['value'] for k in ['left', 'top', 'right', 'bottom']]
            for key, prop in props.items():
                assert 'occurrences' not in prop
                start, end = prop['valueOffset'], prop['endOffset']
                assert node['mapOffset'] < start < end < node['endOffset']
                assert raw[start:end] == scalar_bytes(prop), (label, node['identity'], key)
                key_offset = prop['keyOffset']
                assert raw[key_offset:key_offset + 1] == b'S'
                key_id = struct.unpack('>h', raw[key_offset + 1:key_offset + 3])[0]
                assert names[str(key_id)] == key and key_offset + 3 == start
                scalar_count += 1
        chain = current['srAncestorChain']
        assert len(chain) == 10 and chain[-1]['identity'] == '6b7dacc'
        x = current['windowOrigin']['window:left']
        y = current['windowOrigin']['window:top']
        for i, node in enumerate(chain):
            if i:
                parent = chain[i - 1]
                assert node['parentIdentity'] == parent['identity']
                assert parent['mapOffset'] < node['mapOffset'] < node['endOffset'] < parent['endOffset']
            props = node['properties']
            assert all(props[k]['value'] == 0 for k in ['scrolling:scrollX', 'scrolling:scrollY',
                'drawing:translationX', 'drawing:translationY', 'drawing:translationZ',
                'drawing:rotation', 'drawing:rotationX', 'drawing:rotationY'])
            assert all(props[k]['value'] == 1 for k in ['drawing:scaleX', 'drawing:scaleY', 'drawing:alpha', 'drawing:transitionAlpha'])
            x += node['localBounds'][0]
            y += node['localBounds'][1]
            l, t, r, b = node['localBounds']
            assert node['standardDerivedScreenBounds'] == [x, y, x + r - l, y + b - t]
        assert current['standardDerivedSurfaceScreenBounds'] == chain[-1]['standardDerivedScreenBounds']
        sf = current['surfaceFlinger']
        suffix = '' if label == 'old' else '.bin'
        lines = local('inputs/' + label + '/surface.stdout' + suffix).read_text(encoding='utf-8').splitlines()
        for block in ['composition', 'tree', 'parentBoundsTree']:
            for row in sf[block]:
                assert lines[row['line'] - 1] == row['text']
                line_count += 1
        all_outputs = [i + 1 for i, line in enumerate(lines) if ' - Output Layer ' in line]
        assert sf['allOutputLayerLineNumbers'] == all_outputs
        assert not any(sf['layerName'] in lines[i - 1] for i in all_outputs)
        assert sf['visibleRegionEmpty'] is True and any('VisibleRegion' in row['text'] and 'count=0' in row['text'] for row in sf['tree'])
        assert sf['preCropScreenBounds'] == [-576, 6, 6, 654] and sf['parentScreenCrop'] == [6, 6, 588, 1080]
        assert max(0, min(6, 588) - max(-576, 6)) == sf['cropIntersectionWidth'] == 0
        assert current['sfMinusStandardBounds'] == [sf['preCropScreenBounds'][i] - chain[-1]['standardDerivedScreenBounds'][i] for i in range(4)]
        for timing in current['timings']:
            for edge in ['start', 'end']:
                value = datetime.datetime.fromisoformat(timing[edge + 'Utc']).astimezone(datetime.timezone(datetime.timedelta(hours=8))).isoformat()
                assert timing[edge + 'AsiaShanghai'] == value
    assert comparison['old']['sfMinusStandardBounds'] == [-582, 0, -582, 0]
    assert comparison['fresh']['sfMinusStandardBounds'] == [0, 0, 0, 0]
    for key in ['mismatchContinuouslyPersistedProven', 'oldRootCauseProven', 'srRecoveryProven', 'internalSceneRenderingProven']:
        assert comparison['conclusions'][key] is False
    page = read('inputs/fresh/PAGE-LOG-RECEIPT.json')
    page_output = local('inputs/fresh/page-log.stdout.bin')
    assert page['bytes'] == page_output.stat().st_size == 29 and page['sha256'] == sha(page_output)
    assert page['exitCode'] == 0 and page['selectedLines'] == [] and page['historicalCompletenessProven'] is False
    assert local('inputs/fresh/page-log.stderr.bin').read_bytes() == b''
    correction = read('TIME-CORRECTION.json')
    assert correction['mainlineConfirmedInitialSpokenTimeMistake'] is True and correction['correctedLocalHour'] == 18
    for name in ['compare_capture.py', 'verify_evidence.py', 'seal_evidence.py']:
        compile(local(name).read_text(encoding='utf-8'), str(local(name)), 'exec')
    return dict(status='local_comparison_consistent', sourceHashesVerified=len(pins), snapshotsVerified=snapshots,
                selectedNodeRowsVerified=selected_rows, scalarByteReferencesVerified=scalar_count,
                sfLineReferencesVerified=line_count, oldStandardMinusSfMismatchPreserved=True,
                freshStandardGeometryMatchesSfOffscreen=True, pageLogTargetMatches=0,
                historicalPageSwitchAbsenceProven=False, srRecoveryProven=False, historicalRootCauseProven=False,
                deviceCommandsRunByThisTask=0, targetCodeExecuted=False, decoderMainRerun=False, verifierWrites=False)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--expected-seal')
    args = parser.parse_args()
    manifest = read('SHA256.json')
    receipt = read('SEAL.json')
    manifest_sha = sha(local('SHA256.json'))
    assert manifest_sha == receipt['manifestSha256']
    if args.expected_seal:
        assert args.expected_seal == manifest_sha
    paths = {r['path'] for r in manifest['files']}
    assert len(paths) == len(manifest['files'])
    actual = set()
    for path in ROOT.rglob('*'):
        assert not path.is_symlink(), str(path)
        if path.is_file():
            actual.add(path.relative_to(ROOT).as_posix())
    assert actual == paths | {'SHA256.json', 'SEAL.json'}, sorted(actual ^ (paths | {'SHA256.json', 'SEAL.json'}))
    for row in manifest['files']:
        path = local(row['path'])
        assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], row['path']
    assert len(paths) == manifest['fileCount'] == receipt['fileCount']
    assert sum(row['bytes'] for row in manifest['files']) == manifest['totalBytes'] == receipt['totalBytes']
    result = verify_content()
    result.update(manifestSha256=manifest_sha, manifestFiles=manifest['fileCount'],
                  manifestTotalBytes=manifest['totalBytes'], sealVerifiedReadOnly=True,
                  externallyPinnedSealChecked=bool(args.expected_seal))
    print(json.dumps(result, ensure_ascii=False))


if __name__ == '__main__':
    main()
