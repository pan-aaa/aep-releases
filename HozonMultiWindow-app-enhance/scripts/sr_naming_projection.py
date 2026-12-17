import re

MODE = 'Lcom/hozonauto/multiwindow/roadtest/SrNamingMode;->'
RECEIVER = 'Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I'


def project(host, text):
    changes = []

    def method(signature, transform):
        nonlocal text
        pattern = r'(?m)^\.method [^\n]* ' + re.escape(signature) + r'\n[\s\S]*?^\.end method'
        match, = list(re.finditer(pattern, text))
        body = match[0]
        result = transform(body)
        if body == result:
            raise ValueError(signature)
        changes.append(signature)
        text = text[:match.start()] + result + text[match.end():]

    def redirect(signature, target, registers, result):
        def replacement(body):
            call = '    invoke-static {' + registers + '}, ' + MODE + target
            return body.splitlines()[0] + '\n    .locals 1\n' + call + '\n    ' + result + '\n.end method'
        method(signature, replacement)

    if host == 'RoadTestReceiver':
        def initialize(body):
            start = body.index('    const-string v1, "naming_mode"')
            end = body.index('    const-string v1, "lcc_band"', start)
            return body[:start] + '    invoke-static {p0}, ' + MODE + 'init(Landroid/content/Context;)V\n\n' + body[end:]
        method('ssInit(Landroid/app/Activity;)V', initialize)
        redirect('ssModeCount()I', 'count()I', '', 'move-result v0\n    return v0')
        redirect('ssModeName(I)Ljava/lang/String;', 'name(I)Ljava/lang/String;', 'p0', 'move-result-object v0\n    return-object v0')
        redirect('ssNextNamingMode(Landroid/content/Context;)V', 'next(Landroid/content/Context;)V', 'p0', 'return-void')
        redirect('ssSaveNamingMode(Landroid/content/Context;I)V', 'save(Landroid/content/Context;I)V', 'p0, p1', 'return-void')
    elif host == 'NamingModeClickListener':
        def button(body):
            start = body.index('    const/4 v0, 0x4')
            end = body.index('    if-eqz v0, :cond_0', start)
            return body[:start] + '    invoke-static {}, ' + MODE + 'current()I\n    move-result v0\n\n' + body[end:]
        method('iconOfMode(I)I', button)
    elif host == 'AdasNnpView':
        def select(body):
            return re.sub(r'sget (v\d+), ' + re.escape(RECEIVER), r'invoke-static {}, ' + MODE + r'current()I\n    move-result \1', body)
        for name in ('nnpOffState', 'nnpOnState', 'nnpPilotState', 'nnpStandbyState', 'nnpSuspendState', 'updateStateShow'):
            method(name + '()V', select)
        method('nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V', lambda body: body.replace(
            'invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V',
            'invoke-static {v0, p1}, ' + MODE + 'display(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V'))
        method('ssPilotModeIcon(II)I', lambda body: body.replace('    if-eqz p0, :cond_base_lcc',
            '    const/4 v0, 0x4\n    if-ne p0, v0, :normal_mode\n    const/4 p0, 0x0\n    goto :nnp_icon\n'
            '    :normal_mode\n    if-eqz p0, :cond_base_lcc\n    :nnp_icon'))
        if RECEIVER in text or text.count(MODE + 'current()I') != 11:
            raise ValueError('Unexpected icon call sites')
    else:
        raise ValueError(host)
    return text, changes
