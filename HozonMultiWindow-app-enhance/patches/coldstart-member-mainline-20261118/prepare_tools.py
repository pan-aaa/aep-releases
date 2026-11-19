"""Prepare minimally adapted, separately reviewable integration tools; no production writes."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
A = R / 'patches/media-static-continuation-20261118'
assert sys.dont_write_bytecode and not sys.flags.optimize


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def emit(name, text):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(text)


pins = {}
changes = {}
for name in ['generate.py', 'validate_production.py']:
    source = A / name
    with (P / name).open('xb') as stream:
        stream.write(source.read_bytes())
    pins[name] = sha(source)

name = 'inspect_generated.py'
source = A / name
text = source.read_text('utf-8')
before = """        assert owner == 'Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;' and methods == [
            'observe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)V'], methods"""
after = """        assert owner == 'Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;' and set(methods) == {
            'members(Landroid/content/Context;)Ljava/util/LinkedHashSet;',
            'membership(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)V'}, methods"""
replacements = [(before, after),
    ("assert semantic == ['Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;']",
     "assert semantic == ['Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;']"),
    ("status='only_observe_execution_changed'", "status='only_saved_membership_execution_changed'")]
for old, new in replacements:
    assert text.count(old) == 1, old
    text = text.replace(old, new)
assert text.count('assert ') == source.read_text('utf-8').count('assert ')
emit(name, text)
pins[name] = sha(source)
changes[name] = replacements

name = 'finalize_production.py'
source = A / name
text = source.read_text('utf-8')
replacements = [
    ("['closed-binding-standards-review-20261118', 'closed-binding-spec-review-20261118']",
     "['coldstart-member-review-20261118/standards', 'coldstart-member-review-20261118/spec']"),
    ('patches/pause-boundary-mainline-20261115/PRODUCTION-INPUTS-FINAL.json',
     'patches/media-recovery-round2-20261118/PRODUCTION-INPUTS-FINAL.json'),
    ('closed_binding_recovery_static_integration_verified', 'coldstart_saved_membership_static_integration_verified'),
    ('plan_path.write_bytes(encoded)',
     "assert read(P / 'GENERATED-REVIEW-RECEPTION.json')['status'] == 'both_generated_reviews_received'\nplan_path.write_bytes(encoded)")]
for old, new in replacements:
    assert text.count(old) == 1, old
    text = text.replace(old, new)
assert text.count('assert ') == source.read_text('utf-8').count('assert ') + 1
emit(name, text)
pins[name] = sha(source)
changes[name] = replacements
receipt = dict(sourceDirectory=A.relative_to(R).as_posix(), templatePins=pins,
               replacements=changes, productionWrites=False, executedGenerator=False)
emit('TOOL-ADAPTATIONS.json', json.dumps(receipt, ensure_ascii=False, indent=2) + '\n')
print(json.dumps(dict(status='reviewable_tools_prepared', files=list(pins)), ensure_ascii=False))
