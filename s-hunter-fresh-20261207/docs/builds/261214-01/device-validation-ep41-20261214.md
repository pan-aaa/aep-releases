# 车 4 EP41 导入记录

- 时间：2026-12-14 10:47（Asia/Shanghai）；设备地址：`10.66.50.10:35555`；车机标识：`HZEP41`；系统 Android 11 / API 30 / ARM64。
- 车机原厂桌面版本：`versionCode=30826`，`versionName=3.08.26.1810.f333e2a.P`；原厂 APK SHA-256 `b082f987a9004ec30de6f96af04e8b912612f507540b63fe3ea4d710da96a02e`，与本工程冻结原件一致。
- 车机 `CarDrivingStateService` 返回 `Current Driving State: 0`，`CarUxRestrictionsManagerService` 返回 `State:parked`。本次只做驻车导入和启动核对，未行驶操作。

## 导入

- 本地源：`out/1.0.0/release-261214-01/多窗口桌面-哪吒 S猎装（EP41）-V1.0.0-一-2026-1214-0909.aep`，SHA-256 `818ed3c39f712e9a0eabe739d1884135befcc6702c97e2813f1f4625925e65b8`。
- 远端路径：`/data/local/tmp/aep-s-hunter-261214-01.aep`；`adb push` 退出 0，远端大小 `191946124` 字节，广播后源文件仍保留。
- 广播：`io.github.netamade.action.IMPORT_AEP`，`delete_after_success=false`；`am broadcast` 退出 0，回执 `result=0` 仅作投递结果。
- 监听到的终态：包信息已验证、解密 0%→87%→100%、完整性校验通过、正在增强、增强已生效，条目 `8c553b9f000d535826d398c326dc26ca2b9488ae90a0d0d28d01ce608381efe2:com.hozonauto.multiwindow.s-shootingbrake`，版本 `s-hunter-v1.0.0-release-261214-01`，摘要前缀 `b597acaea0788e3c`，最终“增强成功”。

## 目标核对

- `pm path com.hozonauto.multiwindow` 仍为 `/system/priv-app/HozonMultiWindow/HozonMultiWindow.apk`；车机读取 SHA-256 `b597acaea0788e3c4dc1f897fc69f3d873c43d42356906ef690cc9e664e8cfde`，与本地修复 APK 完全匹配。
- 目标包版本仍为 `30826 / 3.08.26.1810.f333e2a.P`，ABI `arm64-v8a`。增强控制器进程和目标应用进程均存在；`MainActivity` 当前 resumed，目标 PID `1652`。
- 本次未执行整车行驶、长时间功能矩阵、音源/歌词/色带人工验收或恢复原厂。`runtimeVerified=false` 仍是离线构建记录字段；本记录只证明本次 AEP 在车机上的导入、挂载终态和目标启动核对。
