# V220之后的卡片持续观察修复调度

## 已交付基线

V2.0.20（1112-1100）已完成离线APK/AEP检查并接收，未装车。用户更新对比继续固定1109-1433（V2.0.14），见`media-v220-v214-comparison.md`。已交付三修不重复实施，新方案不追写旧包或旧冻结。

## 本轮唯一分工

| 任务 | 原会话 | 当前实际状态 | 下一接收条件 |
|---|---|---|---|
| 卡片detach后持续观察、被动交还、初始化副作用和旧holder隔离 | ff85 | 设计已封存；主线复验通过；已授权新独占候选，不写生产 | 解决独审阻碍，交候选、前像、诊断与实际SDK/ABI/严格汇编回读证据 |
| 上述设计和随后固定候选独审 | 53de | 已收到固定SEAL/MANIFEST，正式复核中 | 给出实施前阻碍/最小修订；候选另按固定输入审查 |
| 吒友公开metadata及通知歌词链研究 | b023 | 独占静态索引扫描中；无可合入实现 | 闭合公开平台链、身份/时间/开关恢复和公开能力边界；不阻塞紧急包 |
| 生产应用、累计验证、提交、冻结、成品接收 | 主线 | 等待候选和独审；无新生产改动 | 精确应用、统一生成、必要门禁和新冻结后交唯一builder |
| 完整APK/AEP | b023 | V220已完成；下一包未启动 | 仅在主线交新冻结后执行唯一入口 |

没有新增会话。b023确认没有新的真实用户消息改变分工；压缩接续误读旧截图导致的只读切源复查已经纠正，原研究继续，未发生生产/设备/冻结写入。

## 设计接收

目录：`patches/selected-observation-lifecycle-followup-20261112/`。

- SEAL：`9faa1ca4a9db603133e7fbbb1164fdf9fdb56722e885e100e3405ddff5ed4e88`。
- MANIFEST：`47e05ef029828957267e76e3df851a84af32ccd64cbc5019f082ea37680aefbc`。
- REPORT：`70ebc5db694759b40adc29cc1985474e18460c12d68cdc05fee375fc8640898e`。
- 主线实际`verify_delivery.py --verify`退出0：86载荷、61输入快照、49调用方文件、518调用点、13生命周期接线、362方法。唯一地图状态文档漂移有原/新快照和差异说明，生产调用方无漂移。
- 首次遗漏`--verify`参数的调用在参数读取处退出1，没有写文件；补正确参数后只读复验通过。

explicit、automatic、restored三类当前选择都有持续观察责任，发布资格仍按原各自门槛。无卡片时不以10/30秒超时放弃责任，沿当前Activity租约和有界兜底运行；不启动/暂停/控制播放器，不以宽松匹配或保留旧词替代身份证明。专用有界本地诊断和离线兼容必须同批交付。

## 实施前阻碍（独审预报，正式封存待交）

1. 旧holder的后置render/select/click拒绝不足：helper的soundItemSelect/setCurrentSource先执行beforeSelect；构造中的helper.init、setMediaHolder和McLyricEngine.bind也早于SourceRuntime.bind。原作者须补副作用前的捕获租约与最早入口校验，不能只读取singleton当时的root。
2. automatic/restored的已验证暂停token不能直接交给空的新follower：原boundToken/watch已在close中清空。须有当前Proof约束的被动seed/reconcile与完整重校验，失败继续由owner等待，不升级explicit、不发播放命令。
3. 新增v5阶段时，旧v2解析的开放尾切片必须固定在36..40，防止跨schema误接收。

正式复核位于`patches/selected-observation-lifecycle-design-review-20261112/phase-01/`，REVIEW摘要`b0fa20ebd118d87d0a71bf30da2f7afa145df4e1db0b0c514d07a8b0dfe07c32`，MANIFEST摘要`276dba3e31cc128810cff272d7afb405ce9602bc100523ce7d99f972ccfe5f9e`，SEAL摘要`b25715045a811198e10e3b5512e64c3254fce1e79236e8f4eefcfeb3fc348e73`。主线实际重算四个外部固定摘要及15载荷均通过（退出0）。B1/B2是两项聚合阻碍，日志K1作为同批接收门禁。

以上已投递原作者的新独占候选，不修改旧封存。作者已返回新方法合同，原独审正在增量复核；主线另要求证明观察器detach注销后正确重注册、拒绝构造保留的本地初始化没有共享副作用、setCurrentSource禁入不误伤合法调用方，以及被动seed不能借read(true)触发recoverSelected。均为静态设计阻碍，不冒充实车复现。

## 车1只读日志基线

12:07（Asia/Shanghai）实际ADB列表确认车1在线；只读取现有文件，没有安装、重启或更改播放。快照保留于`.work/car1-music-readonly-20261112T1203/`（目录标签不是采样时刻，准确时刻以capture.json为准）。公共两tag快照179151 bytes，另回收事件252713 bytes、健康272933 bytes；合并导出退出0，560条music_diag、732条music_follow、旧解析拒收0。health需其专用导出器解读，不能因通用导出器返回0就声称已经解析健康记录。

当前进程10370的留存健康末条为11:39:46，选中吒友，metadata=1、playback=0、document=0、rows=0；留存follow均为NO_PLAYING，不能由此认定正在播放时仍不跟随或复现了用户此前故障。事件/健康为历史窗口，不验证新持续观察，也不验证未装车V220的新日志。没有要求用户切歌或点击卡片制造样本。

## 尚未证明

新持续观察尚未实施、独审通过、主线合入、完整出包或实车验证。无卡片歌词预取、跨连接整词缓存、无公共授权的Browser-only路线及OEM持续供词不能据此宣称完成。SR沿用户反馈已恢复，根因仍未证明。第三方循环/收藏仍只调研。设备导入和桌面重启须确认当次驻车状态，不能沿用V218的历史驻车答复。
