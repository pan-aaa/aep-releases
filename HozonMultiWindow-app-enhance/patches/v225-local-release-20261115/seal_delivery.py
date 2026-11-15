"""Seal this local receipt after all original checks and actual artifact comparison."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import hashlib
import json
import sys

R = Path(__file__).resolve().parents[2]
P = Path(__file__).resolve().parent


def sha(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            value.update(block)
    return value.hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def payloads():
    values = {}
    for path in sorted(P.rglob('*')):
        relative = path.relative_to(P).as_posix()
        assert not path.is_symlink() and not path.is_junction()
        assert path.resolve().is_relative_to(P)
        if path.is_file() and relative not in {'MANIFEST.json', 'SEAL.json'}:
            values[relative] = dict(bytes=path.stat().st_size, sha256=sha(path))
    return values


def verify_external(receipt):
    for row in receipt['artifacts']:
        path = Path(row['path'])
        assert path.stat().st_size == row['size'] and sha(path) == row['sha256']
    for row in read(P / 'BUILD-AUDIT-PINS.json')['files'].values():
        path = Path(row['path'])
        assert path.stat().st_size == row['size'] and sha(path) == row['sha256']
    for row in read(P / 'AUTHORIZATION-AND-PINS.json')['pins'].values():
        path = R / row['path']
        assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256']


def main():
    assert Path.cwd() == R and not sys.flags.optimize and sys.dont_write_bytecode
    assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
    receipt = read(P / 'FINAL-RECEIPT.json')
    assert receipt['status'] == 'built-once-and-verified-local-v225-release-awaiting-root-reception'
    assert receipt['execution']['entryInvocations'] == 1
    assert receipt['sameFreezeBeforeAfter'] is receipt['finalArtifactsMutuallyMatched'] is True
    assert receipt['runtimeVerified'] is receipt['installed'] is receipt['published'] is False
    assert receipt['execution']['entryExitCode'] == receipt['execution']['buildExitCode'] == receipt['execution']['finalVerificationExitCode'] == 0
    assert receipt['execution']['freezePrecheckExitCode'] == receipt['execution']['freezePostcheckExitCode'] == 0
    assert sha(P / receipt['adjacentComparison']['path']) == receipt['adjacentComparison']['sha256']
    assert sha(P / receipt['auditPins']['path']) == receipt['auditPins']['sha256']
    verify_external(receipt)
    comparison = read(P / 'V224-V225-ARTIFACT-COMPARISON.json')
    text = '# V225 本地单次完整构建交付\n\n'
    text += '发行：' + receipt['buildId'] + '；增强修订 V2.0.25。唯一原默认完整入口运行 1 次，完整构建与最终校验均退出 0；原冻结检查前后均退出 0，同一 FREEZE 和完整输入摘要不变。\n\n'
    text += '与正式 V224 比较的是全部 ZIP 条目解压后的真实字节摘要。变化条目：' + '、'.join(comparison['changedEntries']) + '。无 ZIP 条目新增/删除；DEX 类定义新增 ' + str(len(comparison['signedDexClassInventory']['addedClasses'])) + '，无既有类删除或分区迁移。资源、Manifest、SO、应用/作者/增强/激活身份和 APK 签名证书保持。AEP 发行 ID、时间、描述及载荷摘要随本版更新。完整条目清单、DEX 类及输入差异见比较 JSON。\n\n'
    text += '原工具完成最终全部 DEX/入口/资源/Manifest/SO/签名/对齐、1857 累计变更与历史宿主保护。生成 AEP 自检验证载荷与 APK 签名；独立 structure 只验证头部/结构，未执行 full 信封解密。\n\n'
    text += '实际 APK、AEP、record、sidecar 的路径、大小、SHA 见 FINAL-RECEIPT.json，四份成品与原审计对应。BUILD-AUDIT-PINS.json 固定 .work 内原始审计和日志，原失败材料保留，无第二次构建。\n\n'
    text += '本次仅本地出包；未安装、重启、控制播放、操作车辆或发布，未写生产 metadata 或 Git，未执行单元测试。冷启动、跨源切换、暂停保词、车2滚动/休止/seek、吒友循环收藏、专辑并列自然场景与 SR 回归仍按主线记录待实车验收；偶发歌词空白单独追踪。runtimeVerified=false。\n\n'
    text += '首次只读预核曾因额外 HEAD 相等断言停止：后查新提交仅记录 6 个冻结证据文件，生产输入未变。未改原门禁，原 --check 完整通过后才启动唯一构建。此前一次补充读取误用了不存在的 V224 builder 收据路径；随后直接使用正式 V224 root 接收凭据核对四成品。辅助进程列表查询也曾返回 1；这些均不是完整构建或发行门禁失败，没有因此重跑构建。\n'
    with (P / 'REPORT.md').open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(text)
    values = payloads()
    save('MANIFEST.json', dict(scope='v225-local-release-builder-receipt', files=values,
         excludedRootFiles=['MANIFEST.json', 'SEAL.json'], externalArtifacts=receipt['artifacts'],
         externalAuditPinsSha256=sha(P / 'BUILD-AUDIT-PINS.json')))
    save('SEAL.json', dict(scope='v225-local-release-builder-receipt',
         status='sealed-local-v225-build-receipt-awaiting-root-reception',
         at=datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'),
         buildId=receipt['buildId'], manifestSha256=sha(P / 'MANIFEST.json'),
         receiptSha256=sha(P / 'FINAL-RECEIPT.json'), files=len(values),
         bytes=sum(row['bytes'] for row in values.values()), entryInvocations=1,
         freezeSha256=receipt['execution']['freezeSha256'],
         inputSetSha256=receipt['execution']['inputSetSha256'], runtimeVerified=False,
         installed=False, published=False))
    seal = read(P / 'SEAL.json')
    assert sha(P / 'MANIFEST.json') == seal['manifestSha256']
    assert sha(P / 'FINAL-RECEIPT.json') == seal['receiptSha256']
    assert payloads() == read(P / 'MANIFEST.json')['files']
    verify_external(receipt)
    print(json.dumps(dict(status=seal['status'], buildId=seal['buildId'],
         files=seal['files'], bytes=seal['bytes'], manifestSha256=sha(P / 'MANIFEST.json'),
         receiptSha256=sha(P / 'FINAL-RECEIPT.json'), sealSha256=sha(P / 'SEAL.json'),
         runtimeVerified=False), ensure_ascii=False))


if __name__ == '__main__':
    main()
