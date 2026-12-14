from pathlib import Path


OWNER = 'Lcom/hozonauto/adas/view/TsrTrafficLightView;'
CALL = 'Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->observeLamp(Landroid/widget/LinearLayout;III)V'
PANEL = 'Lcom/hozonauto/multiwindow/roadtest/TrafficPanel;'


def project(source: Path, target: Path):
    original = source.read_bytes()
    newline = '\r\n' if b'\r\n' in original else '\n'
    text = original.decode('utf-8')
    start = text.index('.method public setData(II)V')
    end = text.index('.end method', start)
    method = text[start:end]
    anchor = '    invoke-direct {p0}, ' + OWNER + '->updateShowHide()V'
    if method.count(anchor) != 1 or PANEL in text or '.locals 3' not in method and '.locals 2' not in method:
        raise ValueError('Unexpected traffic light host')
    parent = next(line.split()[1] for line in text.splitlines() if line.startswith('.super '))
    if parent not in ('Landroid/widget/LinearLayout;', 'Lskin/support/widget/SkinCompatLinearLayout;') or ' dispatchDraw(' in text:
        raise ValueError('Unexpected draw host')
    lines = ['.method protected dispatchDraw(Landroid/graphics/Canvas;)V', '    .locals 1',
             f'    invoke-super {{p0, p1}}, {parent}->dispatchDraw(Landroid/graphics/Canvas;)V',
             f'    iget-object v0, p0, {OWNER}->panel:{PANEL}',
             f'    invoke-virtual {{v0}}, {PANEL}->drawn()V', '    return-void', '.end method', '',
             '.method public finishLights(Z)V', '    .locals 3',
             f'    iput-boolean p1, p0, {OWNER}->turnBack:Z', anchor]
    for index, field in enumerate(('mLeftSignal', 'mStraightSignal', 'mRightSignal')):
        if '.field private ' + field + ':I' not in text:
            raise ValueError('Missing signal field ' + field)
        lines.append(f'    iget v{index}, p0, {OWNER}->{field}:I')
    lines.append('    invoke-static {p0, v0, v1, v2}, ' + CALL)
    if CALL in text:
        previous = newline.join(lines[-5:])
        if text.count(CALL) != 1 or method.count(previous) != 1:
            raise ValueError('Unexpected prior lamp observation')
        method = method.replace(previous, anchor)
    lines.extend(['    return-void', '.end method', '',
                  '.method public setData(II)V', '    .locals 1',
                  f'    iget-object v0, p0, {OWNER}->panel:{PANEL}',
                  f'    invoke-virtual {{v0, p1, p2}}, {PANEL}->vehicle(II)V',
                  '    return-void', '.end method', ''])
    projected = method.replace('setData(II)V', 'paintLight(II)V', 1).replace(anchor, '')
    if '->updateTrafficLight()V' in projected:
        projected = projected.replace('.locals 3', '.locals 2', 1)
    text = text[:start] + newline.join(lines) + newline + projected + text[end:]
    orientation = '    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V'
    gate = '    iput-boolean v0, p0, ' + OWNER + '->mTsrLightShow:Z'
    for marker, replacement in [
            ('# annotations', f'.implements {PANEL[:-1]}$Host;'),
            ('# instance fields', f'.field private panel:{PANEL}' + newline + '.field private turnBack:Z'),
            (orientation, newline.join([orientation, f'    new-instance p1, {PANEL}',
                f'    invoke-direct {{p1, p0}}, {PANEL}-><init>(Landroid/widget/LinearLayout;)V',
                f'    iput-object p1, p0, {OWNER}->panel:{PANEL}'])),
            (gate, newline.join([f'    iget-boolean v2, p0, {OWNER}->turnBack:Z', '    or-int/2addr v0, v2', gate]))]:
        if text.count(marker) != 1:
            raise ValueError('Unexpected traffic light binding: ' + marker)
        text = text.replace(marker, replacement)
    target.parent.mkdir(parents=True, exist_ok=True)
    with target.open('xb') as stream:
        stream.write(text.encode('utf-8'))
