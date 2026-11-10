"""Compare only fixed local captures. No device invocation, target execution, or callback decode."""
from pathlib import Path
import datetime
import hashlib
import importlib.util
import io
import json
import re
import sys
import zipfile

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parent
APP = ROOT.parents[1]
OLD = APP / 'patches/sr-desktop-clip-analysis-20261110'
FRESH = APP / '.work/sr-readonly-followup-20261110'
TARGET = '965899c com.hozonauto.multiwindow/com.hozonauto.multiwindow.MainActivity'
LAYER = 'SurfaceView - com.hozonauto.multiwindow/com.hozonauto.multiwindow.MainActivity#0'
BOUNDS = 'Bounds for - com.hozonauto.multiwindow/com.hozonauto.multiwindow.MainActivity#0'
SCOPE = 'local capture comparison only; sequential non-atomic samples; no SR recovery, internal rendering, historical trigger, callback execution or continuous failure proof'
ZERO = ['scrolling:scrollX', 'scrolling:scrollY', 'drawing:translationX', 'drawing:translationY',
        'drawing:translationZ', 'drawing:rotation', 'drawing:rotationX', 'drawing:rotationY']
ONE = ['drawing:scaleX', 'drawing:scaleY', 'drawing:alpha', 'drawing:transitionAlpha']
KEYS = ['meta:__name__', 'meta:__hash__', 'meta:__childCount__', 'id', 'misc:visibility',
        'drawing:clipBounds', 'drawing:clipChildren', 'drawing:clipToPadding',
        *ZERO, *ONE, *['layout:' + k for k in ['left', 'top', 'right', 'bottom', 'width', 'height']],
        *['padding:padding' + k for k in ['Left', 'Right', 'Top', 'Bottom']]]


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def emit(name, obj):
    path = ROOT / name
    assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True, exist_ok=True)
    raw = obj if isinstance(obj, bytes) else (json.dumps(obj, ensure_ascii=False, indent=2) + '\n').encode('utf-8')
    with path.open('xb') as stream:
        stream.write(raw)


def scalar(node, name):
    item = node['properties'][name]
    assert 'occurrences' not in item, (node['identity'], name, 'ambiguous property')
    return item['value']


def local_bounds(node):
    return [scalar(node, 'layout:' + key) for key in ['left', 'top', 'right', 'bottom']]


def ancestry(node, byid):
    chain = [node]
    while chain[-1]['parentIdentity'] is not None:
        chain.append(byid[chain[-1]['parentIdentity']])
    return list(reversed(chain))


def geometry(node, byid, origin):
    chain = ancestry(node, byid)
    assert all(scalar(n, k) == 0 for n in chain for k in ZERO)
    assert all(scalar(n, k) == 1 for n in chain for k in ONE)
    # Standard exported transforms are identity. Ancestor scroll is already confirmed zero.
    x = origin['window:left'] + sum(scalar(n, 'layout:left') for n in chain)
    y = origin['window:top'] + sum(scalar(n, 'layout:top') for n in chain)
    l, t, r, b = local_bounds(node)
    return [x, y, x + r - l, y + b - t]


def selected_node(node, byid, origin):
    return dict(identity=node['identity'], parentIdentity=node['parentIdentity'], path=node['path'],
                className=node['class'], id=scalar(node, 'id'), mapOffset=node['mapOffset'],
                endOffset=node['endOffset'], localBounds=local_bounds(node),
                standardDerivedScreenBounds=geometry(node, byid, origin),
                properties={k: node['properties'][k] for k in KEYS if k in node['properties']})


