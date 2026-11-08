# 主工程阶段合入审查

固定点9bfaae1，审查当前工作区增量。依 implement 调用 code-review，按既有不新增代理调度串行进行规范、规格两轴；不是独立双代理审查。

## 规范

- target/java是生产生成权威源；原historical/strict/common封存源未覆盖。新增供词有导入摘要，后续主线接缝和诊断差异单独可见。OEM宿主仅53个完整方法变化，字段/注解及其余方法未变。
- 生成器明确固定58份同包OEM宿主；生成类家族不能被列为OEM、摘要/分区/范围/重复校验保持。release_contract采用调用方传入plan的previousRecord，避免错误读取默认plan。
- 组合验证用真实Android和全宿主ABI，寄存器/invoke/宽值/继承解析0问题；71类隔离汇编通过。没有单元测试、设备执行或完整APK构建。
- 已处理集成交叉：匿名歌词只留一个受控队列；进度外层选择守卫、内层歌词守卫；播放态也受当前源过滤；第三方显示时歌词overlay退出，标题/歌手显式恢复可见。
- 无新增凭据、VIN、歌词正文日志；McLyricFlow仅17种固定事件及饱和计数，每事件5秒最多一次。历史源码原有日志不作为该新增诊断的内容。

## 规格

- 本阶段沿已授权原经验供词，不等待严格native Sampler。搜索结果经标题/歌手/时长匹配、同Run/Track/Session校验及近期事件才接收；不宣称严格防串词，晚到匿名入站局限保留。
- 四项配套布局已接入生产；源栏已有汽水/风火轮列表、启动及按权限/ACTION展示能力。用户追加的“末尾＋→已安装音源弹窗→加入”未在此版本合入，不标通过。
- 原9个采集/图标生成类字节保持；全输入差异只涉及明确媒体宿主、新增类和两XML，G05两处、采集四态/有界落盘、状态修复、故障卡、原厂SO及作者身份保持。保留源码不等于再次实车验收。
- 日志区分request_started/failed/matched、document_accepted/rejected、host_present/no_document/geometry/hidden。host_present表示提交view帧，不代替实际画面。

当前两轴未发现未处理的静态阻塞。资源二进制后验已通过：2676条完整清单仅两XML变化，资源表和Manifest逐字节保持。正式发行合同已准备79项精确输入差异和两项编译XML差异；最终APK/AEP和实车仍需各自证据，当前结果不能称最终包通过。

独立短审随后发现：guardProgressTask把原厂进度刷新绑在歌词Track非空上，缺标题时会吞掉原厂任务。主线修正为同选择/ingress下允许identity与track均为空时执行OEM Runnable；onProgress仍在track为空时直接返回，不生成供词采样。修正后feature-generation-xazotd1j重新生成通过，mainline-lyrics-check-sxymgg4t组合71类汇编/ABI检查通过，480方法/3446invoke、错误0/未解析0，旧功能保留。详见progress-fix-generation.json和最新verification.json；独立原短审RESULT保持原字节。

调度于coordinator-progress-fix-review-20261108.json复核修正及22源/62类摘要，SHA256 ae3db11420b98c8bfcc4e8a951fce272477ece32c8b614a11d63957365eadaa1；明确允许签reviewed、本地提交及冻结。独立规格短审原发现1项P2已处理，独立后验回执由原审查会话另留；不冒称此前短审本来零问题。

独立原审查会话随后交付verification/mainline-short-review-20261108/FOLLOWUP.md及FOLLOWUP-EVIDENCE.json：实际源码与生成$6的非空门已移除，同identity/ingress及外层选择过滤保持；onProgress无track不采样。新组合及生成报告摘要逐项匹配，followup_evidence.py退出0，P2在源码/生成产物层面解决，runtime仍未验。

## 工具失败记录

integrate_hosts首轮方法SHA误计文件尾换行，第二轮歌词入口错误选const/锚点；两次都在生产宿主写入前停止，按封存脚本的rstrip规则及真实new-instance修正后成功。未刷新输入SHA。

第一次诊断apply_patch因historical与strict的present条件形状不同失败，工具原子拒绝未写入；按实际historical方法重做后成功。

resource-link-dd8rgv5_首次资源预链接因未创建apktool资源cache父目录失败；保留日志与report，补创建专用build目录后另起资源验证。此处不组装DEX、不生成完整APK、不签包。

resource-link-c280kwwv两条编译/链接命令退出0；首个后验错误要求resources.arsc也改变，但本轮没有新增资源值/ID。原failed报告保留，audit_linked_resources.py检查完整2676条目，精确要求仅两布局变化、其他条目字节保持。通过收据为resource-link-audit.json，没有重跑编译或自动从失败摘要扩白名单。
