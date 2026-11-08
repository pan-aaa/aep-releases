# 唯一成品完整续验交接

工程 `E:/muwindown/HozonMultiWindow-app-enhance`；唯一执行者仍为原出包会话 `01a1b52c-b023-7ea1-a393-445e36c96569`。本修复不发起第二次构建、不升版、不改变业务。

原发行 `multiwindow-05.33.33-20261108-154055052`：原构建 0、原最终核验 1、原入口 1，`.work/release-20261108T154033959` 永久保留该失败。APK SHA256 为 `031058233bef1979f1464cce3d05a3d1798d209c50ace45b6b05a220e907159e`；四项成品完整摘要保存在新冻结收据。

新 `VERIFICATION-FREEZE.json` 表示核验输入冻结，旧 `patches/mainline-lyrics-20261108/FREEZE.json` 保持原字节。旧 freeze 检查因三项已记录的核验文件变更不再作为当前检查入口，不能改写旧清单来消除差异。新检查逐项验证旧冻结除这三文件外全部不变。

协调签收提交及新冻结摘要后，由原出包会话在工程目录执行：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/verify-switch-20261108/freeze_verification.py' --check
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/scripts/build_release.py' --plan metadata/release-plan.json --verify-existing-audit .work/release-20261108T154033959 --verification-freeze patches/verify-switch-20261108/VERIFICATION-FREEZE.json
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/verify-switch-20261108/freeze_verification.py' --check
```

续验在新的 `.work/reverify-*` 目录执行未修改的 `scripts/verify_release.py`：重新从同一签名 APK 提取所有 DEX、重新从 previous APK 提取比较、资源/SO/静态门禁/身份/运行库/AEP独立结构检查全部继续执行。新 `invocation.json` 保留原构建ID及命令的来源，另记本次续验命令；只允许冻结中准确三文件的保护摘要旧→新变化。原保护摘要不重写。

记录实际命令退出码、新审计路径、`entry-result.json`、`final-verification.json`、四成品摘要与新 freeze 后验。即使新核验成功，也只能称“原构建成功＋修复后同成品完整核验通过”，不能称原15:40入口通过。未进行设备安装、歌词联网、ART、Unity画面或盲区告警实测。
