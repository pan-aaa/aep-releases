"""Finite source selection only. No generation, identity issuance or release approval."""
import hashlib
import json
from pathlib import Path, PurePosixPath

REGISTRY_PATH = 'metadata/feature-profiles.json'
INVENTORY_PATH = 'metadata/profile-source-inventory.json'
COUNTS = {'common': 2, 'music': 47, 'sr': 6, 'collection': 5}
SHARED = (
    'src/sr/java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java',
    'src/sr/java/com/hozonauto/sr/util/SrRoutingDiagnostics.java',
    'src/sr/java/com/hozonauto/sr/util/SrSurfacePositionDiagnostics.java',
)
PROFILES = {
    'full': (['music', 'sr', 'collection'], [], [], 58),
    'sr-sample': (['sr'], ['music', 'collection'], [], 6),
    'music-enhancement': (['music'], ['sr', 'collection'], list(SHARED), 50),
}
OVERLAY_PATH = 'src/sr/java/com/hozonauto/sr/util/SrWorkerTiming.java'
OVERLAY_SHA256 = 'fcd565f7bba590b921c9ed1499491eb02efd826525102b70458e569c680b2859'
PROFILE_FIELDS = {
    'profileId', 'loggingModules', 'featureModules', 'excludedFeatureModules',
    'maintenanceFeatureSources', 'extraSourcePolicy', 'hostPolicy', 'identityPolicy',
    'releaseReady', 'blockers', 'retainedSourceExceptions',
    'selectedMaintainedFeatureSources', 'loggingSourceCount', 'retainedSourceGeneration',
}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def strict_json(data):
    def pairs(items):
        result = {}
        for key, value in items:
            require(key not in result, 'Duplicate JSON key: ' + key)
            result[key] = value
        return result
    def invalid_constant(value):
        raise ValueError('Non-JSON constant: ' + value)
    return json.loads(data, object_pairs_hook=pairs, parse_constant=invalid_constant)


def plain(path, root):
    path, root = Path(path), Path(root)
    require(path.resolve().is_relative_to(root.resolve()), 'Contract path escapes root')
    for part in (path, *path.parents):
        require(not part.is_symlink() and not getattr(part, 'is_junction', lambda: False)(),
                'Linked contract path refused: ' + str(part))
        if part == root:
            break
    return path


def canonical_profile(value, allow_legacy_absent=False):
    if value is None and allow_legacy_absent:
        return 'full'
    require(isinstance(value, str) and value in PROFILES, 'Unknown feature profile: ' + str(value))
    return value


def validate_registry(value):
    require(isinstance(value, dict) and set(value) == {
        'schemaVersion', 'status', 'legacyAbsentProfile', 'profiles', 'sourceInventory'},
        'Registry fields differ')
    require(type(value['schemaVersion']) is int and value['schemaVersion'] == 1
            and value['status'] == 'technical-draft-not-installed'
            and value['legacyAbsentProfile'] == 'full', 'Registry schema/legacy policy differs')
    require(isinstance(value['profiles'], dict) and set(value['profiles']) == set(PROFILES),
            'Finite three-profile registry required')
    binding = value['sourceInventory']
    require(isinstance(binding, dict) and set(binding) == {'path', 'sha256'}
            and binding['path'] == INVENTORY_PATH and isinstance(binding['sha256'], str)
            and len(binding['sha256']) == 64
            and all(c in '0123456789abcdef' for c in binding['sha256']), 'Invalid source inventory binding')
    for key, (included, excluded, shared, count) in PROFILES.items():
        p = value['profiles'][key]
        require(isinstance(p, dict) and set(p) == PROFILE_FIELDS, 'Profile fields differ: ' + key)
        require(p['profileId'] == key and p['loggingModules'] == ['common']
                and p['featureModules'] == included and p['excludedFeatureModules'] == excluded
                and p['retainedSourceExceptions'] == shared, 'Unreviewed selection/exception: ' + key)
        require(type(p['maintenanceFeatureSources']) is int
                and p['maintenanceFeatureSources'] == count - len(shared)
                and type(p['selectedMaintainedFeatureSources']) is int
                and p['selectedMaintainedFeatureSources'] == count
                and type(p['loggingSourceCount']) is int and p['loggingSourceCount'] == 2
                and p['retainedSourceGeneration'] == 'feature'
                and p['extraSourcePolicy'] == 'exact-reviewed-inventory-only', 'Source counts/generation differ')
        require(type(p['releaseReady']) is bool and p['releaseReady'] is False
                and isinstance(p['blockers'], list) and p['blockers']
                and all(isinstance(v, str) and v for v in p['blockers'])
                and len(set(p['blockers'])) == len(p['blockers'])
                and isinstance(p['hostPolicy'], str) and p['hostPolicy']
                and isinstance(p['identityPolicy'], str) and p['identityPolicy'], 'Invalid advisory metadata')
    # releaseReady/blockers document candidate status; they do not gate source
    # selection and never replace the original release-plan/authority checks.
    return value


