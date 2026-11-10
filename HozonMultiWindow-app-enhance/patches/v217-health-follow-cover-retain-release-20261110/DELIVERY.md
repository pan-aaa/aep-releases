# V2.0.17 本地发行交付

本次唯一完整构建及原最终签名 APK 验包均 exit 0，新 V217 冻结前后检查均 exit 0。未运行单元测试、未推车、未重启桌面、未远端发布或执行 Git 操作。

- buildId：`multiwindow-05.33.33-20261110-170916058`
- 原入口工具会话：`20338`；PowerShell PID `27460`；入口 PID `27548`；原 builder PID `30220`；最终验包 PID `33824`。均为本次已结束的进程标识。
- 原审计：`.work/release-20261110T170833840`
- V216 只读比较会话：`28408`；比较 PID `28488`；实际 exit 0。

## 四件成品

| 文件 | 大小（字节） | SHA256 |
| --- | ---: | --- |
| `out/multiwindow-05.33.33-20261110-170916058.apk` | 207267846 | `0a3ee23328cb69f65fd0c3fb18f7f12bc759c2d58374333200f8c98c6313b7f2` |
| `out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1110-1709.aep` | 207281095 | `aeeea55a4031ca4cab0278ede33f9a6ce647f8f7bbca1641114cc82ee90a4261` |
| `out/multiwindow-05.33.33-20261110-170916058.json` | 2163471 | `dfa7d9e699d6d0aa64fea7b159f384f8af69507461ac5270232762dfc97c3bf3` |
| `out/multiwindow-05.33.33-20261110-170916058.aep.json` | 1228 | `b9debfe79e28ed078e840934d357d6d185b0db7665f5dcedad6d00f643ed969a` |

## 输入与核验

- FREEZE.json：`08d81b0c724d14ca711b1e63cce2ec5baee2c74552e4d9f0993fec7e7245aef0`
- 14626 个生产输入；inputSetSha256：`61e76d971ab7432ad038f58d26d8811677519f13d4421d1b02259e4201eb99e0`
- 批准生产提交：`43aca25f330565c778337c8652459f40c6a6c0eb`；冻结提交：`94f8943`（按已审交接引用，本轮无 Git 操作）。
- 原完整入口和最终核验：`buildExitCode=0`、`finalVerificationExitCode=0`、`independentStructureExitCode=0`；生成自检的 payload/signature 验证为 true，独立 structure 仅确认结构。
- 最终 167 个源码类逐类核对通过，131 个功能类，静态错误 0。
- 作者显示 Pan、作者身份、增强 ID `com.hozonauto.multiwindow`、VIN 模式及原凭据保持；未生成激活码。

## 与已接收 V216 的实际比较

- 75 项生产输入差异；21 个既有类语义变化，30 个新增类，11186 个既有类语义保持。
- 包内变化：`classes2.dex`、`classes3.dex` 和三项签名条目；`classes.dex` 字节保持。
- 资源与 Manifest 保持；9 个原厂 SO 与原 APK/V216 一致，增强 `libaep.so` 与 V216 一致。
- 只读比较重提取已签名 V216 的变化 DEX，并与本次最终验包回读的 DEX 绑定；完整数据见 `V216-DELTA.json`、`FINAL-PACKAGE-FACTS.json`。

## 范围与验证

包含音源自动跟随、封面重复事件顺序修复、暂停保词 r3、SR 有界诊断及离线导出。SR 位置恢复、严格原生供词、第三方循环/收藏适配不在本次包；偶发无词、实车触摸/像素和长期稳定性尚未验证。

驻车验证步骤见 `VALIDATION.md`。本次交付是本地构建与静态成品核验，runtimeVerified=false。

## 独立只读复核入口

从工程根目录运行：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/v217-health-follow-cover-retain-release-20261110/verify_release_receipt.py' --verify --expected-sha256 <SHA256.json的实际SHA256>
```

清单摘要与实际复核终态见 `SEAL-CHECK.json`；此命令只重算已封存文件，不重新构建、不检查演进中的生产目录。
