from pathlib import Path


def once(text, anchor, replacement):
    if text.count(anchor) != 1:
        raise ValueError('unexpected collection anchor: ' + anchor)
    return text.replace(anchor, replacement)


def project_collector(channel, source, target):
    if channel not in ('release', 'test'):
        raise ValueError('explicit SR build channel required')
    source, target = Path(source), Path(target)
    if source.name != 'NavCollector.java' or target.name != source.name:
        raise ValueError('expected NavCollector.java')
    anchor = 'private static final String CHANNEL = "release";'
    text = once(source.read_bytes().decode('utf-8'), anchor, anchor.replace('release', channel))
    target.parent.mkdir(parents=True, exist_ok=True)
    with target.open('xb') as output:
        output.write(text.encode('utf-8'))
    return target
