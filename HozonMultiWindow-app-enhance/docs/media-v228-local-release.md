# V2.0.28 本地实车测试包交付

2026-11-20，Asia/Shanghai。用户授权“能出包吗？”后，唯一完整入口实际构建一次，APK/AEP生成成功。本版包含车2原厂音源暂停凭据的分源语义修补，用于验证暂停约5秒后歌词被清除的问题；车1切歌后卡片失跟随仍未修复，本包未加入后续交接的车1诊断候选。

发行ID：multiwindow-05.33.33-20261120-213349608。产品V1.3.1、增强V2.0.28、哪吒L（EP32）、系统05.33.33；作者、增强ID、VIN激活及兼容条件保持。源码HEAD a408675059e501f1da202edaec21b0cd45ce7ce0，使用其上已冻结的未提交输入，没有新提交。冻结14752项输入/51项证据，SHA-256 4da846c90eae488ed6b787802ba7df21884b2c286e93c44262d8f16f0217a144。

首次完整入口build=0，finalVerification=1、entry=1，原审计.work/release-20261120T210009846保留。原验证器在读取classes2.dex时因Windows提交内存不足，Java native direct buffer分配2043008字节失败；当时额外PowerShell也发生OutOfMemory。用户关闭部分应用后，经过两轴定向审查，仅在新的.work/reverify-v228-memory-20261120T225638427870对同一四件成品续验；verify_release.py、Java512m参数及生产输入保持原样，无重新构建或重签。恢复前冻结、完整验包、恢复后冻结均退出0，原失败审计及四成品摘要保持。原失败退出码没有改写成成功。

最终签名APK三份DEX共11330类（5503/772/5055）重新提取，224个功能类核对通过，静态错误0；运行库入口、签名、16KB对齐及9个原厂SO核对通过。AEP生成自检确认载荷与APK签名；独立structure检查确认头部/schema，按此模式不核验载荷或APK签名。未执行full信封解密或实车验收。最终完整核验SHA-256 6e61d466dadbc46c6d8a76b388180974e1ce10dc3c5f7c5091b518d21dffbd7a。

与紧邻V227成品比较：3111个ZIP条目中3107项内容不变，仅classes3.dex和三个签名记录变化，0增删；decoded输入精确变化6个车2生成类。Manifest、资源、assets、SO和原身份保持。累计历史合同未替换。

[AEP导入包](<../out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1120-2133.aep>) · [最终APK](../out/multiwindow-05.33.33-20261120-213349608.apk) · [驻车验收步骤](media-v228-vehicle-acceptance.md)

| 成品 | 字节 | SHA-256 |
| --- | ---: | --- |
| out/multiwindow-05.33.33-20261120-213349608.apk | 207448070 | `957a5f366b02e4d352d9dbd6dc36c598161aa0189d59397e69e3146d0d9eb850` |
| out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1120-2133.aep | 207474193 | `d761346c3e5db99516df3da909022dda875615229f4466f5a48595345743deea` |
| out/multiwindow-05.33.33-20261120-213349608.json | 2179320 | `a25e1da568126fddee20cf037bab59914c44b2dd526fcc9249ca9c7161273567` |
| out/multiwindow-05.33.33-20261120-213349608.aep.json | 1228 | `da3a0cb2aa87a048b2885bd6c1c1e405bf328f00fb1131fece99564def187517` |

车2按原厂5/6/9/10使用newPlayState枚举、其余含source8使用isPlaying的分组建立真实暂停凭据，并冻结/复核实际newPlayState；已知正时长且position>=duration的终点不当作暂停。保持原身份、曲目、源、位置、host及5秒新鲜度门，没有新增到期清词时间。暂停35秒仅为验收等待。

最终接收patches/v228-local-release-20261120/FINAL-RECEPTION.json，SHA-256 fae85695c4194ebfab314ccdb29a1d10d53a05127e61986d2a386395580f179d。未安装、导入、重启、控制播放、运行单元测试、合成事件、提交、推送或发布，vehicleTested/runtimeVerified=false。车1诊断候选按随后用户交接在本版收尾后处理，不能据出包宣称车1已修复。
