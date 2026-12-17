"""Resolve the center from this file, never from cwd or a historical chat identifier."""
import json
import os
from pathlib import Path

CENTER = Path(__file__).resolve().parent.parent


def read(path):
    return json.loads(Path(path).read_text('utf-8-sig'))


def relative(base, text):
    path=Path(text)
    return (path if path.is_absolute() else base/path).resolve()


def configuration(center=CENTER):
    center=Path(center).resolve()
    config=read(center/'设置.json')
    if config.get('schemaVersion')!=1: raise ValueError('发码中心设置版本不支持。')
    location=relative(center,os.environ.get('PROFILE_LEDGER_LOCATION') or config['ledgerLocationFile'])
    data=read(location)
    if data.get('schemaVersion')!=1: raise ValueError('台账位置配置版本不支持。')
    return dict(center=center,root=relative(center,config['maintenanceRoot']),
                ledger=relative(location.parent,data['ledger']),storage=relative(center,config['storageRoot']),
                ledgerLocation=location)


def defaults():
    return configuration()


def alias_required():
    return read(CENTER/'设置.json').get('requireAlias',True) is not False


def set_alias_required(enabled):
    from app import file_guard,save
    path=CENTER/'设置.json'
    with file_guard(path.with_suffix('.offline-license.lock')):
        config=read(path)
        if config.get('schemaVersion')!=1:raise ValueError('发码中心设置版本不支持。')
        config['requireAlias']=bool(enabled)
        save(path,config)
        if alias_required()!=enabled:raise ValueError('使用人设置保存后核对失败。')
