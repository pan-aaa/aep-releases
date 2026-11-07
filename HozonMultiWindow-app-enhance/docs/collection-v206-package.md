# V2.0.6 长期采集包（含空目标诊断防护）

本包保留独立采集和四按钮图标修复，新增G05两处诊断长度检查；产品V1.3.1，增强V2.0.6，目标ep32-2.0.0。build-id为`multiwindow-05.33.33-20261107-132746239`。唯一完整入口在2026-11-07T13:45:46.146+08:00正常结束，构建/最终核验均为0；主线规范/规格复核、独立候选审阅及同包最终验收也已完成封存，G05三指令增量与全部11115类精确对账通过。可安排首次驻车设备验收，真实采集尚未启用。

## 产物与核验

| 产物 | 大小（字节） | SHA-256 |
| --- | ---: | --- |
| [签名APK](<E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261107-132746239.apk>) | 207071238 | `e453b1e25f8ea1695b6e6111a958185be16dfa7787bb2f7ad2c7921ab1af89a0` |
| [AEP](<E:/muwindown/HozonMultiWindow-app-enhance/out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1107-1327.aep>) | 207078465 | `0c518a1ddc448a9671bf7bdd88bdbadb16fb00328ec679031b07e068d9c1dd30` |
| [发行记录](<E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261107-132746239.json>) | 2143190 | `8312a94bcb5fc69f682575b4ae3dcda8f7831ad337452f2c1eec72c280341db2` |
| [AEP索引](<E:/muwindown/HozonMultiWindow-app-enhance/out/multiwindow-05.33.33-20261107-132746239.aep.json>) | 1228 | `a6d11d87778fe77c6465f30cf84f9b9e8215e8845f6d3e5a70fa30b935ff35d1` |

[发行证据](../../specs/enhancement-roadmap/evidence/g05-v206-release.json)固定完整入口及四产物。主线复算四产物并确认9项冻结输入未变。最终三DEX共11115类，相关静态检查98方法、0错误；相对Pan1857累计九新增类、六宿主十二方法。原九SO、资源/Manifest等非DEX非签名载荷、作者/增强身份、VIN模式、证书、兼容及旧日志保持。AEP生成自检和structure工具通过；未做full信封解密或设备运行。

相对V2.0.5仅EnvironmentData.makeDecisionPts一个方法新增三条指令：对s_x和s_type判空长度后再读诊断首项。空组省略不可读取的sx0/st0，继续原日志末尾和产点；非空组行为保持。.locals仍15，其余方法/字段保持，原五Java/九生成类未变。独立候选审阅已完成null/空/非空九组合静态推导及单类组装/回读，见[G05审阅](../../specs/enhancement-roadmap/evidence/g05-independent-review.json)。这不等于修好了其他几何问题或验证了真实画面。

独立验收见[归档摘要](../../specs/enhancement-roadmap/evidence/g05-v206-independent.json)：相对V2.0.5仅一个宿主方法变化，其他11114类语义保持；全部九生成类及采集、图标、旧日志保持，非DEX非签名载荷变化0。主线规范轴0项、规格轴0项增量问题，独立定点/成品验收未确认增量未决项。该结论只关闭G05发行阻塞，其他几何与Unity合同继续待定。

## 首次上车与回收准备

1. 驻车按既有增强流程导入本次AEP，核对build-id与挂载摘要。本轮未执行装车。
2. 车况第二页找可见“采集/关闭”，点击后先等待；近期有效输入、配对输出及成功写入才显示进行中。长按可看原因及计数。
3. 先检查实际新JSONL样本、时间推进及输入/输出字段；只有health记录不算短样本合格，valid=true也不证明几何或画面正确。
4. 关闭并等停止完成，确认本通道不再增长；分别核对开启重启恢复和主动关闭后重启仍关。保存失败提示不能忽略。
5. 短样本合格后自然用车积累，行驶中不操作。回收所有卷并保留原文件名，以日期和包版本另建归档目录。

| 文件/目录 | 用途 |
| --- | --- |
| `Download/zq-log/Mutwindown/nav-collection/navcollect-*.jsonl` | 主分析数据：白名单输入、输出、状态、质量及健康行；取全部卷 |
| `Download/zq-log/Mutwindown/mutwindown-*.log` | F10辅助门控/开关/异常诊断 |
| `Download/zq-log/Mutwindown/sr_full_log_*.txt` | 原F1通道，只有独立开启后才存在；新增采集不自动开启F1 |

容量5×10MB，峰值约49分钟；3天只是追加时年龄上限，不保证保存三天。需要分批回收，不自动上传。开关、落盘和字段完整契约继续见[采集首版说明](collection-package.md)。装车使用本页1327新包；1119、1223旧包的G05限制保留，1034更早候选已撤销。

## 未验证范围

本轮没有ADB、安装、真实采集启用、广播、重启、车辆动作或上传。ART/画面、实际停止与持久化、磁盘故障和长期I/O性能待验收。源时钟单位、坐标/分段/失效策略、其他几何缺陷、Unity异步消费及真实LCC蓝线/光圈与NNP共存继续未解决；发送返回与valid不能代替显示证据。歌词与完整动态UI未混入本包。
