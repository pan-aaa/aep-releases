"""Reproduce the version-specific patch in the single disposable ASCII scratch."""
from pathlib import Path
import argparse
import difflib
import hashlib
import json
import re
import shutil
import subprocess
import xml.etree.ElementTree as ET
import zipfile
import struct
import zlib

ROOT = Path(__file__).resolve().parent.parent
SCRATCH = Path('E:/muwindown/.work/systemui-build')
JAR = Path('E:/muwindown/HozonMultiWindow-app-enhance/.tools/apktool/apktool-2.12.1.jar')
SDK = Path('C:/Users/W/AppData/Local/Android/Sdk')
decoded = SCRATCH / 'decoded'


def run(*args):
    command = [str(x) for x in args]
    paths = [SCRATCH, JAR, SDK, *(x for x in args if isinstance(x, Path))]
    executable = shutil.which(command[0])
    if executable:
        paths.append(Path(executable))
    if any(not str(x.resolve()).isascii() for x in paths) or any(not x.isascii() for x in command):
        raise RuntimeError('native tool paths and arguments must stay ASCII')
    audit = SCRATCH / 'work/command-receipts'
    audit.mkdir(parents=True, exist_ok=True)
    import time
    label = str(time.time_ns()) + '-' + Path(command[0]).stem
    started = time.time()
    result = subprocess.run(command, cwd=SCRATCH, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    (audit / (label + '.stdout.txt')).write_bytes(result.stdout)
    (audit / (label + '.stderr.txt')).write_bytes(result.stderr)
    (audit / (label + '.json')).write_text(json.dumps({
        'argv': command, 'exit_code': result.returncode, 'seconds': round(time.time() - started, 3),
        'cwd': str(SCRATCH), 'stdout_bytes': len(result.stdout), 'stderr_bytes': len(result.stderr)
    }, indent=2), encoding='utf-8')
    print('COMMAND ' + label + ' exit=' + str(result.returncode), flush=True)
    print(result.stdout.decode('utf-8', errors='replace'), end='', flush=True)
    print(result.stderr.decode('utf-8', errors='replace'), end='', flush=True)
    result.check_returncode()


def digest(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def once(text, old, new):
    if text.count(old) != 1:
        raise RuntimeError('diagnostic seam is not unique: ' + old[:100])
    return text.replace(old, new)


from independent_adas_patch import independent_patch


def patched(name, before, extended=True):
    helper = 'Lcom/hozonauto/systemui/sr/SrStatusBarViews;'
    logger = 'Lcom/hozonauto/systemui/sr/SrStatusBarLog;'
    payload = '(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Boolean;)V'
    if name == 'BaseApplication':
        old = ('    const-string v0, "base"\n\n'
               '    invoke-static {p1, v0}, Le/i/b/g;->e(Ljava/lang/Object;Ljava/lang/String;)V\n\n'
               '    .line 1\n'
               '    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V')
        new = ('    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V\n\n'
               '    invoke-static {p1}, Lcom/netamade/aep/RuntimeInjector;->initialize(Landroid/content/Context;)V\n\n'
               '    const-string v0, "base"\n\n'
               '    invoke-static {p1, v0}, Le/i/b/g;->e(Ljava/lang/Object;Ljava/lang/String;)V')
        previous = once(before, old, new)
        seam = '    invoke-static {p1}, Lcom/netamade/aep/RuntimeInjector;->initialize(Landroid/content/Context;)V\n'
        expected = once(previous, seam, seam + '\n    invoke-static {p1}, ' + logger + '->boot(Landroid/content/Context;)V\n')
        return expected, previous
    if name == 'StatusBarWindowView':
        seam = '    invoke-super {p0}, Landroid/widget/RelativeLayout;->onFinishInflate()V\n'
        previous = once(before, seam, seam + '\n    invoke-static {p0}, ' + helper + '->ensure(Landroid/view/ViewGroup;)V\n')
        seam = ('.method public onAdasIconStatusChange(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Boolean;)V\n'
                '    .locals 8\n')
        expected = once(previous, seam, seam + '\n    invoke-static/range {p0 .. p4}, ' + helper + '->onAdasReceived' + payload + '\n')
        seam = '    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z\n'
        expected = once(expected, seam, seam + '\n    move-result v1\n\n'
                '    invoke-static {p0, v1}, ' + helper + '->onAdasDispatched(Landroid/view/ViewGroup;Z)V\n')
        start = expected.index('.method public onFinishInflate()V')
        end = expected.index('.end method', start)
        block = once(expected[start:end], '    return-void\n',
                '    invoke-static {p0}, ' + helper + '->onWindowReady(Landroid/view/ViewGroup;)V\n\n    return-void\n')
        expected = expected[:start] + block + expected[end:]
    elif name == 'AdasCallback':
        seam = '    :cond_21\n    :goto_c\n    return-void'
        exit_refresh = ('    :cond_21\n    :goto_c\n'
                '    iget-object v0, p0, Lc/g/d/x0/s/v1;->a:Lcom/hozonauto/systemui/statusbar/car/StatusBarWindowView;\n\n'
                '    invoke-static {v0}, ' + helper + '->refresh(Landroid/view/ViewGroup;)V\n\n')
        previous = once(before, seam, exit_refresh + '    return-void')
        previous, count = re.subn(
                r'invoke-virtual (\{v[01], v(?:8|12)\}), Landroid/widget/TextClock;->setVisibility\(I\)V',
                r'invoke-static \1, ' + helper + '->setAdasClockVisibility(Landroid/view/View;I)V', previous)
        if count != 10:
            raise RuntimeError('expected exactly ten legacy ADAS clock writes')
        loads = ''.join('    iget' + (' ' if kind == 'I' else '-object ') + 'v' + str(index)
                + ', p0, Lc/g/d/x0/s/v1;->' + field + ':' + kind + ';' * (kind.startswith('Ljava/')) + '\n\n'
                for index, field, kind in [(1, 'b', 'Ljava/lang/String'), (2, 'c', 'Ljava/lang/String'),
                                          (3, 'd', 'I'), (4, 'e', 'Ljava/lang/Boolean')])
        expected = once(previous, exit_refresh, exit_refresh + loads
                + '    invoke-static {v0, v1, v2, v3, v4}, ' + helper + '->onAdasApplied' + payload + '\n\n')
    elif name == 'SystemUILibControllerImpl':
        seam = '    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;\n'
        expected = once(before, seam,
                '    invoke-interface {v1}, Ljava/util/List;->size()I\n\n'
                '    move-result v2\n\n'
                '    invoke-static {p1, p2, p3, p4, v2}, ' + logger
                + '->controller(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Boolean;I)V\n\n' + seam)
        previous = before
    elif name == 'AccView':
        start = before.index('.method public onDraw(Landroid/graphics/Canvas;)V\n')
        end = before.index('.end method', start)
        old = ('    invoke-virtual {p1, v0, v2, v3, v1}, '
               'Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V')
        new = ('    invoke-static {p0, p1, v0, v1}, ' + helper
               + '->drawAccText(Landroid/view/View;Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Paint;)V')
        expected = before[:start] + once(before[start:end], old, new) + before[end:]
        previous = before
    elif name == 'Clock':
        if '.method public setVisibility(I)V' in before:
            raise RuntimeError('unexpected OEM Clock visibility override')
        expected = before + ('\n.method public setVisibility(I)V\n    .locals 1\n\n'
                '    invoke-static {p0, p1}, ' + helper
                + '->resolveOemClockVisibility(Landroid/view/View;I)I\n\n'
                '    move-result v0\n\n'
                '    invoke-super {p0, v0}, Landroid/widget/TextClock;->setVisibility(I)V\n\n'
                '    return-void\n.end method\n')
        previous = before
    elif name == 'PlayBarShowControllerImpl':
        # Native getPlayBarShowStatus and observer invert isMediaCarShow.
        # OEM131 landscape compatibility: raw0 co-display, raw1 withdraw native music request.
        # Unknown command and portrait keep the complete original OEM remainder.
        seam = '.method private isMediaCarShow()Z\n    .locals 3\n'
        owner = 'Lcom/hozonauto/systemui/statusbar/policy/PlayBarShowControllerImpl;'
        branch = ('\n    iget-object v0, p0, ' + owner + '->mContext:Landroid/content/Context;\n\n'
                '    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;\n\n'
                '    move-result-object v0\n\n'
                '    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;\n\n'
                '    move-result-object v0\n\n'
                '    iget v0, v0, Landroid/content/res/Configuration;->orientation:I\n\n'
                '    const/4 v1, 0x2\n\n'
                '    if-ne v0, v1, :sr_primary_portrait\n\n'
                '    iget v0, p0, ' + owner + '->primaryShowing:I\n\n'
                '    const/4 v1, 0x0\n\n'
                '    const/4 v2, 0x1\n\n'
                '    xor-int/2addr v0, v2\n\n'
                '    if-ne v0, v2, :sr_primary_one\n\n'
                '    return v1\n\n'
                '    :sr_primary_one\n\n'
                '    if-nez v0, :sr_primary_portrait\n\n'
                '    return v2\n\n'
                '    :sr_primary_portrait\n')
        expected = once(before, seam, seam + branch)
        prior_branch = ('\n    iget-object v0, p0, ' + owner + '->mContext:Landroid/content/Context;\n\n'
                '    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;\n\n'
                '    move-result-object v0\n\n'
                '    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;\n\n'
                '    move-result-object v0\n\n'
                '    iget v0, v0, Landroid/content/res/Configuration;->orientation:I\n\n'
                '    const/4 v1, 0x2\n\n'
                '    if-ne v0, v1, :sr_primary_portrait\n\n'
                '    iget-object v0, p0, ' + owner + '->mContentObserver:Landroid/database/ContentObserver;\n\n'
                '    invoke-static {v0}, Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;->rememberMusicObserver(Landroid/database/ContentObserver;)V\n\n'
                '    iget v0, p0, ' + owner + '->primaryShowing:I\n\n'
                '    const/4 v1, 0x0\n\n'
                '    const/4 v2, 0x1\n\n'
                '    xor-int/2addr v0, v2\n\n'
                '    if-ne v0, v2, :sr_bottom_media_presence\n\n'
                '    return v1\n\n'
                '    :sr_bottom_media_presence\n\n'
                '    if-nez v0, :sr_primary_portrait\n\n'
                '    invoke-static {}, Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;->getBottomMediaPresence()I\n\n'
                '    move-result v0\n\n'
                '    if-ltz v0, :sr_primary_portrait\n\n'
                '    return v0\n\n'
                '    :sr_primary_portrait\n')
        previous = once(before, seam, seam + prior_branch)
    elif name == 'SystemUILibBinderParent':
        seam = ('    iget-object p1, p1, Lcom/hozonauto/systemui/service/SystemUILibService$a;->a:Lcom/hozonauto/systemui/service/SystemUILibService;\n')
        expected = once(before, seam, seam + '\n    invoke-static {p1, v4}, Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;->onLegacyDisplayRequest(Ljava/lang/Object;Z)V\n\n    nop\n')
        previous = before
    elif name == 'SystemUILibServiceBinder':
        if ' onTransact(' in before:
            raise RuntimeError('unexpected binder subclass override')
        expected = before + ('\n.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z\n    .locals 1\n\n'
                '    const v0, 0x4d5701\n\n'
                '    if-ne p1, v0, :sr_original_transaction\n\n'
                '    iget-object v0, p0, Lcom/hozonauto/systemui/service/SystemUILibService$a;->a:Lcom/hozonauto/systemui/service/SystemUILibService;\n\n'
                '    invoke-static {v0, p2, p3, p4}, Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;->onDisplayControlTransact(Ljava/lang/Object;Landroid/os/Parcel;Landroid/os/Parcel;I)V\n\n'
                '    const/4 v0, 0x1\n\n    return v0\n\n'
                '    :sr_original_transaction\n\n'
                '    invoke-super {p0, p1, p2, p3, p4}, Lc/g/e/a;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z\n\n'
                '    move-result v0\n\n    return v0\n.end method\n')
        previous = before
    elif name == 'SystemUILibService':
        seam = '    invoke-super {p0}, Landroid/app/Service;->onCreate()V\n'
        expected = once(before, seam, seam + '\n    const-string v0, "service.create"\n\n'
                '    invoke-static {p0, v0}, ' + logger + '->service(Landroid/content/Context;Ljava/lang/String;)V\n')
        seam = '    const-string p1, "SystemUILibService"\n'
        expected = once(expected, seam, '    const-string v0, "service.bind"\n\n'
                '    invoke-static {p0, v0}, ' + logger + '->service(Landroid/content/Context;Ljava/lang/String;)V\n\n' + seam)
        if ' onUnbind(' in before or ' onDestroy(' in before:
            raise RuntimeError('unexpected service lifecycle override')
        expected += ('\n.method public onUnbind(Landroid/content/Intent;)Z\n    .locals 1\n\n'
                '    const-string v0, "service.unbind"\n\n'
                '    invoke-static {p0, v0}, ' + logger + '->service(Landroid/content/Context;Ljava/lang/String;)V\n\n'
                '    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z\n\n'
                '    move-result v0\n\n    return v0\n.end method\n\n'
                '.method public onDestroy()V\n    .locals 1\n\n'
                '    const-string v0, "service.destroy"\n\n'
                '    invoke-static {p0, v0}, ' + logger + '->service(Landroid/content/Context;Ljava/lang/String;)V\n\n'
                '    invoke-static {p0}, Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;->onDisplayControlServiceDestroyed(Ljava/lang/Object;)V\n\n'
                '    invoke-super {p0}, Landroid/app/Service;->onDestroy()V\n\n    return-void\n.end method\n')
        cleanup = ('    invoke-static {p0}, Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;'
                '->onDisplayControlServiceDestroyed(Ljava/lang/Object;)V\n\n')
        previous = once(expected, cleanup, '')
        prior_r8 = expected
        create_hook = '    invoke-static {p0}, Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;->onLegacyDisplayServiceCreated(Ljava/lang/Object;)V\n'
        create_seam = '    invoke-super {p0}, Landroid/app/Service;->onCreate()V\n'
        expected = once(expected, create_seam, create_seam + '\n' + create_hook)
        previous = prior_r8
    elif name in ('SystemWarnTipsReceiver', 'SystemWarnTipsIcon'):
        from named_tips_patch import patched as named_patch
        return named_patch(name, before)
    elif name == 'VehicleConnection':
        expected = previous = before
    else:
        raise RuntimeError('unknown maintained patch: ' + name)
    if extended and name == 'StatusBarWindowView':
        previous = expected
        seam = '    invoke-super {p0}, Lskin/support/widget/SkinCompatRelativeLayout;->applySkin()V\n'
        expected = once(expected, seam, seam + '\n    invoke-static {p0}, ' + helper
                        + '->onSkinApplied(Landroid/view/ViewGroup;)V\n')
    if extended and name == 'AdasCallback':
        previous = expected
        seam = '    .line 1\n    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;'
        expected = once(expected, seam,
                '    invoke-static {v0, v1, v2, v3, v4}, ' + helper + '->applyExtendedSnapshot'
                + '(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Boolean;)Z\n\n'
                '    move-result v5\n\n    if-nez v5, :cond_21\n\n' + seam)
    if name in ('VehicleConnection', 'SystemUILibControllerImpl', 'StatusBarWindowView', 'AdasCallback'):
        previous = expected
        expected = independent_patch(name, expected)
    return expected, previous


def resource_manifest():
    owned = ROOT / '资源/1.2.1'
    contract = json.loads((owned / '来源.json').read_text(encoding='utf-8'))
    entries = contract['resources']
    if len(entries) != 83 or len({r['path'] for r in entries}) != 83:
        raise RuntimeError('unexpected owned resource closure')
    actual = {p.relative_to(owned / 'res').as_posix() for p in (owned / 'res').rglob('*') if p.is_file()}
    if actual != {r['path'] for r in entries}:
        raise RuntimeError('unregistered resource file')
    names = set()
    for entry in entries:
        path = owned / 'res' / entry['path']
        if path.stat().st_size != entry['bytes'] or digest(path) != entry['sha256']:
            raise RuntimeError('owned source differs from reviewed import: ' + entry['path'])
        if path.suffix == '.xml':
            node = ET.parse(path).getroot()
            if node.tag == 'resources':
                for child in node:
                    if (child.tag != 'color' and not (child.tag == 'dimen' and child.attrib.get('name') == 'sr131_tsr_intrinsic')) or not child.attrib['name'].startswith('sr131_'):
                        raise RuntimeError('unowned values resource')
                    names.add((child.tag, child.attrib['name']))
            else:
                names.add(('drawable', path.stem))
        else:
            if path.suffix != '.png' or not path.stem.startswith('sr131_'):
                raise RuntimeError('unowned drawable source')
            names.add(('drawable', path.stem))
    for entry in entries:
        path = owned / 'res' / entry['path']
        if path.suffix == '.xml':
            for kind, name in re.findall(r'@(drawable|color|dimen)/(\w+)', path.read_text(encoding='utf-8')):
                if (kind, name) not in names:
                    raise RuntimeError('unresolved owned resource dependency: ' + name)
    return owned, entries, names


def music_layout_source():
    before = ROOT / '适配/1.2.1/preimages/system_icon.xml'
    after = ROOT / '适配/1.2.1/res/layout-land/system_icon.xml'
    patch = ''.join(difflib.unified_diff(before.read_text(encoding='utf-8').splitlines(True),
                                      after.read_text(encoding='utf-8').splitlines(True),
                                      fromfile='res/layout/system_icon.xml', tofile='res/layout-land/system_icon.xml'))
    if (ROOT / '适配/1.2.1/system_icon.patch').read_text(encoding='utf-8') != patch:
        raise RuntimeError('reviewable music XML patch differs from maintained source')
    return before, after


def stage_music_layout(base=decoded):
    before, after = music_layout_source()
    # A single land override: the default/EP36/internal native media XML is never rewritten.
    def key(node):
        return node.tag, tuple(sorted(node.attrib.items())), tuple(key(child) for child in node)
    if key(ET.parse(base / 'res/layout/system_icon.xml').getroot()) != key(ET.parse(before).getroot()):
        raise RuntimeError('EP32 music layout preimage has unrelated edits')
    target = base / 'res/layout-land/system_icon.xml'
    if target.exists() and target.read_bytes() != after.read_bytes():
        raise RuntimeError('EP32 land music layout has unrelated edits')
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(after, target)
    print('MUSIC_LAYOUT_STAGED override=res/layout-land/system_icon.xml originalPublicIds=unchanged')


def music_layout_milestone(build_id):
    # This changed XML/checker-only stage does not require a restored decoded/Java/D8 tree.
    before, after = music_layout_source()
    slot = SCRATCH / 'work' / build_id
    slot.mkdir(parents=True, exist_ok=True)
    classes = slot / 'classes'
    classes.mkdir(exist_ok=True)
    source = slot / 'VerifyLayout.java'
    maintained = ROOT / '工具/VerifyLayout.java'
    different = not source.exists() or source.read_bytes() != maintained.read_bytes()
    if different or not (classes / 'VerifyLayout.class').exists():
        shutil.copyfile(maintained, source)
        run('javac', '-encoding', 'UTF-8', '-cp', JAR, '-d', classes, source)
    staged_before = slot / 'oem-system_icon.xml'
    staged_after = slot / 'stage/res/layout-land/system_icon.xml'
    staged_after.parent.mkdir(parents=True, exist_ok=True)
    for src, dest in ((before, staged_before), (after, staged_after)):
        if src != dest:
            shutil.copyfile(src, dest)
    staged_default = slot / 'stage/res/layout/system_icon.xml'
    staged_default.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(before, staged_default)
    stage_music_layout(slot / 'stage')
    # The existing Java reader supports this UTF-16 Windows input path. No APK copy or decode tree.
    command = ['java', '-Dfile.encoding=UTF-8', '-cp', str(classes) + ';' + str(JAR), 'VerifyLayout',
               str(ROOT / '基线/1.2.1/original.apk'), str(staged_before), str(staged_after),
               str(slot / 'framework'), '--verify-music-layout']
    print('MUSIC_SOURCE_COMMAND ' + repr(command), flush=True)
    subprocess.run(command, cwd=SCRATCH, check=True)
    aapt = SDK / 'build-tools/36.1.0/aapt2.exe'
    table = subprocess.run([str(aapt), 'dump', 'resources', str(ROOT / '基线/1.2.1/original.apk')],
                           cwd=SCRATCH, check=True, stdout=subprocess.PIPE, encoding='utf-8').stdout
    resources = {m[2]: (m[1], m[3]) for m in re.finditer(
        r'^    resource (0x[0-9a-f]+) (\S+)(?: PUBLIC)?\n(.*?)(?=^    resource |\Z)', table, re.M | re.S)}
    required = ['id/media_playbar', 'layout/layout_media_playbar', 'dimen/px_242', 'dimen/px_4']
    if any(name not in resources for name in required):
        raise RuntimeError('missing original121 native music resource dependency')
    (slot / 'native-dependencies.txt').write_text('\n'.join(
        name + ' ' + resources[name][0] + '\n' + resources[name][1] for name in required), encoding='utf-8')
    run(SDK / 'build-tools/36.1.0/aapt2.exe', 'compile', '-o', slot / 'music-layout.zip', staged_after)
    print('MUSIC_LAYOUT_LOCAL_OK nativeSource=checked compiledXml=1 helperClasses=unchanged '
          'ownedResources64=not-recompiled decoded=not-restored apkAep=not-built runtimeUntested=true')


def stage_resources():
    owned, entries, names = resource_manifest()
    public = decoded / 'res/values/public.xml'
    original_public = public.read_bytes()
    isolated = SCRATCH / 'work/owned-res'
    for entry in entries:
        source = owned / 'res' / entry['path']
        for base in (decoded / 'res', isolated):
            path = base / entry['path']
            if path.exists() and path.read_bytes() != source.read_bytes():
                raise RuntimeError('owned stage has unrelated edits: ' + str(path))
            path.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, path)
    if public.read_bytes() != original_public:
        raise RuntimeError('OEM public IDs changed while staging resources')
    stage_music_layout()
    run(SDK / 'build-tools/36.1.0/aapt2.exe', 'compile', '--dir', isolated,
        '-o', SCRATCH / 'work/owned-res.zip')
    print('OWNED_RESOURCE_SOURCE_OK files=64 png=49 vector=11 animationFrames=47 durationMs=33 publicIds=unchanged')


def png_rgba(payload):
    # aapt may losslessly re-encode PNGs. Compare decoded pixels, not its compression stream.
    if payload[:8] != b'\x89PNG\r\n\x1a\n':
        raise RuntimeError('invalid final PNG signature')
    offset, packed, palette, transparent = 8, b'', b'', b''
    while offset < len(payload):
        size = struct.unpack_from('>I', payload, offset)[0]
        tag, data = payload[offset+4:offset+8], payload[offset+8:offset+8+size]
        if tag == b'IHDR':
            width, height, depth, kind, compression, filtering, interlace = struct.unpack('>IIBBBBB', data)
        elif tag == b'IDAT':
            packed += data
        elif tag == b'PLTE':
            palette = data
        elif tag == b'tRNS':
            transparent = data
        offset += size + 12
    if interlace or compression or filtering or depth not in (1, 2, 4, 8) or kind not in (0, 2, 3, 4, 6):
        raise RuntimeError('unsupported final PNG encoding')
    channels = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[kind]
    if channels != 1 and depth != 8:
        raise RuntimeError('unexpected multichannel PNG depth')
    stride, bpp = (width * channels * depth + 7) // 8, max(1, (channels * depth + 7) // 8)
    raw, rgba, previous, cursor = zlib.decompress(packed), bytearray(), bytearray(stride), 0
    if len(raw) != height * (stride + 1):
        raise RuntimeError('final PNG scanline length changed')
    for row_index in range(height):
        mode, row = raw[cursor], bytearray(raw[cursor+1:cursor+1+stride])
        cursor += stride + 1
        for index in range(stride):
            left = row[index-bpp] if index >= bpp else 0
            up = previous[index]
            corner = previous[index-bpp] if index >= bpp else 0
            if mode == 1: value = left
            elif mode == 2: value = up
            elif mode == 3: value = (left + up) // 2
            elif mode == 4:
                p = left + up - corner
                distances = (abs(p-left), abs(p-up), abs(p-corner))
                value = (left, up, corner)[distances.index(min(distances))]
            elif mode == 0: value = 0
            else: raise RuntimeError('invalid PNG filter')
            row[index] = (row[index] + value) & 255
        for pixel in range(width):
            if channels == 1:
                sample = (row[pixel*depth//8] >> (8-depth-(pixel*depth % 8))) & ((1 << depth)-1)
                if kind == 3:
                    r, g, b = palette[sample*3:sample*3+3]
                    a = transparent[sample] if sample < len(transparent) else 255
                else:
                    r = g = b = sample * 255 // ((1 << depth)-1)
                    a = 0 if transparent and sample == int.from_bytes(transparent, 'big') else 255
            else:
                values = row[pixel*channels:(pixel+1)*channels]
                if kind == 6: r, g, b, a = values
                elif kind == 4:
                    r = g = b = values[0]
                    a = values[1]
                else:
                    r, g, b = values
                    a = 0 if transparent and (r, g, b) == struct.unpack('>HHH', transparent) else 255
            rgba.extend((r, g, b, a))
        previous = row
    return width, height, bytes(rgba)


def verify_final_music_layout(apk, blocks, dump):
    music_layout_source()  # Bind the allowlisted XML to its reviewable patch as well.
    original = ROOT / '基线/1.2.1/original.apk'
    def tree(text):
        root, stack = None, []
        for line in text.splitlines():
            match = re.fullmatch(r'(\s*)E: (\S+)(?: \(line=\d+\))?', line)
            if match:
                indent = len(match[1])
                node = [match[2], {}, []]
                while stack and stack[-1][0] >= indent:
                    stack.pop()
                if stack:
                    stack[-1][1][2].append(node)
                elif root is None:
                    root = node
                else:
                    raise RuntimeError('multiple roots in compiled music XML')
                stack.append((indent, node))
            else:
                match = re.fullmatch(r'\s*A: ([^=]+)=(.*)', line)
                if match:
                    if not stack or match[1] in stack[-1][1][1]:
                        raise RuntimeError('ambiguous compiled music XML attribute')
                    stack[-1][1][1][match[1]] = match[2]
        if root is None:
            raise RuntimeError('missing compiled music XML root')
        return root
    def key(node):
        return node[0], tuple(sorted(node[1].items())), tuple(key(child) for child in node[2])
    def leaves(name):
        found = re.findall(r'^      \(([^)]*)\) \(file\) (res/\S+) type=XML$', blocks['layout/' + name][1], re.M)
        result = dict(found)
        if len(result) != len(found):
            raise RuntimeError('duplicate compiled music resource configuration: ' + name)
        return result
    defaults = [('system_icon', 'res/cGS.xml'), ('system_icon_ep36', 'res/T77.xml'),
                ('status_bar_window_view', 'res/WU_.xml'), ('status_bar_window_view_ep36', 'res/rNQ.xml'),
                ('layout_media_playbar', 'res/Azs.xml')]
    base = None
    for name, original_entry in defaults:
        configs = leaves(name)
        if set(configs) != ({'', 'land'} if name == 'system_icon' else {''}):
            raise RuntimeError('music resource configurations changed beyond the single land override: ' + name)
        before = tree(dump('dump', 'xmltree', original, '--file', original_entry))
        actual = tree(dump('dump', 'xmltree', apk, '--file', configs['']))
        if key(before) != key(actual):
            raise RuntimeError('music patch changed untouched native XML: ' + name)
        if name == 'system_icon':
            base = before
    land = tree(dump('dump', 'xmltree', apk, '--file', leaves('system_icon')['land']))
    name = 'com.hozonauto.systemui.statusbar.media.MediaPlayBar'
    capsules = [(i, child) for i, child in enumerate(land[2]) if child[0] == name]
    if len(capsules) != 1:
        raise RuntimeError('final EP32 land music capsule missing or duplicated')
    index, capsule = capsules[0]
    prefix = 'http://schemas.android.com/apk/res/android:'
    attributes = {prefix + attr: value for attr, value in [
        ('id(0x010100d0)', '@' + blocks['id/media_playbar'][0]), ('visibility(0x010100dc)', '2'),
        ('layout_width(0x010100f4)', '-2'), ('layout_height(0x010100f5)', '-2'),
        ('layout_marginTop(0x010100f8)', '@' + blocks['dimen/px_4'][0]),
        ('layout_marginStart(0x010103b5)', '@' + blocks['dimen/px_242'][0])]}
    if capsule != [name, attributes, []] or index == 0 or index + 1 >= len(land[2]) \
            or land[2][index-1][0] != 'com.hozonauto.systemui.statusbar.InCallView' \
            or land[2][index+1][0] != 'com.hozonauto.systemui.statusbar.AVASMediaView':
        raise RuntimeError('final music capsule attributes/priority sibling position differ')
    del land[2][index]
    if key(land) != key(base):
        raise RuntimeError('final land layout differs beyond the exact native capsule node')
    run('java', '-cp', str(SCRATCH / 'work/classes') + ';' + str(JAR), 'VerifyLayout',
        SCRATCH / 'original.apk', apk, '--compare-native-music')
    print('FINAL_MUSIC_LAYOUT_MATCH_OK addedNodes=1 qualifier=land untouchedXml=5 publicIds=preserved nativeAbi=preserved')


def verify_final_resources(apk):
    # Read only the same signed candidate. Do not compile, sign, recreate AEP or use stage as APK evidence.
    from import_131_resources import vector
    owned, entries, names = resource_manifest()
    aapt = SDK / 'build-tools/36.1.0/aapt2.exe'
    def dump(*args):
        return subprocess.run([str(aapt), *map(str, args)], cwd=SCRATCH, check=True,
                              stdout=subprocess.PIPE, encoding='utf-8').stdout
    table = dump('dump', 'resources', apk)
    blocks = {m[2]: (m[1], m[3]) for m in re.finditer(
        r'^    resource (0x[0-9a-f]+) (\S+)(?: PUBLIC)?\n(.*?)(?=^    resource |\Z)', table, re.M | re.S)}
    public = ET.parse(decoded / 'res/values/public.xml').getroot()
    for item in public:
        name = item.attrib['type'] + '/' + item.attrib['name']
        if name not in blocks or int(blocks[name][0], 16) != int(item.attrib['id'], 16):
            raise RuntimeError('final APK changed original resource ID: ' + name)
    if {tuple(name.split('/')) for name in blocks if name.split('/')[-1].startswith('sr131_')} != names:
        raise RuntimeError('final APK owned resource names differ')
    color_map = {blocks['color/' + name][0]: name for name in (
        'sr131_acc_normal', 'sr131_function_color_link_default', 'sr131_function_color_warning_default')}
    # Existing parser only remaps the three inspected IDs. Bind its map to this APK's real IDs.
    import import_131_resources
    import_131_resources.COLORS = color_map
    import_131_resources.REFERENCES = {blocks[kind + '/' + name][0]: '@' + kind + '/' + name
        for kind, name in names if kind in ('color', 'dimen')}
    def normalized(node):
        attributes = []
        for key, value in sorted(node.attrib.items()):
            if re.fullmatch(r'-?\d+(?:\.\d+)?(?:dp|dip)?', value):
                value = re.sub(r'dip$', 'dp', value)
                unit = 'dp' if value.endswith('dp') else ''
                value = str(float(value[:-2] if unit else value)) + unit
            attributes.append((key, value))
        return node.tag, tuple(attributes), (node.text or '').strip(), tuple(normalized(child) for child in node)
    android = '{http://schemas.android.com/apk/res/android}'
    with zipfile.ZipFile(apk) as archive:
        for entry in entries:
            path = owned / 'res' / entry['path']
            if path.parent.name.startswith('values'):
                continue
            block = blocks['drawable/' + path.stem][1]
            found = re.findall(r'^      \(([^)]*)\) \(file\) (res/\S+) type=\w+', block, re.M)
            config = path.parent.name.removeprefix('drawable').removeprefix('-')
            selected = [leaf for qualifier, leaf in found if qualifier == config]
            if len(selected) != 1:
                raise RuntimeError('final resource configuration missing: ' + entry['path'])
            leaf = selected[0]
            if path.suffix == '.png':
                if png_rgba(archive.read(leaf)) != png_rgba(path.read_bytes()):
                    raise RuntimeError('final PNG differs: ' + leaf)
            else:
                xml_dump = dump('dump', 'xmltree', apk, '--file', leaf)
                expected = ET.parse(path).getroot()
                if expected.tag == 'vector':
                    if normalized(ET.fromstring(vector(xml_dump))) != normalized(expected):
                        raise RuntimeError('final vector differs: ' + leaf)
                else:
                    durations = re.findall(r':duration\([^)]*\)=(\d+)', xml_dump)
                    ids = re.findall(r':drawable\([^)]*\)=@(0x[0-9a-f]+)', xml_dump)
                    expected_ids = [blocks[item.attrib[android + 'drawable'][1:]][0] for item in expected]
                    if durations != ['33'] * 47 or ids != expected_ids or ':oneshot(0x01010197)=false' not in xml_dump:
                        raise RuntimeError('final animation differs')
        # Exact source-config values include all original three color files plus the new two-ID closure.
        def scalar(value):
            value = value.replace('dip', 'dp')
            if re.fullmatch(r'-?\d+(?:\.\d+)?dp', value): return str(float(value[:-2])) + 'dp'
            return value
        for entry in entries:
            path = owned / 'res' / entry['path']
            if not path.parent.name.startswith('values'): continue
            qualifier = path.parent.name.removeprefix('values').removeprefix('-')
            for item in ET.parse(path).getroot():
                body = blocks[item.tag + '/' + item.attrib['name']][1]
                matches = re.findall(r'^      \(' + re.escape(qualifier) + r'\) (\S+)$', body, re.M)
                if len(matches) != 1 or scalar(matches[0]) != scalar(item.text.strip()):
                    raise RuntimeError('final exact owned value differs: ' + item.attrib['name'] + '/' + qualifier)
    verify_final_music_layout(apk, blocks, dump)
    print('FINAL_OWNED_RESOURCE_MATCH_OK files=83 png=53 vector=19 frames=47 originalPublicIds=preserved')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--reuse-decoded', action='store_true',
                        help='source milestone only: require existing decoded; do not read/decode APK')
    parser.add_argument('--build-id', required=True)
    parser.add_argument('--verify-final-resources', type=Path)
    parser.add_argument('--music-layout-only', action='store_true',
                        help='PrepareOnly XML/checker increment; do not restore decoded or recompile unchanged helpers/resources')
    options = parser.parse_args()
    if not re.fullmatch('[a-z0-9-]+', options.build_id):
        raise RuntimeError('invalid diagnostic build identity')
    if options.music_layout_only:
        if not options.reuse_decoded or options.verify_final_resources:
            raise RuntimeError('music layout milestone requires the explicit PrepareOnly source branch')
        music_layout_milestone(options.build_id)
        return
    if options.verify_final_resources:
        verify_final_resources(options.verify_final_resources)
        return
    SCRATCH.mkdir(parents=True, exist_ok=True)
    if not options.reuse_decoded:
        baseline = json.loads((ROOT / '基线/1.2.1/baseline.json').read_text(encoding='utf-8-sig'))
        original = ROOT / '基线/1.2.1/original.apk'
        if digest(original) != baseline['sha256']:
            raise RuntimeError('maintained original identity changed')
        incoming = SCRATCH / 'original.apk'
        if not incoming.exists():
            shutil.copyfile(original, incoming)
        if digest(incoming) != baseline['sha256']:
            raise RuntimeError('scratch original collision')
        if not decoded.exists():
            run('java', '-Xmx2048m', '-jar', JAR, 'd', incoming, '-o', decoded,
                '-p', SCRATCH / 'work/framework')
    if not (decoded / 'apktool.yml').exists():
        raise RuntimeError('incomplete scratch decode')
    stage_resources()
    pairs = [
        ('VehicleConnection', 'smali_classes2/com/hozonauto/systemui/statusbar/policy/VehicleControllerImpl$5.smali'),
        ('BaseApplication', 'smali/c/f/a/c/a.smali'),
        ('StatusBarWindowView', 'smali_classes2/com/hozonauto/systemui/statusbar/car/StatusBarWindowView.smali'),
        ('AdasCallback', 'smali_classes2/c/g/d/x0/s/v1.smali'),
        ('SystemUILibService', 'smali_classes2/com/hozonauto/systemui/service/SystemUILibService.smali'),
        ('SystemUILibServiceBinder', 'smali_classes2/com/hozonauto/systemui/service/SystemUILibService$a.smali'),
        ('SystemUILibBinderParent', 'smali_classes2/c/g/e/a.smali'),
        ('SystemUILibControllerImpl', 'smali_classes2/com/hozonauto/systemui/statusbar/policy/SystemUILibControllerImpl.smali'),
        ('AccView', 'smali_classes2/com/hozonauto/systemui/statusbar/AccView.smali'),
        ('Clock', 'smali_classes2/com/hozonauto/systemui/statusbar/Clock.smali'),
        ('PlayBarShowControllerImpl', 'smali_classes2/com/hozonauto/systemui/statusbar/policy/PlayBarShowControllerImpl.smali'),
        ('SystemWarnTipsReceiver', 'smali_classes2/com/hozonauto/systemui/SystemWarnTipsReceiver.smali'),
        ('SystemWarnTipsIcon', 'smali_classes2/com/hozonauto/widget/tips/SystemWarnTipsIcon.smali')]
    for name, relative in pairs:
        before = (ROOT / ('适配/1.2.1/preimages/' + name + '.smali')).read_text(encoding='utf-8')
        expected, previous = patched(name, before)
        patch = ''.join(difflib.unified_diff(before.splitlines(True), expected.splitlines(True),
                        fromfile=relative, tofile=relative))
        if (ROOT / ('适配/1.2.1/' + name + '.patch')).read_text(encoding='utf-8') != patch:
            raise RuntimeError('reviewable patch differs from actual generator: ' + name)
        path = decoded / relative
        current = path.read_text(encoding='utf-8')
        if current not in (before, previous, expected):
            raise RuntimeError('scratch host has unrelated edits: ' + relative)
        path.write_text(expected, encoding='utf-8', newline='\n')
    # The OEM compiled XML references the private framework ID 0x01030387.
    # Preserve that reference; apktool omitted the private-resource marker on decode.
    resource = decoded / 'res/layout/media_projection_dialog_title.xml'
    current = resource.read_text(encoding='utf-8')
    old_style = '@android:style/PreferenceHeaderPanel.Material'
    private_style = '@*android:style/PreferenceHeaderPanel.Material'
    if current.count(old_style) == 1 and private_style not in current:
        resource.write_text(current.replace(old_style, private_style), encoding='utf-8')
    elif current.count(private_style) != 1:
        raise RuntimeError('unexpected OEM private-framework style reference')
    classes = SCRATCH / 'work/classes'
    classes.mkdir(parents=True, exist_ok=True)
    # Disposable copies only; ROOT remains the sole maintained source.
    sources = SCRATCH / 'work/sources'
    sources.mkdir(parents=True, exist_ok=True)
    for source in (ROOT / '源码/SrStatusBarViews.java', ROOT / '源码/SrStatusBarLog.java', ROOT / '源码/SrSpeedLimitView.java', ROOT / '源码/SrNamedTips.java', ROOT / '源码/SrTsrSignView.java',
                   ROOT / '源码/SrVehicleAdasMapping.java', ROOT / '源码/SrVehicleAdasProducer.java',
                   ROOT / '工具/compile-only/SystemUILibControllerImpl.java',
                   ROOT / '工具/compile-only/CcView.java', ROOT / '工具/ExtractHelper.java',
                   ROOT / '工具/VerifyLayout.java'):
        shutil.copyfile(source, sources / source.name)
    logger_source = sources / 'SrStatusBarLog.java'
    logger_text = logger_source.read_text(encoding='utf-8')
    if logger_text.count('__SYSTEMUI_BUILD_ID__') != 1:
        raise RuntimeError('diagnostic build identity seam changed')
    logger_source.write_text(logger_text.replace('__SYSTEMUI_BUILD_ID__', options.build_id), encoding='utf-8')
    helper_class_dir = classes / 'com/hozonauto/systemui/sr'
    if helper_class_dir.exists():
        for pattern in ('SrStatusBarViews*.class', 'SrStatusBarLog*.class', 'SrSpeedLimitView*.class', 'SrNamedTips*.class', 'SrTsrSignView*.class', 'SrVehicleAdas*.class'):
            for stale in helper_class_dir.glob(pattern):
                stale.unlink()
    jar = SDK / 'platforms/android-36.1/android.jar'
    # Exact compile-only ABI checked against the decoded OEM consumer, excluded from helper_classes/D8 inputs.
    cc_text = (decoded / 'smali_classes2/com/hozonauto/systemui/statusbar/CcView.smali').read_text(encoding='utf-8')
    for signature in ('.method public setStatus(Ljava/lang/String;)V', '.method public setCcSpeed(I)V'):
        if signature not in cc_text: raise RuntimeError('CcView ABI drift: ' + signature)
    car_jar = SDK / 'platforms/android-36.1/optional/android.car.jar'
    cc_abi = SCRATCH / 'work/compile-only-classes'
    cc_abi.mkdir(parents=True, exist_ok=True)
    run('javac', '-encoding', 'UTF-8', '-source', '8', '-target', '8', '-classpath', jar,
        '-d', cc_abi, sources / 'CcView.java', sources / 'SystemUILibControllerImpl.java')
    run('javac', '-encoding', 'UTF-8', '-source', '8', '-target', '8', '-classpath', str(jar) + ';' + str(car_jar) + ';' + str(cc_abi),
        '-d', classes, sources / 'SrStatusBarViews.java', sources / 'SrStatusBarLog.java', sources / 'SrSpeedLimitView.java',
        sources / 'SrNamedTips.java', sources / 'SrTsrSignView.java',
        sources / 'SrVehicleAdasMapping.java', sources / 'SrVehicleAdasProducer.java')
    helper_classes = sorted((classes / 'com/hozonauto/systemui/sr').glob('*.class'))
    legacy = {'SrStatusBarViews.class', 'SrStatusBarViews$ObservedContainer.class',
              'SrStatusBarViews$PrimaryObserver.class', 'SrStatusBarLog.class', 'SrSpeedLimitView.class',
              'SrNamedTips.class', 'SrNamedTips$Source.class', 'SrTsrSignView.class'}
    actual = {p.name for p in helper_classes}
    producer = {name for name in actual if name.startswith(('SrVehicleAdasProducer', 'SrVehicleAdasMapping'))}
    if actual - producer != legacy or not {'SrVehicleAdasProducer.class', 'SrVehicleAdasMapping.class'} <= producer:
        raise RuntimeError('unexpected producer/helper class closure')
    run(SDK / 'build-tools/36.1.0/d8.bat', '--min-api', '28', '--lib', jar,
        '--classpath', cc_abi, '--classpath', car_jar, '--output', SCRATCH / 'work/helper.zip', *helper_classes)
    run('javac', '-encoding', 'UTF-8', '-cp', JAR, '-d', classes, sources / 'ExtractHelper.java')
    generated_smali = decoded / 'smali_classes2/com/hozonauto/systemui/sr'
    if generated_smali.exists():
        # R1 used lambdas; their D8-generated classes must not survive this source revision.
        for pattern in ('SrStatusBarViews*.smali', 'SrStatusBarLog*.smali', 'SrSpeedLimitView*.smali', 'SrNamedTips*.smali', 'SrTsrSignView*.smali', 'SrVehicleAdas*.smali'):
            for stale in generated_smali.glob(pattern):
                stale.unlink()
    run('java', '-cp', str(classes) + ';' + str(JAR), 'ExtractHelper', SCRATCH / 'work/helper.zip',
        decoded / 'smali_classes2')
    generated = {p.stem for p in generated_smali.glob('*.smali')}
    compiled = {p.stem for p in helper_classes}
    synthetic = generated - compiled
    if not compiled <= generated or any(not name.startswith(('SrVehicleAdasProducer', 'SrVehicleAdasMapping')) or '$$ExternalSynthetic' not in name for name in synthetic):
        raise RuntimeError('generated helper D8 closure differs from compiled source')
    (SCRATCH / 'work/helper-class-manifest.json').write_text(json.dumps(
        {'javac': sorted(compiled), 'd8': sorted(generated), 'synthetic': sorted(synthetic)}, indent=2), encoding='utf-8')
    run('javac', '-encoding', 'UTF-8', '-cp', JAR, '-d', classes, sources / 'VerifyLayout.java')
    run('java', '-cp', str(classes) + ';' + str(JAR), 'VerifyLayout',
        decoded, SCRATCH / 'work/layout-check.dex', options.build_id, SCRATCH / 'original.apk')
    shutil.copyfile(ROOT / '配置/1.2.1/aep.json', SCRATCH / 'metadata.json')
    print('PREPARED: original layout seams + diagnostic boundaries + eight generated helper classes; build=' + options.build_id)
    if options.reuse_decoded:
        print('SOURCE MILESTONE ONLY: existing decoded reused; no APK/AEP build or original revalidation')


if __name__ == '__main__':
    main()
