"""记录本地工具清单、原始摘要与适配差异；不访问外部技能或秘密。"""
import ast
import difflib
import hashlib
import json
import sys
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
AUDIT = Path(sys.argv[1]).resolve()
assert AUDIT.parent == ROOT / '.work'
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
migration = json.loads((ROOT/'metadata/toolchain-migration.json').read_text(encoding='utf-8'))
items = []
for item in migration['items']:
    destination = ROOT/item['destination']
    upstream = ROOT/item.get('upstream', item['destination'])
    assert sha(upstream) == item['sha256'], f'原始来源副本变化：{upstream}'
    current = sha(destination)
    record = dict(item, localSha256=current, localSize=destination.stat().st_size, changed=current != item['sha256'])
    if record['changed']:
        assert destination.suffix == '.py', '不允许改变公钥/运行库/公开配置/JAR'
        original = upstream.read_text(encoding='utf-8')
        modified = destination.read_text(encoding='utf-8')
        record['diff'] = ''.join(difflib.unified_diff(original.splitlines(True), modified.splitlines(True), fromfile=item.get('upstream', item['source']), tofile=item['destination']))
        old_asserts = [ast.dump(n) for n in ast.walk(ast.parse(original)) if isinstance(n, ast.Assert)]
        new_asserts = [ast.dump(n) for n in ast.walk(ast.parse(modified)) if isinstance(n, ast.Assert)]
        record['assertionCounts'] = {'upstream': len(old_asserts), 'local': len(new_asserts)}
        assert len(new_asserts) >= len(old_asserts)
    items.append(record)
config = json.loads((ROOT/'metadata/local-tools.json').read_text(encoding='utf-8'))
versions = json.loads((AUDIT/'tool-versions.json').read_text(encoding='utf-8'))
entry = json.loads((AUDIT/'entry-result.json').read_text(encoding='utf-8')) if (AUDIT/'entry-result.json').is_file() else None
extra = []
for path in sorted((ROOT/'scripts').glob('*.py')):
    ast.parse(path.read_text(encoding='utf-8'), filename=str(path))
    extra.append({'path': path.relative_to(ROOT).as_posix(), 'sha256': sha(path), 'size': path.stat().st_size})
report = {'schemaVersion': 1, 'at': datetime.now().astimezone().isoformat(timespec='milliseconds'), 'configuration': config,
 'observedVersions': versions, 'migrationManifestSha256': sha(ROOT/'metadata/toolchain-migration.json'),
 'sourceAndLocalFiles': items, 'projectScripts': extra, 'entryResult': entry,
 'changes': {'build_aep.py': '保留完整安装/回编译/签名/最终APK检查/发行记录/AEP生成与独立结构检查；只对完整unsigned及三份同摘要Manifest的精确收尾AccessDenied做同目录一次增量重试，第二次必须exit0；日志毫秒起止；默认cleanup retained，不重试之前删除。',
 'check_apk.py': '所有最终APK检查保留，完整反提取目录默认保留，不自动批量删除。',
 'aep_protocol.py': 'JCA java/javac使用固定实际路径环境变量，不再依赖PATH解析。',
 'sign_apk.py': 'keytool固定实际路径；原签名与验签保持。',
 'build_release.py': '由原build_once改造；本地配置、固定Python/JDK/SDK、来源与身份保护、五类生成/闭包/六宿主前置、历史out保护、唯一buildid、隔离cache/temp/user.home、完整构建及最终验证真实退出码。Pan完整profile新摘要及姓名回退后旧完整摘要双校验，只允许此次姓名变化，不移除身份断言。',
 'verify_release.py': '由原verify_final改造；全部原43处断言保留并增加Pan完整profile/旧姓名回退摘要及最终包头作者校验；三DEX全反提取、五类与闭包、六宿主/业务/常量命名/原SO/证书作者身份/兼容/AEP独立检查；归一化函数迁入公开基线配置。',
 'aep.py': '仅本地create/verify临时目录增加delete=False，默认保留生成与结构检查现场；不改变加密/签名/载荷自检/结构验证，不修改upstream或外部skill。',
 'regenerate_logging.py': '工具常量读取metadata/local-tools.json，apktool迁移至.tools/apktool固定2.12.1；固定Python，cache/temp/user.home隔离.work，既有工具SHA门禁保持。本次复用已完成且逐字节一致的d3_e6za7五类生成证据，不重新修改或生成业务。'},
 'boundaries': {'externalSkillModified': False, 'unitTestsRun': False, 'deviceOperations': False, 'published': False, 'committed': False, 'cleanup': 'retained', 'runtimeVerified': False,
 'manifestHandleRootCause': '具体占用句柄来源未确认；定向一次重试为经授权的构建恢复策略，不声称消除底层根因。'}}
with (ROOT/'metadata/toolchain-inventory.json').open('w',encoding='utf-8') as stream:
    json.dump(report,stream,ensure_ascii=False,indent=2)
    stream.write('\n')
print(json.dumps({'at':report['at'],'sourceFiles':len(items),'changed':[i['destination'] for i in items if i['changed']],'inventorySha256':sha(ROOT/'metadata/toolchain-inventory.json')},ensure_ascii=False,indent=2))
