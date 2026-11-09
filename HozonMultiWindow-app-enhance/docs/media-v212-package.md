# V2.0.12 歌词主题色修复包

2026-11-09 本地完整发行通过。产品版本V1.3.1，增强修订V2.0.12，VIN激活模式，原作者及增强身份、签名、原厂SO与兼容条件保持。未安装或实车验收。

当前高亮句使用同卡歌名的当前文字颜色，其余歌词使用歌手的当前文字颜色。创建时同步，已有preDraw在render前检查，实际颜色变化才重绘，不依赖下一句或继续播放。保留已合入的汽水外部小卡75px门槛及细分匹配/布局诊断、网易安装标记到source8目录的被动诊断和离线导出。严格源端供词、网易卡片/语音恢复、主题切换和卡片像素效果仍按各自范围等待实车验证。

- Build ID：`multiwindow-05.33.33-20261109-081722089`
- 源码提交：`b65ff35`；冻结提交：`a4b8b31`
- AEP：[多窗口桌面 V2.0.12](<E:/muwindown/HozonMultiWindow-app-enhance/out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1109-0817.aep>)，207212720字节，SHA256 `9d5a5907d8efe258428184c43bf47d27962bcffc7872b07fc2e0f93974caafdb`。
- APK：[最终签名APK](E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261109-081722089.apk)，207202310字节，SHA256 `d0be4b34e9c5b2a80aaa983e1ba82642c7cb0b4277d64cb1a5f8184a5bce034e`。
- [同次发行记录](E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261109-081722089.json)，2157229字节，SHA256 `6083b79943b9767d12ef94a6a8be26561f523f63947977a5b525d5623bf9c4f0`。
- [AEP打包自检回执](E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261109-081722089.aep.json)，1228字节，SHA256 `85d5ad00eeb9027cfcb2b141ce38a05bb424f4e18a22676fe71062c1d3a7a68b`。该文件不是应用中心schemaVersion2发布索引。

唯一完整入口实际执行，构建、最终验包与完整入口退出码均0；最终签名APK的3个DEX已重提取，94功能类与5日志类指令/分支/寄存器/异常表/字段逐项对账，9项原厂native内容保持，AEP生成自检及独立结构检查通过。主线[独立接收收据](E:/muwindown/specs/enhancement-roadmap/evidence/media-v212-release.json)重算四件摘要、固定SDK继承成员、最终歌词取色接线、14580冻结输入及所有冻结证据，退出0，V211四件旧产物摘要保持。

没有单元测试、设备安装、设置写入、播放或远端上传/发布。实车验收重点为驻车主题切换、暂停时换色、大小卡及原厂/外部音源文字可读性；此次静态/发行通过不代表地图全部功能域闭环。
