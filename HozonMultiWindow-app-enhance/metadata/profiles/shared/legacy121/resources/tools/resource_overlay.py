"""Narrow post-preservation overlay. No ZIP IO, build, signing or acceptance."""
import hashlib
import importlib.util
import json
from pathlib import Path

MEMBER = 'res/layout/dock_card_item_media.xml'

def apply_pinned_overlay(stock_plan, compiled_members, reviewed_sha256):
    """Producer entry: the binary validator cannot be replaced by a callback.

    Caller first runs the original exact-stock plan, then this entry, then its
    original archive writer. These new modules/manifests require fresh admission.
    """
    here=Path(__file__).resolve().parent
    manifest=json.loads((here/'revision.json').read_text('utf-8'))
    data=(here/'original-ids.json').read_bytes()
    if hashlib.sha256(data).hexdigest()!=manifest['originalIdsSha256']:
        raise ValueError('Original resource inventory changed')
    ids=json.loads(data)
    spec=importlib.util.spec_from_file_location('music_layout_binary',here/'layout_binary.py')
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    return apply_reviewed_overlay(stock_plan,compiled_members,reviewed_sha256,
                                  lambda value:module.validate_layout(value,ids))

def apply_reviewed_overlay(stock_plan, compiled_members, reviewed_sha256, validate_binary):
    """Use after original preserve_music_stock_resources, before original ZIP writer.

    reviewed_sha256 must be externally admitted for the same unsigned artifact.
    validate_binary must reject unknown/wrong references against original public
    IDs and verify the expected anchors/types/geometry in binary XML. This pure
    adapter does NOT grant that admission or pretend a plaintext check suffices.
    """
    if (not isinstance(reviewed_sha256, str) or len(reviewed_sha256) != 64
            or any(c not in '0123456789abcdef' for c in reviewed_sha256)):
        raise ValueError('Externally reviewed SHA256 required')
    bindings = [b for b in stock_plan['fileBindings'] if b['stockMember'] == MEMBER]
    paths = {b['compiledMember'] for b in bindings}
    if len(paths) != 1:
        raise ValueError('Exactly one compiled locator required')
    payload = compiled_members.get(next(iter(paths)))
    if not isinstance(payload, bytes) or not payload or len(payload) > 1024 * 1024:
        raise ValueError('Same unsigned artifact layout bytes required')
    if hashlib.sha256(payload).hexdigest() != reviewed_sha256:
        raise ValueError('Reviewed layout digest differs')
    if not callable(validate_binary):
        raise ValueError('Independent binary validation required')
    validate_binary(payload)
    result = dict(stock_plan)
    result['resourceFiles'] = dict(stock_plan['resourceFiles'])
    if MEMBER not in result['resourceFiles']:
        raise ValueError('Missing original member')
    result['resourceFiles'][MEMBER] = payload
    result['proof'] = dict(stock_plan['proof'])
    result['proof']['musicLayoutOverlay'] = {'member': MEMBER, 'sha256': reviewed_sha256}
    result['proof']['allResourcesExactStock'] = False
    return result
