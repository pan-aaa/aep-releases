from pathlib import Path


OWNER = 'Lcom/hozonauto/adas/view/TsrTrafficLightView;'
CALL = 'Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->observeLamp(Landroid/widget/LinearLayout;III)V'


def project(source: Path, target: Path):
    original = source.read_bytes()
    newline = '\r\n' if b'\r\n' in original else '\n'
    text = original.decode('utf-8')
    start = text.index('.method public setData(II)V')
    end = text.index('.end method', start)
    method = text[start:end]
    anchor = '    invoke-direct {p0}, ' + OWNER + '->updateShowHide()V'
    if method.count(anchor) != 1 or CALL in text or '.locals 3' not in method and '.locals 2' not in method:
        raise ValueError('Unexpected traffic light host')
    lines = [anchor]
    for index, field in enumerate(('mLeftSignal', 'mStraightSignal', 'mRightSignal')):
        if '.field private ' + field + ':I' not in text:
            raise ValueError('Missing signal field ' + field)
        lines.append(f'    iget v{index}, p0, {OWNER}->{field}:I')
    lines.append('    invoke-static {p0, v0, v1, v2}, ' + CALL)
    projected = method.replace('.locals 2', '.locals 3', 1).replace(anchor, newline.join(lines))
    target.parent.mkdir(parents=True, exist_ok=True)
    with target.open('xb') as stream:
        stream.write((text[:start] + projected + text[end:]).encode('utf-8'))
