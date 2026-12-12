# 多窗口增强维护工程

当前唯一维护工程：`E:/muwindown/HozonMultiWindow-app-enhance`。

2026-12-12整理后的实际入口见工作区[当前构建与唯一资料](../docs/出包归集与暂存.md#2026-12-12-当前构建与唯一资料)。`metadata/local-tools.json`负责构建工具；`metadata/package-lifecycle.json`负责归集解释器、账适配器与暂存。三份原账适配器已迁到`../发码中心/程序/`，旧`.work/package-operations-workbook-20261125`仅留同一文件的兼容硬链接及必要历史事务，不是第二维护源。构建目录按有效receipt复用，不每包每次复制整工程。

## 从哪里开始修改

| 目录 | 内容 | 维护方式 |
| --- | --- | --- |
| [src/music/java](src/music/java) | 45 份音乐增强 Java：切源、跟随、歌词等 | 修改 Java 后由原生成器生成 smali |
| [src/sr/java](src/sr/java) | 4 份 SR 相关增强及诊断 Java | 修改 Java 后由原生成器生成 smali |
| [src/common/java](src/common/java) | 2 份公共日志与存储 Java | 修改 Java 后由原日志生成器生成 smali |
| [src/collection/java](src/collection/java) | 5 份内部采集、属性观察与滚动存储 Java | 内部研究功能，按包范围选择 |
| [target/decoded](target/decoded) | 原车应用宿主 smali、资源、增强接线及生成类 | 宿主按方法维护；生成类回到 Java 修改，不直接改生成结果 |

完整实现由 **src 的作者 Java + target/decoded 的宿主及资源修改** 共同组成。模块目录表示维护归属；实际包型由 metadata/profiles 的精确选源与宿主变换定义，公共行为和 SR 展示也有接线留在宿主中。

## 工具、成品和历史材料

| 目录 | 作用 |
| --- | --- |
| [scripts](scripts)、[metadata](metadata)、[.tools](.tools) | 唯一维护工具、源码布局、功能配置、发行计划及运行库；继续使用原生成/构建/验包入口 |
| [out](out) | 本维护工程验收后的最终 APK、AEP 和记录；隔离验证根的 out 是该次验证输出，接收状态须看对应记录 |
| [input](input)、reference、.local | 原始输入、参考资料及受限签名/授权资料；不能按缓存清理或对外上传 |
| [patches](patches) | 历史候选、前像、研究与少量仍被配置使用的宿主模板/ABI；不是日常 Java 源码入口，不能整体删除 |
| [.work](.work) | 构建/生成/验包临时目录、历史隔离工程和诊断；部分生成报告及 framework 仍有消费者，按精确清单清理 |

统一包型工具已于2026-11-26安装接收，配置在 [metadata/profiles](metadata/profiles)，使用说明见 [docs/package-profiles.md](docs/package-profiles.md)。同一维护工程选择 `full`（完整增强＋采集）、`sr` 或 `music`，继续使用原生成、构建、验包入口。音乐稳定增强 ID 已确定为 `com.hozonauto.multiwindow.music-enhancement`；SR沿用已接收的本地实包和统一流程验证；音乐与完整包于2026-11-26分别完成新输入的完整构建、同成品验包与独审接收。详见 [三包本地验证](docs/three-profile-local-validation.md)。

`E:/muwindown/.work/workspace-sr-first-validation-20261125` 是已完成的 SR 流程验证，不是另一份维护工程。候选与旧隔离副本转为查询/回退材料，不从其中继续日常修改。音乐恢复候选仍暂停，未合入本轮整理。

当前源码布局发行计划为 `reviewed=false`；不能把旧版接收记录当成整理后新版本的发行批准。包型、身份与车端验证分别记录，缺少实车证据时保持 `runtimeVerified=false`。

详细路径说明：[docs/source-layout.md](docs/source-layout.md)。操作约定：[docs/agent-operating-memory.md](docs/agent-operating-memory.md)。

## 快速增量出包

小改动和重复验收遵循工作区根目录的[快速增量出包规范](../docs/快速增量出包规范.md)。先用 `scripts/fast_path_preflight.py --manifest <本批manifest.json>` 做只读阶段判定；它不会构建、签名、归集、写台账/CURRENT 或删除缓存。只有冻结输入、工具 pins、阶段 receipt 和输出引用均一致时，才可从最早失效阶段继续；最终签名 APK、AEP 和独立验证仍必须执行。
