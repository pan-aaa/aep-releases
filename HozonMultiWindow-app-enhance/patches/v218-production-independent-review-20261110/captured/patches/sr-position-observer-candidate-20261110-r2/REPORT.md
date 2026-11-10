# SR 位置观察候选 r2：SRPOS-SPEC-001 精确返修

已完成主线接受的 P2 返修与实际静态工具链验证，待独立审查。此候选没有运行应用/设备，没有真实 sr_position 正样本，不能表示 SR 位置或画面恢复。

原候选 seal 为 `34161ba0a45cb61d910d9f30739fdfd2257531bf6f20d4443d9b634ada47c922`。固定 finding 为 `review-inputs/FINDINGS.json`，SHA256 `f9d349bc749ec47769b69099efbd7eda8572fc856f055a813d782f3c2cb9f1b0`；原审查目录只读。`BASELINE.json`、`before/` 和 `diffs/` 保存精确来源、前像与变动。原候选449个payload文件已实际重新验封，25个既有来源在基线审计中均未变化。

原问题是 sample 无条件把四个int参数写入已初始化为缺失的槽。show、动画结束和两个preDraw没有读取Card字段，却传入内部-1占位，导出器便将其作为数值输出；Card无scroller的finished也受影响。r2只修改Java sample一个赋值块，按stage1..3写入已读取Card操作数，finished仅接受实际布尔0/1；stage4..7和terminal的未读槽保持Long.MIN_VALUE。页码/override的真实有符号-1原样保留，不新增宿主参数或改变参数宽度。具体入口及Throwable边界见 `ENTRYPOINT-AUDIT.md`。

全部5宿主、8guard helper、7个原方法接线，原writer、新旧离线脚本和严格reader逐字节未变。SCHEMA/READING增加阶段可用性约定，header、stride和MIN_VALUE→null映射不变。旧r1候选的占位含义须按来源识别，不能靠全局把-1转null来追补。

本轮实际执行原固定JDK/SDK与D8，编译13个生成类，和5个宿主组合为18类；组合汇编、SHA1/Adler32、两轮反汇编再汇编与稳定回读均通过，宿主stub未进入目标DEX。`build-r1/COMMANDS.json`、`TOOLS.json`、`RESULT.json` 保存实参、工具摘要与结果。完整组合静态检查164方法/1237invoke，无错误及未解析成员。基线审计另按选定修改范围检查86方法/649invoke；这两个计数范围不同。

`R2-DELTA.json` 显示9个候选文件中仅观察Java源码变化。生成物3文件变化，其中Data/Window只有行号元数据变化；忽略行号后只有sample方法体变化。58个Android调用集合与原候选相同；本轮实际javap输出与固定原SDK声明逐字节相同，53调用由真实SDK解析、5调用由固定OEM CarPropertyValue宿主ABI覆盖，已保留SDK缺此宿主类的真实stderr。没有新增平台调用或隐藏API权限结论。

`R2-VERIFICATION.json` 为原174项审计加本轮542项来源/前像/编码/合同/CLI检查，其中包含原449文件验封。它们是静态和来源检查，不是单测或运行时数据流试验。`CLI-COMMANDS.json` 保存9条实际CLI的预期退出码核对，使用既有6008字节旧现场日志（SHA256 `9f6a83407e9c2c2146ba6d4958f961e579f005d4de0c20d300fb4daa8b357605`）；新旧工具均产生0条有效观察。没有制造sr_position记录；不能据此宣称正常接收/序列化分支已动态复现。旧sr_display仍为8KiB行限，新position仍为36KiB物理行限。

只读复查：

```powershell
& 'E:/WorkBuddy/resources/vendor/python/python.exe' -X utf8 -B 'E:/muwindown/HozonMultiWindow-app-enhance/patches/sr-position-observer-candidate-20261110-r2/finalize.py' audit
```

新目录仅用于本次返修。未改生产、V217、metadata、原候选或原失败审查；没有设备/网络/Git/完整包/新聊天/代理/单元测试。接收后仍需主线独审；未来合入按 `INTEGRATION.json` 对当时源码核对并由主线掌管完整构建。
