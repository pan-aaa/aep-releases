# V2.0.34 本地正式交付

产品 V1.3.1；增强 V2.0.34；哪吒 L EP32；目标系统 05.33.33；沿用作者、增强身份与 VIN 模式。buildId：multiwindow-05.33.33-20261124-172914321。

原完整入口 scripts/build_release.py --plan metadata/release-plan.json 已通过；六阶段及原最终验包、总入口全部 exit0。独立验包已通过，主线接收凭证见 E:/muwindown/.work/v234-new-mainline-closure-20261124/FINAL-RECEPTION.json。

三属性只读主动订阅：turn 0x2140087d（1左、2右）、hazard 0x21400590（1开、其他有效整数关）、angle 0x2160087b（正左负右）。专用 Car/manager/event Looper、旧回调隔离；记录 raw/status/area/type/source timestamp/receipt time。无 SR 时仍排空属性队列。队列64、每批最多16、UTF-8单记录最多16384字节、普通发射间隔至少1000ms；有界队列与磁盘失败可能丢失，不承诺无损。

nav-collection 每卷200,000,000字节、最多六卷，正常成熟状态五封口一活动卷；普通append不全卷扫描，恢复限定open/change/failure，保留锁、归属、重启恢复与低空间暂停/恢复策略。记录不填充凑满。

独审重新从最终 APK 和 V233 提取全部三个 DEX；最终11,364类，258生成类一致，303类静态检查错误0，88条外部继承提示。相邻V233输入精确11新增/9修改/5删除；最终规范化比较为8修改，另一个NavCollector$Pending仅调试行号改变、类/方法/字段一致。五删除均为已批准旧内部类；其余类、非DEX非签名ZIP载荷和native不变。媒体切源、SR色带、Unity车模、F10/F1未在本次扩展行为。14,807冻结项及90历史out大小/mtime/SHA均核对通过。

原17:11批因独审发现SR health被错误标记为property diagnostic而取消，原回执不改写。observeGate已精确恢复schema1/kind health，源码独审后重新生成并冻结；本次17:28修订完整入口一次成功。五个更早失败批、取消批与诊断材料继续保留。

| 文件 | 字节 | SHA-256 |
|---|---:|---|
| multiwindow-05.33.33-20261124-172914321.apk | 207546374 | `62c7538fa168efb2d9b82c1a242b102cced98ae65aa6e6abcee058df93fa7102` |
| 多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1124-1729.aep | 207577193 | `cae2ab38f760a5964d90b1c88e4d6ececa927e09515ad83a7a495525a8a32900` |
| multiwindow-05.33.33-20261124-172914321.json | 2185043 | `07432b93a5aa4985ddb199bb2f30545f5ff0ea7044123aba53874dadc8027217` |
| multiwindow-05.33.33-20261124-172914321.aep.json | 1228 | `4b63a5465c98afd50a54d4333dc8ade452d019ca803f0a62814dd1e8df5db990` |

AEP create自检通过；独立structure仅确认header/schema，不构成full信封/载荷独立验证。最终APK签名、运行库、入口与16KiB对齐已独立检查。

runtimeVerified=false。未连车、安装、导入、发布、提交或推送，未运行单元测试或合成车辆数据。真实信号权限/时钟/单位、重连与生命周期、SR/Unity显示、写入开销、慢盘、多进程争用、断电恢复与六卷容量仍需实车验收；离线通过不代表这些场景已经运行。

四版本地回退窗口为V234/V233/V232/V231；因用户要求先远端归档并下载恢复核验，本轮全部94件out额外保护。历史方案见 E:/muwindown/.work/e-disk-space-audit-20261124/HISTORY-CONSOLIDATION-PLAN.md，13条早期版本映射待核。临时收尾实际结果另见主线CLEANUP-CLOSURE.json。

收尾实际完成：40个精确临时目标、74605.0文件，逻辑2064963528.0字节；E卷可用6389383168→8613064704字节，观察净增2223681536字节。94件out及15102行冻结/生成/证据摘要前后不变，全部目标缺席。回执 E:/muwindown/.work/v234-new-mainline-closure-20261124/CLEANUP-CLOSURE.json。保留原失败/取消、原诊断、当前生成smali/report/维护driver及小型验收证据；历史out待远端归档恢复核验后再决策。本次未上传、设备操作或Git提交。
