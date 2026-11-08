"""Generate reviewable observer insertions; never writes production."""
from pathlib import Path
import difflib
import hashlib
import json
import re

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1]
HELPER = 'Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;'
EVENT = 'Landroid/car/hardware/CarPropertyValue;'
manifest = {'productionWrites': False, 'hosts': []}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def block(code):
    return '    # turn_diag_begin\n' + code + '    # turn_diag_end\n'


def call(method, args):
    return '    invoke-static {' + ', '.join(args) + '}, ' + HELPER + '->' + method + '\n'


def const(register, value):
    return f'    const/16 {register}, {value:#x}\n'


def event(stage, value='p1', detail='v1', temp='v4'):
    return const(temp, stage) + call('event(' + EVENT + 'II)V', [value, temp, detail])


def card(stage, detail='v0', temp='v1'):
    return const(temp, stage) + call('card(II)V', [temp, detail])


def after(body, anchor, code):
    assert body.count(anchor) == 1, anchor
    return body.replace(anchor, anchor + block(code))


def before(body, anchor, code):
    assert body.count(anchor) == 1, anchor
    return body.replace(anchor, block(code) + anchor)


def host(path, edits):
    source = PROJECT / 'target/decoded' / path
    raw = source.read_bytes()
    text = raw.decode('utf-8').replace('\r\n', '\n')
    updated = text
    methods = []
    for name, edit in edits:
        matches = [m for m in re.finditer(r'^\.method[^\n]*\n.*?^\.end method', updated, re.M | re.S)
                   if ' ' + name + '(' in m.group(0).splitlines()[0]]
        assert len(matches) == 1, (path, name)
        match = matches[0]
        original = match.group(0)
        candidate = edit(original)
        assert original != candidate
        old_locals = re.search(r'^    \.locals (\d+)$', original, re.M).group(1)
        new_locals = re.search(r'^    \.locals (\d+)$', candidate, re.M).group(1)
        if old_locals != new_locals:
            # Original methods use p aliases for parameters. Extending locals may not shift any v alias.
            original_registers = [int(n) for n in re.findall(r'\bv(\d+)\b', original)]
            assert not original_registers or max(original_registers) < int(old_locals), name
        restored = re.sub(r'    # turn_diag_begin\n.*?    # turn_diag_end\n', '', candidate, flags=re.S)
        restored = restored.replace('    .locals ' + new_locals + '\n', '    .locals ' + old_locals + '\n', 1)
        assert restored == original, 'Non-observer change: ' + name
        methods.append({'method': original.splitlines()[0].rsplit(' ', 1)[1],
                        'beforeLocals': int(old_locals), 'afterLocals': int(new_locals),
                        'observerRemovalRestoresOriginal': True})
        updated = updated[:match.start()] + candidate + updated[match.end():]
    result = updated.replace('\n', '\r\n').encode('utf-8') if b'\r\n' in raw else updated.encode('utf-8')
    for folder, data in [('before', raw), ('after', result)]:
        output = HERE / folder / path
        output.parent.mkdir(parents=True, exist_ok=True)
        output.write_bytes(data)
    diff = ''.join(difflib.unified_diff(text.splitlines(True), updated.splitlines(True),
                                      fromfile='before/' + path, tofile='after/' + path))
    output = HERE / 'diff' / (path + '.diff')
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(diff, encoding='utf-8', newline='\n')
    manifest['hosts'].append({'path': path, 'beforeSha256': sha(raw), 'afterSha256': sha(result), 'methods': methods})


def registration(body):
    anchor = '    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;\n'
    body = after(body, anchor, call('manager(Ljava/lang/Object;)V', ['v0']))
    anchor = '    invoke-virtual {v3, v4, v2, v5}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z\n'
    body = before(body, anchor, call('registerCall(I)V', ['v2']))
    return after(body, anchor, '    move-result v5\n' + call('registerReturn(IZ)V', ['v2', 'v5']))


host('smali_classes2/com/hozonauto/libs/carmanager/CarServiceHelper.smali', [('registADASListener', registration)])
host('smali_classes2/com/hozonauto/libs/carmanager/CarServiceHelper$3.smali', [
    ('onChangeEvent', lambda b: after(b, '    .locals 2\n', const('v1', -1) + event(9, temp='v0')))])


def set_ids(body):
    body = after(body, '    .locals 4\n', call('requested([I)V', ['p1']))
    anchor = '    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z\n'
    return after(body, anchor, '    move-result v0\n' + card(1))


def register_lambda(body):
    body = body.replace('    .locals 1\n', '    .locals 2\n', 1)
    body = after(body, '    .locals 2\n', const('v0', -1) + card(33))
    anchor = '    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->registADASListener([I)V\n'
    body = before(body, anchor, call('registrationStart()V', []))
    body = after(body, anchor, const('v0', -1) + card(34))
    return after(body, '    move-exception p0\n', const('v0', -1) + card(6))


def send_can(body):
    anchor = '    iget-object v1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropIdMap:Ljava/util/HashMap;\n'
    # The map is read twice; observe the first read without changing either instruction.
    body = body.replace(anchor, anchor + block(const('v4', 11) + call('present(' + EVENT + 'ILjava/lang/Object;)V', ['p1', 'v4', 'v1'])), 1)
    for stage, invocation in [(12, '    invoke-virtual {v1}, Ljava/util/HashMap;->size()I\n\n    move-result v1\n'),
                              (13, '    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z\n\n    move-result v1\n')]:
        assert invocation in body
        body = body.replace(invocation, invocation + block(event(stage)), 1)
    anchor = '    invoke-virtual {v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->canSendData2Unity()Z\n\n    move-result v1\n'
    body = after(body, anchor, event(14))
    anchor = '    iget-object v1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrCardSwitchPropMap:Ljava/util/HashMap;\n'
    body = after(body, anchor, const('v4', 38) + call('present(' + EVENT + 'ILjava/lang/Object;)V', ['p1', 'v4', 'v1']))
    anchor = '    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z\n\n    move-result v1\n'
    # Its second occurrence belongs to the switch map, following the already instrumented first map.
    position = body.index(anchor, body.index('->mSrCardSwitchPropMap:'))
    end = position + len(anchor)
    return body[:end] + block(event(39)) + body[end:]


