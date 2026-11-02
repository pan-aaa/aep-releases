# APK 对比分析工作记录

## 本次会话目标

为 EP32 多窗口桌面跨车型功能平移建立只读基线和决策地图；本阶段不修改、签名、安装或推送 APK。

## 授权边界

- 已授权：读取项目根目录两份 APK，计算摘要，进行静态/离线分析，生成项目内研究文档。
- 尚未授权：向任何设备安装/推送 APK、连接或控制实车、绕过签名/权限、生成可发布替换包。

## 输入基线（2026-11-02）

| 文件 | 绝对路径 | SHA-256 | 备注 |
|---|---|---|---|
| `HozonMultiWindow.apk` | `E:\W桌面\车机项目\muwindown\HozonMultiWindow.apk` | `28F517575A421F21753A8F26ACD103CBFFD86BE9DC2FA1B2B9D038AA8E3E3811` | 用户确认：EP32 车机提取包；包内身份待核验 |
| `com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk` | `E:\W桌面\车机项目\muwindown\com.hozonauto.multiwindow-3.08.16.1340.3421671.P-30816.apk` | `07D5CB9B6D9F6BDB6369B449F941A2F14261D54F138B9036A64624008EE95386` | 用户确认：EP40 车机提取包；包内身份待核验 |

## 已执行检查

- 使用 PowerShell `Get-FileHash -Algorithm SHA256` 计算摘要。
- 使用 `7z l -slt` 查看 APK 条目；确认两包均包含 `ep32`、`ep36`、`ep40`、`ep41` 等多车型资源。
- 可用工具初检：`adb.exe`、`java.exe`、`py.exe`、`7z.exe`；`apktool`/`aapt`/`apkanalyzer` 未在 PATH 中发现。

## 待处理

- 由“**双 APK 身份、版本与车型基线核验**”补齐 Manifest、版本、证书、DEX/SO/资源差异和工具版本。
- 在目标设备/实车授权前，不把任何静态命中写成运行时支持或验收通过。

## 2026-11-02 — 01-baseline-identity-and-static-diff
- 目标：只读核验用户确认的 EP32 target 与 EP40 donor，未安装/推送/修改 APK。
- 工具：7-Zip 25.01；Android SDK Build Tools 36.1.0 `aapt`/`apksigner`（绝对路径）；Python 3.14.5；Java 17.0.18 可用。apktool/apkanalyzer 不在 PATH。
- 结果：完成 SHA-256、包名/version、证书、Manifest、DEX/SO/资源和车型 token 差异；证据写入 `specs/ep32-multiwindow-migration/research/01-apk-baseline.md` 及根目录 JSON/Manifest 输出。