def sf_evidence(raw):
    lines = raw.decode('utf-8').splitlines()
    def block(predicate, count):
        starts = [i for i, line in enumerate(lines) if predicate(line)]
        assert len(starts) == 1, starts
        start = starts[0]
        return [dict(line=i + 1, text=lines[i]) for i in range(start, start + count)]
    comp = block(lambda s: s.startswith('* Layer ') and s.endswith('(' + LAYER + ')'), 16)
    tree = block(lambda s: s == '+ BufferQueueLayer (' + LAYER + ')', 8)
    bounds = block(lambda s: s == '+ ContainerLayer (' + BOUNDS + ')', 8)
    matrix = [list(map(float, comp[i]['text'].split())) for i in (2, 3, 4)]
    assert matrix == [[1., 0., -576.], [0., 1., 6.], [0., 0., 1.]]
    state = next(row['text'] for row in tree if 'pos=(' in row['text'])
    match = re.search(r'pos=\((-?\d+),(-?\d+)\), size=\(\s*(\d+),\s*(\d+)\), crop=\[\s*(-?\d+),\s*(-?\d+),\s*(-?\d+),\s*(-?\d+)\]', state)
    assert match
    values = list(map(int, match.groups()))
    pos, size, crop = values[:2], values[2:4], values[4:]
    assert pos == [-576, 6] and size == [582, 648] and crop == [0, 0, 582, 648]
    assert any('VisibleRegion' in row['text'] and 'count=0' in row['text'] for row in tree)
    assert any('geomLayerBounds=[582.000000 0.000000 582.000000 648.000000]' in row['text'] for row in comp)
    assert any('pos=(6,6)' in row['text'] and 'crop=[  0,   0, 582, 1074]' in row['text'] for row in bounds)
    outputs = [i + 1 for i, line in enumerate(lines) if ' - Output Layer ' in line]
    target_outputs = [i for i in outputs if LAYER in lines[i - 1]]
    assert not target_outputs
    return dict(layerName=LAYER, compositionLayerAddress=comp[0]['text'].split()[2],
                compositionTransform=matrix, surfacePosition=pos, surfaceSize=size, surfaceLocalCrop=crop,
                preCropScreenBounds=[-576, 6, 6, 654], parentPosition=[6, 6],
                parentLocalCrop=[0, 0, 582, 1074], parentScreenCrop=[6, 6, 588, 1080],
                effectiveLocalLayerBounds=[582, 0, 582, 648], visibleRegionEmpty=True,
                targetOutputLayerEntries=target_outputs, allOutputLayerLineNumbers=outputs,
                cropIntersectionWidth=0, composition=comp, tree=tree, parentBoundsTree=bounds,
                bufferContentsAssessed=False)


