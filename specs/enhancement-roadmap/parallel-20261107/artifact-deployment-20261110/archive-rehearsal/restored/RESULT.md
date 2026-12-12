# 制品存储与车机更新路线调研

2026-11-09，Asia/Shanghai。研究结论与实施提案，**未创建账号/桶/仓库、上传、发布或改造更新器**。当前已验证发行基线V2.0.11的AEP为207,211,688字节，约197.61MiB；本地成品、收据和公开协议7项摘要在本次重核一致，见[输入复核](LOCAL-INPUTS-RECHECK.json)。生产另有主线正在接收汽水等修复，不把本报告作为新包发布记录。

## 建议

默认采用**国内地域OSS或COS的标准存储，固定版本AEP对象、HTTPS下载和独立更新目录**。如已有其中一家的可用账号与管理流程，优先沿用，避免为此同时开两套服务。GitHub Releases可作备用制品来源；Gitee继续承载代码和发行说明，普通发行附件不作为当前AEP的主要存储位置。这是根据已知文件大小和接口能力作出的方案判断，车机线路、账户价格和应用中心接入尚未实测。

## 平台对比

| 选项 | 已核实的官方事实 | 当前约198MiB AEP | 用途与限制 |
| --- | --- | --- | --- |
| Gitee发行附件 | 普通单附件100M；GVP200M；普通仓库附件总计1G，推荐/GVP另有额度，仓库附件与发行附件共同统计[S1] | 普通100M限制无法容纳 | 保留说明/链接；未确认本仓库是GVP，不把200M单位或特殊额度当作已获资格，不拆AEP绕过正常导入流程 |
| GitHub Releases | 单发行最多1000附件，单文件须小于2GiB，文档未规定单发行总大小或带宽总量上限[S2] | 大小满足 | 可选备份；这不是中国车机可达性、速率或服务承诺。下载API需处理200直传及302跳转[S3] |
| 阿里云OSS | PutObject单次最大5GB，同名默认覆盖；有禁止覆盖参数，版本控制开启/暂停时该参数不能直接作为同名覆盖保护[S4]；GetObject支持Range部分读取[S5] | 大小满足 | 主分发候选；标准存储适合随时下载。固定内容键避免同名更新；不假定S3的条件写语义可以原样搬用 |
| 腾讯云COS | GetObject支持单一字节Range及206/Content-Range[S6]；SDK支持预签名下载，临时密钥和URL任一先到期即失效[S7] | 当前尺寸适合作为对象设计；本次未作上传验证 | 主分发等价候选；私有URL续签和Range恢复须在目标客户端实测，不能把SDK示例当成现有车机已支持 |

没有依据把国内对象存储描述为“实测更快”，也没有用Git仓库单文件/LFS限制替代发行附件限制。未核验特殊企业套餐、Gitee扩容方案或GitHub私有仓库下载令牌的具体账户权限。

## 费用：参数模型与官方上下文

OSS公开中国内地标准本地冗余表列存储0.12元/GB/月，外网流出闲时0.25、忙时0.50元/GB；标准GET行列每月每地域前2000万次免费，超出部分0.01元/万次[S8]。是否适用于实际账号、同地域其他用量及未来价格，购买前仍须确认。OSS流量与请求是不同计费项，CDN回源也有单独计费语义[S9、S10]。

COS官方广州算例使用0.118元/GB/月和0.01元/万次请求；流量算例中有0.5元/GB。它们是官方文档中的示例上下文，不能冒充当前所选地域账户报价。流量文档明确使用1024换算；实际总额另受存储类型、地域、回源和加速影响[S11—S13]。

下表为了便于量级判断，统一假定保留20个当前大小版本、外网单价0.50、存储单价0.12、无请求免费额时0.01/万次，并假定1000台设备每天检查4次、30天。下载量指完整下载次数，不是用户数。**这是单价参数算例，未购买套餐或查询账户账单。**

| 月完整下载次数 | 1024³字节为一计费单位：不计请求免费额 | 若这批请求落在适用免费额内 | 10⁹字节单位敏感性：不计请求免费额 |
| ---: | ---: | ---: | ---: |
| 100 | 10.23元 | 10.11元 | 10.98元 |
| 1000 | 97.07元 | 96.95元 | 104.22元 |
| 10000 | 965.50元 | 965.37元 | 1036.69元 |

