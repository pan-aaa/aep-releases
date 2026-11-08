# 严格歌词：网易源端状态／进度检查点

日期：2026-11-08。基线 `7504338`。本切片按协调追加任务完成源端接缝调查、最小合同及有限源码候选；**原子源提供方仍阻塞，严格端到端歌词未完成**。

新增交付：

- [SEAMS.md](SEAMS.md)：13行逐入口判定，覆盖setDataSource、预加载、prepared、状态入队、seek完成及相关停止、getter、track-change路径。
- [SNAPSHOT-CONTRACT.md](SNAPSHOT-CONTRACT.md)：必须由源端保证的原子观察、代次与时钟合同，以及与7504338接收端的映射边界。
- [NeteasePlaybackSnapshot.java](java/com/netamade/lyrics/source/NeteasePlaybackSnapshot.java)：1份Java/3类的不可变合同载体；AtomicReader只有接口，无默认实现、生产hook或getter拼接。
- [METHOD-INDEX.md](METHOD-INDEX.md)、[evidence-report-02.json](evidence-report-02.json)：原APK三DEX的直接调用扫描、11类定点提取和63方法原字节证据。
- [contract-verification.json](contract-verification.json)：新合同的javac/javap/D8、静态门禁、闭包及隔离汇编检查；不重复构建7504338的50类或网易原5类候选。

## 本轮新增结论

1. 进度中的ID并非源头保证：native位置事件经队列到 `w$b.c` 后才取当前datasource的ID/码率。j0.N的hash/码率检查无法补回播放实例。
2. prepared链无源token；`w.X`转发无参onPrepared。状态存在二次入队，`j0.V`随后才snapshot当前IAudioInfo。Java metadata快照不足以给此前状态补身份。
3. seek完成事件无请求号；`w.b0`丢开入参player后读当前getter，再通知int位置。不能按完成消息到达顺序标定seek代次。
4. track-change的long语义/唯一性未经证明，上层j0$b实现为空。reset只显式移除what=4，不能据此证明旧prepared/status/position都不会晚到。
5. 全三DEX共26,102类的有界直接调用扫描没有外部setPreloadDataSource调用；只见该方法内部调用setContentWithSourceCustom。反射、动态加载、native调用不在排除范围；nextMusicMeta预取路径仍须独立确认。

## 当前可以与不可以声称的结果

合同载体可以编译、转DEX、通过寄存器/字段/调用检查并隔离汇编。它只保存提供方交来的不可变数据，不验证native真实身份，不会产生状态心跳。**新增可运行的源端采样实现为0，新增宿主接线为0**；明确拒绝按expected identity包装匿名getter结果。

7504338的接收/重发逻辑、原网易请求补丁、生产target/metadata/scripts/out均未修改；没有新严格APK/AEP，没有设备/播放/安装/采集操作或单元测试。下一步所需外部输入已列于合同，无需再次重查同一批getter证明不了的事情。

## 失败记录及审查

首轮调用扫描器javac退出1：本地apktool内dexlib接口没有getClasses/getMethods，且迭代器为raw类型。对照已有成功Inspector的真实接口修正为classSection、direct/virtual methods及显式转换，第二轮五条命令全0，原失败 [evidence-report.json](evidence-report.json)保留。

合同检查脚本首轮在导入阶段退出1：未将已有platform_abi所在封存目录加入模块路径。定位后补齐既有工具路径，重跑五条命令全0；未改断言。详见 [TOOL-FAILURES.json](TOOL-FAILURES.json)。产品代码没有因工具失败做绕过。

依据implement/code-review做主线串行规范、规格两轴复核，见 [REVIEW.md](REVIEW.md)；遵守当前不新增代理、不唤醒其他线的范围，未声称独立双代理审查。

## 与其他线的状态衔接

协调已来报采集新证据：`verification/car1-collection-observation-20261108/141005-662749/`，24sample/24health、8valid、23关联写入回执，全部输出零。此处仅记录新证据入口与来报，未代替采集线复验，不沿用samples0旧快照，也不写轨迹可用、重启或长期采集通过。全局地图与调度状态由协调继续处理。
