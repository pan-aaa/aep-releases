# V225 元数据准备脚本候选

2026-11-15，Asia/Shanghai。这里只交付脚本和静态审查材料。当前授权仅覆盖本目录和 `patches/v225-release-freeze-20261115/` 的准备工作。

调度已迁移：新的唯一调度为 `01a1de30-b0e5-7c60-a4f1-314b6aa48cb0`，标题“主线推进与调度接续”。旧主线停止生产/Git写入；后续参数、业务 binding 与发行启动只接受新调度。原唯一 builder `01a1b52c-b023-7ea1-a393-445e36c96569` 不变。迁移前代码封存的完整原字节已保存在 `history/code-before-dispatch-succession-20261115/`；新代码封存包含此历史副本。

用户最新发行条件：除偶发歌词空白外，其余当前已列问题全部处理闭环后，主会话才安排出包。语法检查、Java 编译、回编译或静态审查通过均不能代替业务验收。本候选不声明音源焦点跟随、歌词获取/输出、布局或任何实车问题已修复。

本次没有执行任何候选脚本，包括 `--help`；没有执行 capture、materialize、approve、freeze、check 或 build，没有生产、metadata、Git、旧封存、out 或设备写入。`STATIC-CHECK.json` 只记录语法解析、内存编译、源文件/差异/摘要及范围检查；`CODE-MANIFEST.json`、`CODE-SEAL.json` 只固定本次代码材料。它们不是未来运行阶段的 `PREPARATION-CHECK.json`、`RESULT.json`、`MANIFEST.json`、`SEAL.json` 或发行 `FREEZE.json`。

四个原 V224 脚本分别保留为 `source-originals/<文件名>`，对应精确统一差异为 `<文件名>.diff`。`SOURCE-ORIGINS.json` 固定原件、候选、差异的实际字节数和 SHA。`AST-CHANGES.json`、`AST-EXPLANATION.md` 解释函数和门禁的变化；本次不宣称只改了常量。

`_v225_inputs.py` 是新增的只读参数加载器，与 freeze 目录副本逐字节相同。所有后续阶段必须提供同一份真实主会话参数文件和其实际 SHA。缺失或不符就停止，不使用上一版的 generation、validation、数量或路径代填。

固定项目根目录为 `E:/muwindown/HozonMultiWindow-app-enhance`，固定解释器为 `E:/WorkBuddy/resources/vendor/python/python.exe`，参数为 `-X utf8 -B`，禁止 `-O`。CLI 约定及主会话待提供项见 `ROOT-BINDING-CONTRACT.md`，未来阶段顺序见 `PLAN.md`。文档中的阶段说明不是执行授权。

V225 的相邻发行比较基线是 V224：`multiwindow-05.33.33-20261114-190655486`。车1此前记录的 V223 仅是设备状态，不用作相邻发行基线。累计契约基线继续是 `multiwindow-05.33.33-20261106-185723972`，不调整累计门禁。

未来运行阶段会新增正式证据；这些证据未被本次代码封存冒称已存在。代码清单是当前静态材料的固定快照，未来正式 seal 会另行清点阶段输出。已有任何文件不应覆盖；准备阶段若失败，保留失败现场并由主会话决定下一次独立目录。