def connection(stage):
    def edit(body):
        body = body.replace('    .locals 0\n', '    .locals 2\n', 1)
        return after(body, '    .locals 2\n', const('v0', -1) + card(stage))
    return edit


host('smali_classes3/com/hozonauto/sr/view/LeftCardWarnViewHelper.smali', [
    ('setAdasIds', set_ids), ('lambda$setAdasIds$0', register_lambda), ('sendCanSignalToUnity', send_can),
    ('onChangeEvent', lambda b: after(b, '    .locals 3\n', const('v1', -1) + event(10, temp='v0'))),
    ('onConnectSuccess', connection(7)), ('onDisconnect', connection(8)),
    ('onErrorEvent', lambda b: after(b, '    .locals 0\n', call('error(II)V', ['p1', 'p2'])))])


def switch(body):
    body = body.replace('    .locals 9\n', '    .locals 10\n', 1)
    body = after(body, '    :cond_0\n', '    move-object v9, p0\n')
    body = after(body, '    :goto_3\n', call('decision(' + EVENT + 'ZZLjava/lang/Object;)V', ['v9', 'v6', 'v2', 'p1']))
    anchor = '    invoke-interface {p1, v2}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;->onSrCardSwitch(Z)V\n'
    body = before(body, anchor, event(16, 'v9', 'v2', 'v8'))
    return after(body, anchor, event(17, 'v9', 'v2', 'v8'))


host('smali_classes3/com/hozonauto/sr/util/SrCardSwitcher.smali', [('closeFaultCard', switch)])


def dispatch(body):
    body = after(body, '    .locals 1\n', card(18, 'p1', 'v0'))
    return after(body, '    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V\n', card(19, 'p1', 'v0'))


def execute_card(body):
    body = after(body, '    .locals 6\n', card(37, 'p1', 'v0'))
    for stage, invocation in [(20, '    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->hasFault()Z\n\n    move-result v0\n'),
                              (21, '    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp41()Z\n\n    move-result v0\n'),
                              (22, '    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z\n\n    move-result v0\n')]:
        body = after(body, invocation, card(stage, 'v0', 'v5'))
    body = after(body, '    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;\n\n    move-result-object v0\n', call('view(Ljava/lang/Object;)V', ['v0']))
    body = after(body, '    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->faultViewHide(Z)V\n', card(36, 'v1', 'v5'))
    return after(body, '    invoke-virtual {v2, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setOverridePage(IZ)V\n', card(24, 'v0', 'v5'))


host('smali_classes2/com/hozonauto/multiwindow/MainActivity$10.smali', [('onSrCardSwitch', dispatch), ('lambda$onSrCardSwitch$0$MainActivity$10', execute_card)])


def enqueue(body):
    body = body.replace('    .locals 1\n', '    .locals 2\n', 1)
    body = after(body, '    iget-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread;->mThread:Ljava/lang/Thread;\n', const('v1', 25) + call('present(' + EVENT + 'ILjava/lang/Object;)V', ['p1', 'v1', 'v0']))
    anchor = '    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z\n'
    return after(body, anchor, '    move-result v0\n' + event(26, detail='v0', temp='v1'))


host('smali_classes3/com/hozonauto/sr/util/LooperUnityThread.smali', [('sendMessage', enqueue)])
host('smali_classes3/com/hozonauto/sr/util/LooperUnityThread$1.smali', [('run', lambda b: after(b,
    '    if-eqz v0, :cond_0\n', const('v2', -1) + event(27, 'v0', 'v2', 'v1')))])


def send_property(body):
    body = after(body, '    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z\n\n    move-result v0\n', event(28, detail='v0', temp='v1'))
    anchor = '    invoke-virtual {v0, v1, p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V\n'
    body = before(body, anchor, const('v2', 29) + call('bridge(ILjava/lang/String;Ljava/lang/Object;)V', ['v2', 'v1', 'p1']))
    return after(body, anchor, const('v2', 30) + call('bridge(ILjava/lang/String;Ljava/lang/Object;)V', ['v2', 'v1', 'p1']))


host('smali_classes3/com/hozonauto/sr/util/SrUnityHelper.smali', [('sendCarPropertyValue', send_property)])


def bridge(body):
    body = body.replace('    .locals 2\n', '    .locals 3\n', 1)
    anchor = '    invoke-static {v0, v1}, Lcom/hozonauto/unitymessage/AndroidToUnity;->SendObjToUnity(Ljava/lang/String;Ljava/lang/Object;)V\n'
    body = before(body, anchor, const('v2', 31) + call('bridge(ILjava/lang/String;Ljava/lang/Object;)V', ['v2', 'v0', 'v1']))
    return after(body, anchor, const('v2', 32) + call('bridge(ILjava/lang/String;Ljava/lang/Object;)V', ['v2', 'v0', 'v1']))


host('smali_classes2/com/hozonauto/bridge/bean/manager/MultiWindowDataManager$2.smali', [('run', bridge)])
(HERE / 'hosts.json').write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'hosts': len(manifest['hosts']), 'methods': sum(len(h['methods']) for h in manifest['hosts']), 'productionWrites': False}))
