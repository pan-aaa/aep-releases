# 猎装 EP41 V1.0.0-SR｜2026-12-14

原厂 `com.hozonauto.multiwindow`，30826 / `3.08.26.1810.f333e2a.P`，原包 SHA-256 `b082f987a9004ec30de6f96af04e8b912612f507540b63fe3ea4d710da96a02e`。`s-hunter-fresh-sr-r1`，`com.hozonauto.multiwindow.s-shootingbrake.sr`，仅 VIN。复用本根 261214-01 作者和 APK 签名，非新的 Android 应用。普通版源、产品 metadata 及历史发行件不改。以下路径相对 fresh 根。

## 正式目录 `out/1.0.0/sr-261214-01`

- `多窗口桌面-哪吒 S猎装（EP41）-V1.0.0-SR-2026-1214-1914.aep`，191830719 B，SHA-256 `d30c3c08e86f320b86558970a194e6670a1d2865a9060dee94db234e99bfdedd`。
- `s-hunter-sr-v1.0.0-261214-01.apk`，191825576 B，`663ab4124a445b6751e1550bc2945cf5639821c08e66f95079471af1d3ba0753`。
- `s-hunter-sr-v1.0.0-261214-01.json`，`92fc83d18c51e5bc35e01e34e5a2422e306efc57174b0072ebaff28275b13a14`。
- `s-hunter-sr-v1.0.0-261214-01.aep.json`，`e0fa24abc0ee2e8ea9c93da3fdceb007921e2553e1a7a7eaa5b3b7bef3427abf`。

## 本地证据

`.work/build/s/sr01/HANDOFF.md`、`delta.json`、`package-plan.json` 和 `build-freeze.json` 记录了装配、输入及实参。首轮同名 EnvironmentData 选择失败，wrapper 1，child 未读回。限定 SR 包路径后预检、变更汇编退出 0。`launch.ps1` 一次，`launch.exit.json` 和 `aep-build.exit.json` 的外层、探针、runner、builder 全 0。`work/s-hunter-sr-v1.0.0-261214-01-logs/` 的 create 自检验证载荷和 APK 签名，独立 check 验证头和结构，均为 vin；未做车端信封解密。

签后 `ReadChanged` 退出 0；`.work/build/s/sr-check/verify.py` 退出 0，见同目录 `receipt.json`。读回工具前两次编译退出 1（精简版 API 和重载），改用冻结 JAR 的实际接口后退出 0。PowerShell 首次面板数组比较无有效布尔值，后续命令含 NUL 未启动，最终按 AAPT 两份完整 xmltree 忽略源行号比较。读回事实如下：

- 签名 APK 的 34 个指定类与冻结汇编规范化结果逐项相同。全部 DEX 中 fresh 命名空间只有 24 个预期 SR 与诊断类。72 个 Music/Lyric 功能类已移除，类型引用为零。共用 Diagnostic 保留音乐日志枚举及方法，34 类中无 music/lyric 诊断调用。
- 三个原厂音乐宿主和播放面板、ids、public 均按原厂摘要恢复。签后卡片宿主与原厂规范化一致，播放面板与原厂一致，无 `fresh_music_manage_button`，未加入音源管理、歌词与在线搜词。五个 SR 标签均在。APK 签名证书与 261214-01 相同。
- 驻车待验：加载器核 releaseId 和 APK SHA，重启检查首页、SR 第二页、五项记忆、原厂音乐和音源切换；核 SFeatureDiag 的 build/profile/session/operation/seq、请求、失败、实际画面和采集导出。未安装、发布、实际发码或做动态功能验证。

构建进程与首字节锁已释放。正式四件、配方、输入差异、诊断版本、原始日志、读回证据和上游引用保留；签后消费已完成，decoded、临时编译目录及读回展开树可按治理流程核销，不删除历史 provider。

## 发码中心

CURRENT 已追加专版，保留其引用的 `.work/build/s/sr-check/receipt.json`。台账产物第 47 行、附件第 166 至 169 行和四个链接已登记。`--check`、界面和 `Service.preview` 均退出 0。普通版和专版交叉选件被拒绝。预览匹配本批作者、原包、VIN 模式和 AEP 摘要。专版尚未获得正式签发准入，预览返回 `blocked`，未实际发码。预览前后台账、激活码和事务目录不变。接入回执在工作区 `.work/sr-license-1214/` 的 `current.json`、`native.json`、`check.json`、`gui.json`、`preview.json`。