公式：存储费=平均保留字节数÷计费单位×存储单价；流量费=实际发送字节数÷计费单位×下载单价；请求费=可计费请求次数÷10000×请求单价。当前包大小下，下载流量比20版存储费用更影响模型。重试、失败传输、索引/manifest响应字节、HEAD/上传、版本控制旧对象、URL签发服务、域名及CDN等均未计入，不能把表当最终上限。详见[校正后的费用模型](COST-MODEL-VERIFIED.json)；旧COST-MODEL.json只是核价前的假设记录，保留而不当作现价。

## 更新目录与认证提案

当前`metadata/aep.json`是schemaVersion2的打包元数据，`.aep.json`是构建核验收据；**未证明任一就是车端更新feed**。本地AEP2协议已有包头/作者签名、增强身份、兼容与载荷校验；structure检查与完整载荷检查范围不同，不能因为下载SHA256相同就跳过正式导入器。普通更新保持原作者公钥、enhancementId和VIN激活模式；私钥及激活码不参与分发。这些结论来自[本地绑定资料](LOCAL-INPUTS.json)中的现有协议与操作文档，不需要读取凭据。

建议的后续更新目录合同如下；它是**新能力提案**，接现有应用中心前必须先确认并复用其真实schemaVersion2索引和API，不能直接替换：

| 字段/规则 | 作用 |
| --- | --- |
| feedSchemaVersion、channel、catalogSequence | 明确目录协议、正式/预览渠道与递增目录代次，不能拿显示版本字符串作排序依据 |
| enhancementId、authorKeyFingerprint、package、target/compatibility、hostMinVersionCode | 与实际AEP头及当前加载器逐项核对；身份改变不能被当成普通更新 |
| releaseId、展示版本、publishedAt、AEP字节数、AEP SHA256、header SHA256、APK SHA256、activationMode | 区分AEP下载文件与内含APK摘要，完整核对一次正式发行的配套资料 |
| 不可变objectKey及镜像候选 | 目录保存稳定对象身份；临时下载URL在请求时签发，不能写一个即将过期的URL充当永久发行索引 |
| 目录签名和可信keyId | 对完整原始UTF-8 payload字节签名，使用独立协议域；签名与payload放在同一个有界信封对象，验签后严格解析并拒绝重复字段/超界输入。目录签名不等于AEP签名，算法/可信公钥预置须在真实loader审查验证 |
| 持久化最高已接受catalogSequence | 拒绝被替换为历史旧目录；授权回退通过**新的更高目录代次**指向已保留旧包，同时明确回退原因。是否允许加载器降级必须走真实导入合同 |

初期客户端建议仅提示可更新并支持明确发起的下载/导入，安装、挂载和重启仍沿现有授权流程。先取回AEP到临时文件，流式计算字节数与SHA256，完成后再交现有加载器验签/兼容/激活检查；失败保留当前可用增强。不将新签名算法、静默安装或后台自动重启写成现有功能。

## 私有桶、URL和断点续传

发布身份在服务器/作者端保留最小写权限，车端不保存OSS/COS长期密钥、GitHub管理令牌或发布凭据。私有桶方案由已鉴权服务为**指定对象的GET**签发短期URL；目录列出稳定objectKey，服务拒绝客户端任意路径。OSS和COS的官方授权资料均说明签名URL机制，COS明确临时凭据寿命会限制URL有效期[S7、S14]。该签发服务及客户端认证尚未实现，不能把私有桶配置当成无需服务的免费功能。

续传提案：临时文件记录对象键/发行ID/期望总长/摘要和已完成偏移，凭同一不可变对象重新申请URL；请求单Range，核对206及Content-Range，不把返回200的全量响应直接追加。最终仍校验完整AEP。URL或临时凭据过期可在有限次数内续签并恢复；服务可能签入请求头，Range、Host等签入策略必须客户端一致。签名URL的查询串不记入音乐/公共诊断或公开索引。不承诺一次连接可跨过期无限下载，也不以外链防盗链代替下载鉴权。

## 发布、切换与回滚顺序

1. 沿主工程唯一完整发行入口拿到同一build的最终签名APK、发行记录、AEP与核验收据，重新核对大小、摘要与导入合同。只把获准分发的AEP及公开索引资料加入发布集合，不上传作者私钥/激活码/明文APK。
2. 使用固定不可变键，例如`releases/<releaseId>/<aep-sha256>.aep`；单发布者先上传包与按内容摘要命名的manifest。断点上传或中断不得切换正式目录。
3. 从最终下载路径完整取回包校验摘要、长度和AEP检查，验证manifest引用对象都能取得；首次验收必须覆盖车机实际网络及私有URL流程。
4. 完成后才以一次完整写入切换已签名目录对象。payload和签名同对象，客户端若遇半份/错误响应验签失败并继续保留旧目录；不把多对象写入当成数据库事务。初期仅一个发布者；若需多写者，应先选定并验证后端锁/条件更新合同，禁止假设跨云If-Match写入行为相同。
5. 清缓存/TTL只影响更新可见性，不得使客户端接受未验签数据；并发或暂时404按有界退避继续旧版本。正式渠道指针切换与不可变包保留分开管理。
6. 回退发布一个更高catalogSequence，明确指向保留的上一已验证AEP及其原摘要；加载器若禁止降级，则只能走已支持的撤回/恢复流程。保留V211与最近至少两份已验证包，清理任务只能回收已无渠道/回退引用的版本，并单独确认保留期。

