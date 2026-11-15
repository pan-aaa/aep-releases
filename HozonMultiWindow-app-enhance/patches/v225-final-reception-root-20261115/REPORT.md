# V225 主线最终接收

本地成品已接收，buildId multiwindow-05.33.33-20261115-191709351。主线实际核验26份builder封存载荷（1175663B）、12份原审计文件及APK/AEP/record/sidecar四份实际成品，receive_release.py退出0。独立比较所有真实APK解压条目，只有classes3.dex与三个签名记录变化，无条目增删。

原默认完整入口仅一次，完整构建、最终校验、冻结前后检查均0；主线再次原check也0。来源提交4e07e165b8df83040c6775d7a014c8c78cc36ed2，FREEZE0ea1410164ec62bf09ecc3400f84572fe14ea3efd591c63bf01e0981299cd48f，14729生产输入和497证据前后不变。

最终接收FINAL-RECEPTION.json SHA b83cc12d0d998ea45988f8172eeab452ba81532afb436be15efe72828e57d179。实际摘要、AEP检查范围、原审计身份和未验场景均见该JSON；版本交付说明为docs/media-v225-local-release.md。三项无关dirty保持原hash，未暂存。

以上仅本地构建与成品核验。未安装、重启、控制播放、操作设备或发布；未执行单测、合成事件或AEP full信封解密。自然验收继续开放，顺序见NEXT-ACCEPTANCE.md。封存时的旧集成说明保持原字节，未将其状态追写成运行通过。
