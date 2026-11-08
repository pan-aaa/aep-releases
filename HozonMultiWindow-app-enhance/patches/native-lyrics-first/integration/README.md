# 严格歌词共用层增量

本目录为主线候选，**未写生产、未出严格 APK/AEP、未做运行验收**。不得作为独立歌词功能发行。原 `common/`、`strict/` 和 `historical/` 原字节保留；经验试用包继续使用自己的快照。

2026-11-08 新增网易桌面 Session 接收与条件绑定：完整源码现为十一份 Java、50类，播放器新增同实例缓存重发和失效事件。详见[身份、消息、提供方缺口合同](NETEASE-SESSION-CONTRACT.md)。两端候选检查通过；可信状态/进度及合法实际端点仍无实现，尚不能注册生产或构建严格可用包。下文九源/35类是11月7日阶段记录，生产组合应使用当前完整十一源及后续真实端点。

## 已实现

- 九份 Java：原五源的共用增量、`NativeLyricAdapter`、原 QQ 两源的原字节导入、`QqNativeAdapterBinding`。
- 适配器仅在已附着 holder 和有效 Track 下启动。清曲、移除元数据、切源、detach、明确 seek 和租约失效停止；关闭先断开引擎引用，避免 stop→close→render 递归。一次失败不会每帧反复 start。
- Session 保存建立时的 ingress；解析前、解析后提交和呈现前均复核。即使相同 ID/标题，新的入口代际也不复用旧 Session。
- 在 `HzMediaInfo` 入口复制不可变元数据；严格源不把 Binder 同时逐字段修改的 `CardMediaInfo` 当作原子快照，也不采用匿名进度/播放态初始化。
- 两处宿主增量替换原十四方法中的 metadata/source hook，仍是四类十四方法，无寄存器变化、无方法外变化。
- 合并 QQ 的 `nativeIngress()`、`hostInvalidated()`；绑定包装器接收真实 `EndpointProvider`，并复核 QQ `begin()` 返回的 Track 必须与共用 start 入参是同一对象。

## 实际验证

`verification.json` 指向本轮最后一次真实报告：javac Java 8、javap、D8 minAPI28、35 类、当前宿主 ABI、寄存器/调用/字段门禁、四类十四方法隔离汇编通过。未执行单元测试或应用代码。

首轮报告 `.work/strict-lifecycle-gy77xqil/report.json` 保留 failed：旧歌词编译时的宿主 ABI 清单中三文件已被后续 V2.0.5/V2.0.6 修改。`host-baseline-delta.json` 列旧 SHA、当前 SHA、78a1d3f 已提交 blob SHA，验证器核对这三个精确变更及其 Git 原文后，再检查全部 11,113 个旧清单项。未忽略未知漂移，原工具和旧报告未重写。

## 尚未接入

`installNativeAdapter(5, new QqNativeAdapterBinding(realProvider))` 只有在实际实现 QQ 正常授权、选定 user/token 与完整 songId、源头播放实例/进度采样后才可调用。没有默认成功 provider、自动绑定、额外权限或凭据。原候选无参 start/stop 假设已由此包装层替代，不把 `QqNativeLyricAdapter` 强行改成同名空实现。

网易请求结果补丁见 `../netease/`。桌面 transport 本地候选已实现，目前没有可信状态/进度和实际端点，不注册网易适配器。明确 seek 后暂时静默，等待该源新 metadata；恢复显示仍须源端确认 seek 后同实例快照，不能给旧进度盖新时间。

生产接入应按原十四方法补丁再应用本目录两处方法增量；Java 取本目录完整组合，受控生成全部内部类。此候选的编译不包含最终发行合同/包校验。还须审阅经验副本发现的 `preservedHostClasses` 生成器增量，避免歌词包前缀误删除原宿主；本轮未修改主线生成器。