这里的“原子发布”是**客户端不会接受缺包或不完整目录**的协议目标，不宣称所有云API具备跨对象事务或已经做过故障注入验证。上述流程本次没有执行。

## 落实顺序与未验证项

- 第一阶段：确定现有云账号/地域、实际控制台报价及桶访问策略；只读确认应用中心真实索引格式、客户端鉴权和导入接口，记录是否已有签名及降级策略。
- 第二阶段：单发布者制作清单、上传与完整回读流程；实现独立目录验签与下载器的有界失败恢复，使用专用测试渠道验证。尚未编写或执行这些生产功能。
- 第三阶段：在获授权的驻车条件下验证AEP实际下载、Range/续签、错摘要/过期URL/断网、低空间、重启恢复、旧目录/回退及兼容/激活拒绝。只通过离线结构检查不能记为导入或挂载成功。
- 第四阶段：根据真实下载量再评估CDN/EdgeOne、流量包、镜像及生命周期，不先承诺“永久免费”“国内一定可用”或具体车机速度。

当前未知：账号套餐/额度与控制台税费、国内车机DNS/TLS/运营商链路、现有加载器是否支持下载和续传/目录签名、远端回退合同。没有访问私有云控制台、创建远端资源、上传、改生产、发消息或操作车辆。本调研不阻塞正在主线合并的汽水/网易诊断统一包，也不因报告完成重出包。

## 一手来源与证据质量

2026-11-09直接读取官方公开页面，HTTP状态/最终URL/响应SHA256/少量命中片段保存在`OFFICIAL-SOURCE-RECEIPTS*.json`，15项可用来源汇总见[SOURCES.json](SOURCES.json)。初期检索工具没有返回可用句柄，早期聊天中的不透明引用句柄不作为本报告证据。Gitee未知路径404、阿里云两份HTTP200实际404页、COS初次gzip未解码及受限跳转均单列排除；**页面HTTP200不等于核实成功**。没有按失败页面推断产品不支持。

- S1 Gitee：[创建发行版](https://help.gitee.com/repository/release/create)，receipt02/gitee-release-create。
- S2 GitHub：[About releases](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases)，receipt01/github-releases。
- S3 GitHub：[Release assets REST API](https://docs.github.com/en/rest/releases/assets?apiVersion=2022-11-28)，receipt01/github-assets。
- S4 OSS：[PutObject](https://help.aliyun.com/zh/oss/developer-reference/putobject)，receipt01与05/oss-conditional-write。
- S5 OSS：[GetObject](https://help.aliyun.com/zh/oss/developer-reference/getobject)，receipt01/oss-getobject。
- S6 COS：[GET Object](https://cloud.tencent.com/document/product/436/7753)，receipt03/cos-getobject-decoded。
- S7 COS：[生成预签名URL](https://cloud.tencent.com/document/product/436/35153)，receipt04与05/cos-presign-validity。
- S8 OSS：[公开定价表](https://www.aliyun.com/price/detail/oss)，receipt03/oss-pricing-details、05/oss-get-request-price及[表格上下文](OSS-PRICE-CONTEXT.json)。
- S9 OSS：[流量费用](https://help.aliyun.com/zh/oss/traffic-fees)，receipt01/oss-traffic。
- S10 OSS：[请求费用](https://help.aliyun.com/zh/oss/api-operation-calling-fees)，receipt01/oss-requests。
- S11 COS：[存储容量费用](https://cloud.tencent.com/document/product/436/53482)，receipt03/cos-pricing-decoded。
- S12 COS：[流量费用](https://cloud.tencent.com/document/product/436/53863)，receipt04与05/cos-egress-price。
- S13 COS：[请求费用](https://cloud.tencent.com/document/product/436/53861)，receipt04/cos-requests。
- S14 OSS：[iOS SDK授权访问](https://help.aliyun.com/zh/oss/developer-reference/authorize-access-4)，receipt04与05/oss-presign-validity-verified；仅用于授权概念，不作Android/Python实现证据。