def main():
    assert not (ROOT / 'SOURCE-PINS.json').exists()
    sources = []
    def pin(path, snapshot=None, expected=None):
        raw = path.read_bytes()
        if expected is not None:
            assert sha(raw) == expected, str(path)
        row = dict(source=str(path), bytes=len(raw), sha256=sha(raw))
        if snapshot:
            emit(snapshot, raw)
            row['snapshot'] = snapshot
        sources.append(row)
        return raw

    prior = json.loads(pin(OLD / 'SOURCE-DIGESTS.json', 'inputs/old/SOURCE-DIGESTS.json'))
    old_pins = {row['snapshot']: row for row in prior['sources']}
    for name in ['capture.py', 'analyze.py', 'COMMANDS.json', 'FRESH-DECODE.json']:
        pin(FRESH / name, 'inputs/fresh/' + name)
    fresh_receipt = json.loads((ROOT / 'inputs/fresh/FRESH-DECODE.json').read_bytes())
    decoder_path = OLD / 'decode_encodedviews.py'
    pin(decoder_path, 'inputs/tools/decode_encodedviews.py', fresh_receipt['decoderSha256'])
    decoder_spec = importlib.util.spec_from_file_location('unchanged_view_data_decoder', decoder_path)
    decoder = importlib.util.module_from_spec(decoder_spec)
    decoder_spec.loader.exec_module(decoder)  # Definitions only; never call main/save.
    for name in ['CORRELATION.json', 'zip-and-format-receipt.json', 'multiwindow.encoded', 'property-index.json']:
        pin(OLD / 'analysis/encodedviews-r2' / name, 'inputs/old/' + name)
    pin(OLD / 'analysis/encodedviews-r2/multiwindow-flat-views.json')
    old_flat = json.loads((OLD / 'analysis/encodedviews-r2/multiwindow-flat-views.json').read_bytes())
    mechanism = APP / 'patches/sr-position-recovery-analysis-20261110'
    mechanism_pins = json.loads(pin(mechanism / 'SOURCE-PINS.json', 'inputs/prior-mechanism-SOURCE-PINS.json'))
    mechanism_index = {r['source']: r['sha256'] for r in mechanism_pins['sources']}
    correlation_path = OLD / 'analysis/encodedviews-r2/CORRELATION.json'
    assert sha(correlation_path.read_bytes()) == mechanism_index[str(correlation_path)]
    pin(mechanism / 'REPORT.md', 'inputs/prior-mechanism-REPORT.md')
    forensic = APP / 'patches/sr-oem-callback-forensic-20261110'
    pin(forensic / 'REPORT.md', 'inputs/prior-forensic-REPORT.md')
    seal = json.loads(pin(forensic / 'SEAL.json', 'inputs/prior-forensic-SEAL.json'))
    forensic_manifest = json.loads(pin(forensic / 'SHA256.json', 'inputs/prior-forensic-SHA256.json',
                                     '9090652352c99fa632d8a6f2569537fc8e9c1e458f96e8c3bf4eadeddbf6831e'))
    assert seal['manifestSha256'] == '9090652352c99fa632d8a6f2569537fc8e9c1e458f96e8c3bf4eadeddbf6831e'
    forensic_report = next(row for row in forensic_manifest['files'] if row['path'] == 'REPORT.md')
    assert sha((forensic / 'REPORT.md').read_bytes()) == forensic_report['sha256']

    comparisons = {}
    for label in ['old', 'fresh']:
        old = label == 'old'
        source_dir = OLD / 'inputs/encodedviews-153639' if old else FRESH
        command_path = source_dir / 'COMMANDS.json'
        if old:
            source_row = old_pins['inputs/encodedviews-153639/COMMANDS.json']
            command_raw = pin(command_path, 'inputs/old/COMMANDS.json', source_row['sha256'])
            pin(Path(source_row['source']), expected=source_row['sha256'])
        else:
            command_raw = command_path.read_bytes()
        commands = json.loads(command_raw)
        assert len(commands) == (4 if old else 6) and all(row['exitCode'] == 0 for row in commands)
        streams = {}
        for row in commands:
            for kind in ['stdout', 'stderr']:
                name = row['name'] + '.' + kind + ('' if old else '.bin')
                path = source_dir / name
                expected = None
                if old:
                    prior_row = old_pins['inputs/encodedviews-153639/' + name]
                    expected = prior_row['sha256']
                raw = pin(path, 'inputs/' + label + '/' + name, expected)
                if old:
                    pin(Path(prior_row['source']), expected=expected)
                if kind == 'stderr':
                    assert raw == b''
                else:
                    assert len(raw) == row['bytes'] and sha(raw) == row['sha256']
                    streams[row['name']] = raw
        assert streams['pid-before'] == streams['pid-after'] and streams['pid-before'].strip() == b'27122'
        with zipfile.ZipFile(io.BytesIO(streams['encodedviews'])) as archive:
            assert archive.testzip() is None
            assert [name for name in archive.namelist() if name.endswith('com.hozonauto.multiwindow/com.hozonauto.multiwindow.MainActivity')] == [TARGET]
            target = archive.read(TARGET)
            info = archive.getinfo(TARGET)
        reader = decoder.DataReader(target)
        items = []
        while reader.pos < len(target):
            items.append(reader.value())
        assert reader.pos == len(target)
        assert b''.join(decoder.original_bytes(item) for item in items) == target
        assert [item['type'] for item in items] == ['S', 'I', 'S', 'I', 'M', 'M']
        names = {row['keyId']: row['data']['value'] for row in items[-1]['value'][1:]}
        assert len(names) == len(set(names.values()))
        nodes = decoder.flatten_views(decoder.resolve_value(items[-2], names))
        byid = {node['identity']: node for node in nodes}
        assert len(byid) == len(nodes)
        origin = {names[items[i]['value']]: items[i + 1]['value'] for i in (0, 2)}
        assert origin == {'window:left': 6, 'window:top': 6}
        chain = ancestry(byid['6b7dacc'], byid)
        assert len(chain) == 10
        if old:
            assert target == (ROOT / 'inputs/old/multiwindow.encoded').read_bytes()
            assert nodes == old_flat  # Full structural match, no historical tool main rerun.
            assert len(nodes) == 249
        else:
            assert len(nodes) == fresh_receipt['viewCount'] == 252
            assert origin == fresh_receipt['windowOrigin']
            rebuilt_chain = [dict(className=n['class'], identity=n['identity'],
                properties={k: v['value'] for k, v in n['properties'].items()
                            if k.startswith(('layout:', 'scrolling:', 'drawing:')) or k in ('id', 'misc:visibility')}) for n in chain]
            expected_chain = [dict(className=n['class'], identity=n['identity'], properties=n['properties'])
                              for n in fresh_receipt['surfaceAncestorChains'][0]]
            assert rebuilt_chain == expected_chain
        emit('evidence/' + label + '-target.encoded', target)
        emit('evidence/' + label + '-property-index.json', {str(k): v for k, v in names.items()})
        chain_rows = [selected_node(n, byid, origin) for n in chain]
        assert all(scalar(n, 'misc:visibility') == 0 and scalar(n, 'drawing:clipBounds') == '' for n in chain)
        assert all(scalar(n, 'drawing:clipChildren') is True and scalar(n, 'drawing:clipToPadding') is True
                   and all(scalar(n, 'padding:padding' + k) == 0 for k in ['Left', 'Right', 'Top', 'Bottom']) for n in chain[:-1])
        card_children = [n for n in nodes if n['parentIdentity'] == 'f4eb20f']
        assert [n['identity'] for n in card_children] == ['14baa1b', 'bbabdcd']
        card_child_ids = {n['identity'] for n in card_children}
        card_rows = [selected_node(n, byid, origin) for n in nodes
                     if n['identity'] in card_child_ids or n['parentIdentity'] in card_child_ids]
        # Other high-level card hosts, limited to class/id/geometry. No media/text properties.
        host_nodes = [n for n in nodes if n['parentIdentity'] in ['18fef70', '6edd7b8']]
        host_rows = [selected_node(n, byid, origin) for n in host_nodes]
        sf = sf_evidence(streams['surface'])
        derived = chain_rows[-1]['standardDerivedScreenBounds']
        delta = [sf['preCropScreenBounds'][i] - derived[i] for i in range(4)]
        absent = {term: [name for name in names.values() if term.casefold() in name.casefold()] for term in
                  ['currentPage', 'overridePage', 'isMoveFromUser', 'mScreenRect', 'mRTLastReportedPosition',
                   'mRtHandlingPositionUpdates', 'mClipSurfaceToBounds', 'clipToOutline', 'animationMatrix']}
        assert all(not matches for matches in absent.values())
        timings = []
        for command in commands:
            timings.append(dict(name=command['name'], startUtc=command['startUtc'], endUtc=command['endUtc'],
                startAsiaShanghai=datetime.datetime.fromisoformat(command['startUtc']).astimezone(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
                endAsiaShanghai=datetime.datetime.fromisoformat(command['endUtc']).astimezone(datetime.timezone(datetime.timedelta(hours=8))).isoformat(), exitCode=command['exitCode']))
        decode = dict(zipSha256=sha(streams['encodedviews']), targetMember=TARGET, targetBytes=len(target),
                      targetSha256=sha(target), targetCrc32=f'{info.CRC:08x}', zipCrcsValid=True,
                      exactOriginalByteReconstruction=True, allTargetBytesConsumed=True,
                      viewCount=len(nodes), propertyNames=len(names),
                      matchesExistingDecodedData=True, existingDecodedBinding='complete old flat records' if old else 'complete published fresh SR chain',
                      decoderSha256=sha(decoder_path.read_bytes()),
                      independentFormatImplementation=False,
                      formatCaveat='Existing encoder-format decoder reused unchanged; historical OEM format evidence retains four DEX SHA1 anomalies. Exact reconstruction is byte/format consistency, not DEX authentication.')
        comparisons[label] = dict(pid='27122', timings=timings, windowOrigin=origin, decode=decode,
            srAncestorChain=chain_rows, cardScrollChildrenAndDirectContents=card_rows,
            otherHighLevelCardHosts=host_rows, surfaceFlinger=sf,
            standardDerivedSurfaceScreenBounds=derived, sfMinusStandardBounds=delta,
            standardGeometryMismatch=delta != [0, 0, 0, 0], unexportedPropertyNames=absent,
            sameAtomicInstant=False, scope=SCOPE)
        emit('evidence/' + label + '-comparison.json', comparisons[label])

    assert comparisons['old']['sfMinusStandardBounds'] == [-582, 0, -582, 0]
    assert comparisons['fresh']['sfMinusStandardBounds'] == [0, 0, 0, 0]
    prior_correlation = json.loads((ROOT / 'inputs/old/CORRELATION.json').read_bytes())
    assert comparisons['old']['standardDerivedSurfaceScreenBounds'] == prior_correlation['standardPropertiesDerivedScreenBounds']
    assert comparisons['old']['surfaceFlinger']['preCropScreenBounds'] == prior_correlation['surfaceObservedScreenBoundsBeforeCrop']
    assert prior_correlation['viewSurfaceStandardGeometryMismatchObserved'] is True
    changes = []
    old_chain = {n['identity']: n for n in comparisons['old']['srAncestorChain']}
    for node in comparisons['fresh']['srAncestorChain']:
        prior_node = old_chain[node['identity']]
        for key in KEYS:
            before = prior_node['properties'].get(key, {}).get('value')
            after = node['properties'].get(key, {}).get('value')
            if before != after:
                changes.append(dict(identity=node['identity'], className=node['className'], property=key, old=before, fresh=after))
    emit('COMPARISON.json', dict(old=comparisons['old'], fresh=comparisons['fresh'], srChainPropertyChanges=changes,
        conclusions=dict(oldSequentialGeometryMismatchObserved=True, freshStandardGeometryMatchesSfOffscreen=True,
                         mismatchContinuouslyPersistedProven=False, oldRootCauseProven=False,
                         srRecoveryProven=False, internalSceneRenderingProven=False,
                         sameViewHashDoesNotProveUninterruptedObjectLifetime=True,
                         sameLayerNameDoesNotProveSameCompositorObject=True),
        timeCaveat='Delegation said 19:54:26–31 local; raw COMMANDS records UTC10:54:26–31, equal to Asia/Shanghai18:54:26–31. No clock correction inferred.',
        scope=SCOPE))
    for row in sources:
        raw = Path(row['source']).read_bytes()
        assert len(raw) == row['bytes'] and sha(raw) == row['sha256'], row['source']
    emit('SOURCE-PINS.json', dict(sources=sources, allRehashedAfterComparison=True, scope=SCOPE,
        decoderUnmodified=True, captureAnalyzeUnmodified=True, deviceCommandsRunByThisTask=0,
        callbackDecodesByThisTask=0, emittedPropertiesAllowlist=KEYS))
    print(json.dumps(dict(status='local_comparison_created', oldViews=249, freshViews=252,
        oldDelta=comparisons['old']['sfMinusStandardBounds'], freshDelta=comparisons['fresh']['sfMinusStandardBounds'],
        srChainPropertyChanges=changes, sources=len(sources),
        currentCardHosts=[{k: n[k] for k in ['identity', 'className', 'id', 'localBounds', 'standardDerivedScreenBounds']}
                          for n in comparisons['fresh']['cardScrollChildrenAndDirectContents']],
        otherHighLevelCardHosts=[{k: n[k] for k in ['identity', 'className', 'id', 'localBounds', 'standardDerivedScreenBounds']}
                          for n in comparisons['fresh']['otherHighLevelCardHosts']], scope=SCOPE), ensure_ascii=False))


if __name__ == '__main__':
    main()
