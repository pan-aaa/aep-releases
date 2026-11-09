# V212 唯一快速发行交接

用户授权先修歌词颜色再快速出包。新主线冻结位于本目录 FREEZE.json；旧 media-next 审批已被本次颜色修复取代，不得使用旧交接出包。

工程 E:/muwindown/HozonMultiWindow-app-enhance。原出包会话 01a1b52c-b023-7ea1-a393-445e36c96569 在收到具体新冻结摘要后：先本目录 freeze_inputs.py --check，再唯一一次 scripts/build_release.py，终态后再次 --check。均使用 E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B 和绝对脚本路径。

保存实际PID、audit、完整入口退出码、最终验证退出码、前后冻结检查退出码、同次APK/发行记录/AEP/索引的路径、大小、SHA256及最终验包结果。交付写入新的 verification/media-v212-release-20261109 目录，冻结后不写本目录/生产输入。不得重新手工构建或放宽断言。保留旧包与全部失败证据。产品V1.3.1、增强V2.0.12、VIN模式，作者/增强身份、证书、原厂SO与兼容条件保持。不安装、不写设置、不上传。
