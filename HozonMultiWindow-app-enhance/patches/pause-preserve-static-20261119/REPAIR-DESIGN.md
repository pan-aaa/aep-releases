# 最小可审阅修复设计与实施门槛

2026-11-19。当前为条件化设计，尚无已证明的新增业务缺陷；未创建业务 candidate。ROOT-CAUSE.md 中两条被排除的假说不进入实施。

## 已确定的设计边界

目标是同一次合法暂停时保留已经接受且可呈现的 timed 文档。身份/选择/源实例/ingress/seek/song generation/精确确认位置和活动 lease 必须维持现有保护。持有对象必须继续是 display-only，不能提交事件、重启网络、推进位置或伪造新鲜观察时刻。

当前已经有原 bool pause 与真实 metadata pause 确认、旧样本退休、Held、rest/prelude及stage58诊断等静态补丁，本轮不重写已接受内容。

## 最小修复入口如何选

先用真实故障窗口确定**第一处错误转移**，再只改变产生错误的那个方法/短分支：

1. 若证据显示同一有效 Track/Stamp/ingress、已有合格文档、真实暂停确认和精确位置均不变，而observe/retire仍关闭：把现有phase/cause与原短路谓词逐项对应，只修复那个被证明与合同不一致的谓词或状态写入。不能用“删除全部五秒门槛”绕过。
2. 若39成功后，证据显示同一Held/文档进入HOST/SUBMIT仍被消费侧错误清除：只改该消费侧真正失败方法。文档转存与session退休本身不得被替换成持续活跃provider/续租。
3. 若真实metadata产生新ingress/Track：先证明可独立接受的新事件及新session，不跨代次搬旧owner。仅metadata tuple相同不构成播放实例同一的证明。已有缓存可通过新Run正常复用文本；不把缓存命中伪装成原provider连续身份。
4. 若原厂五秒setter被现场证明影响增强overlay最终像素：必须先定位root/panel/几何/overlay的实际变化。只在那个缺失的呈现接缝恢复已有合格frame；不能无条件跳过Host可见性或禁用原厂newSong业务。当前静态链未证明这一条件成立。

## 排除的候选

- 仅凭sameSong跳过onNativeIngress/clearTrack或转移旧Held：欠缺源实例/seek证明。
- 放宽确认位置相等、接受旧Stamp/lease或使用超过五秒的getter作为真实暂停：会取消原安全门槛。
- 将Sample.observedElapsedMs改为当前时刻、定时重复PAUSED、续租以渡过五秒：制造观察事件。
- 删除原厂canNewSongRunnable或无条件afterHostUpdate：尚未证明它能隐藏当前root overlay，且它有真实原厂业务作用。
- 再加stage58诊断：当前主线已有；诊断也不能称为修复。

## 产生候选后的最低静态验证

若root或后续真实本地日志提供可证明缺陷，先在本目录保存原输入SHA，创建独立按方法替换的candidate及明确before/after差异，不写生产/Git。使用原项目生成器做实际javac/D8/方法注入，保存每个真实退出码及完整失败输出，再用现有严格宿主+API28 ABI解析器验证实际smali引用。工具路径只按本目录调整，不改验证语义；失败不删。

本轮没有业务candidate，所以没有执行上述编译/ABI动作。长期owner先前48 sources/209 classes、11,312 host + 6,270 SDK的静态结果属于其已有诊断候选，不能移作本轮新修复验证。最终仍需把静态候选对应到实际安装版本，再以真实自然暂停/恢复窗口验证像素与生命周期；旧V223日志只作为根因线索。
