"""Write the plain-language release handoff from completed actual receipts."""
from pathlib import Path
import json

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
read = lambda p: json.loads(Path(p).read_bytes())
driver = read(HERE / 'DRIVER-RESULT.json')
assert driver['status'] == 'passed' and driver['fullBuildInvocations'] == 1
audit = ROOT / '.work' / driver['newAudits'][0]
entry = read(audit / 'entry-result.json')
final = read(audit / 'final-verification.json')
delta = read(HERE / 'V217-DELTA.json')
assert entry['exitCode'] == final['exitCode'] == 0 and delta['status'] == 'passed'
rows = []
for item in final['artifacts']:
    name = Path(item['path']).name
    rows.append('| `' + name + '` | ' + str(item['size']) + ' | `' + item['sha256'] + '` |')
body = '''# V2.0.18 本地发行交付

唯一完整构建、原最终签名APK验包、生成自检、独立AEP structure检查及冻结前后检查均实际exit0；V217签包差异检查通过。本次只本地发行验包，未推车、安装、重启、发布、发码、运行单元测试或执行Git操作。

buildId：`BUILD_ID`。原审计：`AUDIT_PATH`。原构建driver工具会话为77562；完整构建只调用1次，无重新生成特性或重跑完整入口。固定Python为 `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`。

## 四件成品

文件位于 `E:/muwindown/HozonMultiWindow-app-enhance/out/`。

| 文件 | 字节 | SHA256 |
| --- | ---: | --- |
ARTIFACT_ROWS

## 改动与保留

本轮在V217上增加SR有界位置诊断及离线导出；它帮助记录部分布局、Surface公开位置和能力允许的UI缓存，未增加SR位置恢复修复。真实sr_position正样本仍0。

累计包含已审音源自动跟随、封面重复事件顺序修复、暂停保词及音源栏展开布局调整。应用/增强身份、作者公钥、签名证书、VIN模式和原凭据保持；未生成激活码。能否在车端正常跟随、播放、显示歌词与触摸，仍需驻车验证。

实际签包比较：相对V217的21项生产输入变化；CHANGED_CLASSES个既有类语义变化、ADDED_CLASSES个新增类、UNCHANGED_CLASSES个既有类语义保持。包内只变classes2.dex、classes3.dex和三项签名条目；classes.dex、资源、Manifest、9个原厂SO及增强libaep.so保持。详细方法与字节绑定见V217-DELTA.json、FINAL-PACKAGE-FACTS.json。

最终APK对SOURCE_CLASSES个源码类核对，136个功能类均在目标DEX，最终静态错误0。生成自检确认载荷与APK签名；独立structure只确认结构/元数据，未冒充载荷或full信封解密验证。

## 固定输入

FREEZE：`patches/v218-mainline-integration-20261110/FREEZE.json`，SHA256 `d0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018`。14634输入；inputSetSha256 `77cc03bcd0de4270345bb68f90d01f8913fbfd45054c3990c94cf71e9cc8dd8a`。构建前后库存完全一致。

批准生产提交 `68b96de0de35c436cbd087e021c4f9e18a27b8f8`，冻结提交按主线派单为 `4c19b56`；本轮不执行Git。原V218总审及旧封存保持，派单/前后命令和原始stdout/stderr均保留。

## 待测与未解决

车1最近只读挂载仍V215，本版尚未装车或运行验收。用户最新音源截图发生在该旧版本基线上，根因未定，不能称为V217/V218回归，也不能由这次本地出包认定现场已修复。

SR只保存Surface自身与两级父层共3项，已知更远父卡14baa1b不在内；最多12级计数和scope边界不能替代完整父链。没有上游事件/调用者的跨异步因果ID。顺序快照、反射缓存、RT/native层身份、最终事务、RenderNode animationMatrix、内部场景与像素均有未验证边界。本版不承诺SR空白恢复。

偶发无词、严格原生供词、第三方循环/收藏、生命周期和长期稳定性仍保留待办；不能因为AEP可打包而关闭。之后取得明确驻车安装/运行授权，再按VALIDATION.md逐项确认版本、焦点切换、播放状态、封面、歌词与真实诊断。

## 只读固定摘要验封

封存后由独立持有的SHA256.json摘要运行以下命令；实际摘要、RELEASE-RECEIPT摘要、文件数及回验结果随交回消息提供，不写回已封存文件。

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v218-sr-position-diagnostics-release-20261110/verify_release_receipt.py' --verify --expected-sha256 <交回消息中的固定摘要>
```

默认验封不可变证据/最终成品；加`--sources`同时核当前冻结输入及其证据。命令不重新构建、不操作设备。
'''
body = body.replace('BUILD_ID', entry['buildId']).replace('AUDIT_PATH', audit.relative_to(ROOT).as_posix())
body = body.replace('ARTIFACT_ROWS', '\n'.join(rows)).replace('CHANGED_CLASSES', str(len(delta['changedClasses'])))
body = body.replace('ADDED_CLASSES', str(len(delta['addedClasses'])))
body = body.replace('UNCHANGED_CLASSES', str(delta['semanticUnchangedExistingClasses']))
body = body.replace('SOURCE_CLASSES', str(len(final['comparisons'])))
with (HERE / 'DELIVERY.md').open('x', encoding='utf-8', newline='\n') as destination:
    destination.write(body)
print('DELIVERY.md written from passed original verification and signed V217 comparison.')