def validate_inventory(value):
    require(isinstance(value, dict) and set(value) == {'schemaVersion', 'modules'}
            and type(value['schemaVersion']) is int and value['schemaVersion'] == 1
            and isinstance(value['modules'], dict) and set(value['modules']) == set(COUNTS),
            'Source inventory schema differs')
    paths = []
    for module, count in COUNTS.items():
        group = value['modules'][module]
        require(isinstance(group, list) and len(group) == count
                and all(isinstance(v, str) for v in group)
                and group == sorted(set(group)), 'Inventory module count/order differs: ' + module)
        for relative in group:
            parts = PurePosixPath(relative).parts
            require(relative.startswith('src/' + module + '/java/com/hozonauto/')
                    and relative.endswith('.java') and chr(92) not in relative and ':' not in relative
                    and all(p not in ('', '.', '..') for p in relative.split('/'))
                    and PurePosixPath(relative).as_posix() == relative, 'Invalid inventory path')
        paths.extend(group)
    require(len(paths) == len({p.casefold() for p in paths}) == sum(COUNTS.values()), 'Inventory collision')
    require(set(SHARED) <= set(value['modules']['sr']) and OVERLAY_PATH not in paths,
            'Shared diagnostic inventory differs')
    return value


def load_contract(root):
    root = Path(root)
    registry_bytes = plain(root / REGISTRY_PATH, root).read_bytes()
    registry = validate_registry(strict_json(registry_bytes))
    inventory_bytes = plain(root / INVENTORY_PATH, root).read_bytes()
    require(hashlib.sha256(inventory_bytes).hexdigest() == registry['sourceInventory']['sha256'],
            'Source inventory binding changed')
    inventory = validate_inventory(strict_json(inventory_bytes))
    return {'registry': registry, 'inventory': inventory, 'bindings': {
        'registry': {'path': REGISTRY_PATH, 'sha256': hashlib.sha256(registry_bytes).hexdigest()},
        'sourceInventory': dict(registry['sourceInventory']),
        'resolver': {'path': 'scripts/feature_profiles.py',
                     'sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest()},
    }}


def select_sources(found, root, group, feature_profile, contract):
    """Called only after source_layout has checked all package/owner ownership."""
    require(group in ('all', 'feature', 'logging'), 'Unknown generation group')
    require(feature_profile is None or group == 'feature', 'Profile only selects feature sources')
    key = canonical_profile(feature_profile, allow_legacy_absent=True)
    validate_registry(contract['registry'])
    inventory = validate_inventory(contract['inventory'])['modules']
    actual = {p.relative_to(root).as_posix() for p in found}
    require(len(found) == len(actual), 'Repeated source path')
    canonical = {p for paths in inventory.values() for p in paths}
    overlay = {OVERLAY_PATH} if OVERLAY_PATH in actual else set()
    require(actual == canonical | overlay, 'Exact maintained source inventory differs: ' +
            json.dumps({'missing': sorted(canonical - actual),
                        'unexpected': sorted(actual - canonical - overlay)}))
    if overlay:
        overlay_profile = key
        if group != 'feature':
            cfg = strict_json(plain(Path(root) / 'metadata/feature-generation.json', root).read_bytes())
            overlay_profile = canonical_profile(cfg.get('featureProfile'))
        require(overlay_profile in ('sr-sample', 'music-enhancement'), 'Timing overlay forbidden in full')
        require(hashlib.sha256(plain(Path(root) / OVERLAY_PATH, root).read_bytes()).hexdigest()
                == OVERLAY_SHA256, 'Unreviewed timing overlay bytes')
    if group == 'all':
        chosen = actual
    elif group == 'logging':
        chosen = set(inventory['common'])
    else:
        p = contract['registry']['profiles'][key]
        chosen = {path for module in p['featureModules'] for path in inventory[module]}
        chosen.update(p['retainedSourceExceptions'])
        require(len(chosen) == p['selectedMaintainedFeatureSources'], 'Selected source count differs')
        chosen.update(overlay)
    return [p for p in found if p.relative_to(root).as_posix() in chosen]


def report_binding(root, profile, sources, contract):
    key = canonical_profile(profile, allow_legacy_absent=True)
    selected = sorted(p.relative_to(root).as_posix() for p in sources)
    p = contract['registry']['profiles'][key]
    inventory = contract['inventory']['modules']
    expected = {path for module in p['featureModules'] for path in inventory[module]}
    expected.update(p['retainedSourceExceptions'])
    overlay = [OVERLAY_PATH] if OVERLAY_PATH in selected else []
    if overlay:
        require(key in ('sr-sample', 'music-enhancement'), 'Timing overlay forbidden in full report')
        require(hashlib.sha256(plain(Path(root) / OVERLAY_PATH, root).read_bytes()).hexdigest()
                == OVERLAY_SHA256, 'Unreviewed report timing overlay bytes')
    require(len(selected) == len(set(selected)) and set(selected) == expected | set(overlay),
            'Report source selection differs')
    return {'schemaVersion': 1, 'profileId': key, **contract['bindings'],
            'retainedSourceExceptions': list(p['retainedSourceExceptions']),
            'selectedMaintainedFeatureSources': p['selectedMaintainedFeatureSources'],
            'overlaySources': overlay, 'selectedSources': selected}
