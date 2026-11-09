"""Prepare V212 metadata after combined reception; leave release approval false."""
from pathlib import Path
import json
import sys
from datetime import datetime

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, sha, require, verify_versions

destination = HERE / 'METADATA-INTEGRATION.json'
require(not destination.exists(), 'Preserve previous metadata receipt')
require(read_json(HERE / 'NETEASE-INTEGRATION.json')['status'] == 'sources_received_generation_pending', 'Availability reception missing')
plan_path = ROOT / 'metadata/release-plan.json'
meta_path = ROOT / 'metadata/aep.json'
plan, meta = read_json(plan_path), read_json(meta_path)
require(plan['enhancementRevision'] == 'V2.0.11' and plan['reviewed'] is False, 'Unexpected release state')
old_plan, old_meta = plan_path.read_bytes(), meta_path.read_bytes()
plan['enhancementRevision'] = 'V2.0.12'
lines = meta['description'].splitlines()
require(lines[0] == 'V1.3.1' and lines[1].startswith('【增强修订】V2.0.11'), 'Unexpected description')
lines[1] = '【增强修订】V2.0.12（外部音源小卡歌词修复与网易可用性诊断）'
lines.insert(2, '【本次修复】外部音源小卡歌词区域最低高度由90px调整为75px，以适配实测80px空隙；沿用三行自适应绘制，原厂音源与大卡阈值保持。补齐布局拒绝、检索空结果、曲名、歌手、候选信息及版本时长不匹配的固定原因；经验匹配规则保持，实车像素与遮挡仍待验证。')
lines.insert(3, '【网易可用性诊断】被动观察原厂安装标记读取、变化通知、helper开关和source8目录结果，区分missing、0、1、other及未观察；使用有界后台F10队列和独立离线导出。保持原厂等于1门控，不写设置、不自动修复安装标记；这些日志无法追溯历史写入者，语音与列表恢复需实车另验。')
meta['description'] = '\n'.join(lines)
verify_versions(plan, meta)
rows = []
for path, old, value in [(plan_path, old_plan, plan), (meta_path, old_meta, meta)]:
    relative = path.relative_to(ROOT).as_posix()
    snapshot = HERE / 'before-metadata' / relative
    require(not snapshot.exists(), 'Preserve previous metadata snapshot')
    snapshot.parent.mkdir(parents=True, exist_ok=True)
    snapshot.write_bytes(old)
    newline = '\r\n' if b'\r\n' in old else '\n'
    data = (json.dumps(value, ensure_ascii=False, indent=2) + '\n').replace('\n', newline).encode('utf-8')
    before = sha(path)
    path.write_bytes(data)
    rows.append({'path': relative, 'beforeSha256': before, 'afterSha256': sha(path)})
destination.write_text(json.dumps({'status': 'prepared_unapproved', 'at': datetime.now().astimezone().isoformat(),
                                  'writes': rows, 'reviewed': False}, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': 'prepared_unapproved', 'revision': 'V2.0.12', 'writes': len(rows)}))
