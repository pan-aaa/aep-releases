# OEM诊断 r3 独立最小复审

结论：**可集成，P1=0，P2=0，OEM-DIAG-03关闭**。本结论适用于ROOT-PINS固定的r3诊断候选，交root唯一集成；跨应用切源业务仍open，不能将诊断修正当作切源修复。

固定候选：`E:/muwindown/HozonMultiWindow-app-enhance/patches/cross-app-oem-package-diagnostics-r3-20261113`。完整r2独审已关闭的01/02/04/05不重复泛审，依赖字节不变和生成类保值核验保持结论。此次只审03、新严格门槛、回归/范围，以及全候选组合生成绑定。

## Standards（规范）

成文违规0、坏味道判断0，P1=0/P2=0。两个hunk仅新增六private static偏移helper及worker membership前置门槛，没有新增业务调用或偏好写入；刻意无构造分配的偏移实现不机械标记Primitive Obsession。未见违反仓库诊断/业务区分和静态证据边界。规范通过本身不代表语义或运行验证。

## Spec（规格）

遗漏0、范围蔓延0、误实现0，P1=0/P2=0，原03可关闭。严格门槛要求顶层数组及完整EOF，四种空白、ASCII数字和标准数字语法、双引号与合法转义、原始控制字符、对象/数组分隔均已静态追索。仅在进入新容器前检查祖先容器数>=16：根为第1层，第16层标量可读，第17层空容器也被拒绝。长度32768个UTF16代码单元，每容器128项，边界与SCHEMA一致。

门槛在原membership malformed try内、JSONArray之前；失败、异常和超预算保持state=2/member=-1。完整语法、平台取值和全成员检查均成功才state=3，已知非空查询才赋0/1。没有增加对象键唯一性、未使用业务字段或身份授权合同，v2字段与exporter字节不变。

主审独立控制流证明见[PARSER-REVIEW.md](E:/muwindown/HozonMultiWindow-app-enhance/patches/cross-app-oem-package-diagnostics-r3-review-20261113/PARSER-REVIEW.md)，两轴原报告见[AXES.json](E:/muwindown/HozonMultiWindow-app-enhance/patches/cross-app-oem-package-diagnostics-r3-review-20261113/AXES.json)。没有执行解析样例、单测或模拟。

## 组合证据与真实生成绑定

主审自写只读审计最终真实exit0，完成chunk=`1a5692`。6顶层pins、完整1245载荷/21,252,893B的集合及全部SHA一致；188项输入、45生产Java前像、46候选与实际编译源匹配。两步精确r3替换可逐步SHA核回r2，其余45源字节相同；组合逆替换恢复全部45份V223既有源码。

205实际生成类相对r2仅OemPackageDiagnostics变化，204类规范化不变；新增六helper，已有诊断方法仅membership变化。每个新helper声明private static，源码无new/子串/集合/AST构造，生成方法未含new-instance/new-array/filled-new-array操作码。相对真实签名V223仍4改、8新、193不变，205类严格回读一致。

10个既有类方法变化及17份V223前后副本逐原始字节匹配；另7个增量方法（六新增和membership）及8份r2前后副本也逐原始字节匹配，最终25份联合集合严格对账。不是把作者closure声明当独审通过。

实际宿主11,303定义、SDK6,270，最终ABI errors=0、unresolved=0。一次既有generation及一次validation均exit0/stderr0B，18实际子命令记录全部0，并与命令argv/阶段及真实输出绑定。本审只读核这些既有记录，没有重新执行作者脚本或Java。

生成report SHA：`0c2ecc301ae39c98232c800842aada8345fb4aab4b118d8c14abc9c5bb6d11af`。验证report SHA：`e4a625e18c9df2a18a771f70d8769bdb2c075f556575ddcd66877e85c3cdd530`。生成DEX：`f10574ea93e3f67593567ced5885618b79b093a4f0e523437f90a0a2ea762a31`。隔离组装宿主DEX：`287369c32c7abd8399cee0825d6c9e088077b3f0d7837a3ecd6c1f19a04e935f`。实际V223 APK：`9352c2815f85b91486dd1335511227e11c1056df12e31eeb6ac457d79f9f0481`，其三DEX与真实回读前像相同。

旧r1的2272载荷、旧r2的1584载荷及r2独审12载荷仍保持全部原SHA，未改任何旧封存。API28官方两源码与上一独审保存原字节一致。

## 失败记录与验证边界

作者接收阶段曾在seal尚未完成、MANIFEST尚不存在时提前运行check，实际exit1；随后seal真实exit0后顺序check0，没有重封候选。这是作者执行次序失误，不是候选或生成工具链缺陷。原RECEIPT及最终stdout/stderr已按核定SHA只读复制到author-reception保存。

本审首轮把17份组合副本直接与作者25份组合加增量联合集合比较，实际exit1。已修审计为分别重建17+8、再严格核25全集，第二次真实exit0。原失败及精确修正见[AUDIT-ATTEMPTS.json](E:/muwindown/HozonMultiWindow-app-enhance/patches/cross-app-oem-package-diagnostics-r3-review-20261113/AUDIT-ATTEMPTS.json)；未放宽原字节比较，也未修改候选。

旧真实日志1625条与新tag无关，新tag真实正样本0。反射权限、运行成本和可信OEM/session关联尚未证明，authority仍-1。本审没有单测、模拟、完整包或设备动作，没有生产/Git/候选写入。集成应匹配固定前像并走原发行验证链；本报告不代替发行包或实车验收。

完整可机读结论：[RESULT.json](E:/muwindown/HozonMultiWindow-app-enhance/patches/cross-app-oem-package-diagnostics-r3-review-20261113/RESULT.json)；独立核验：[EVIDENCE-AUDIT.json](E:/muwindown/HozonMultiWindow-app-enhance/patches/cross-app-oem-package-diagnostics-r3-review-20261113/EVIDENCE-AUDIT.json)。

规范轴0项、规格轴0项，各轴无P1/P2；主审0项，03关闭。
