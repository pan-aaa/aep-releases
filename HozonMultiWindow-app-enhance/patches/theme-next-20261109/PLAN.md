# V2.0.12 歌词主题色快速修复

用户实车反馈歌词未跟随主题，并明确要求当前高亮句复用歌名色，其余歌词复用歌手色，先修复再快速出包。

当前歌名和歌手为 HzTextView；XML 对应 primary/secondary 色，HzTextView.onSkinUpdate 通过 setTextColor 更新。增强 SmallLyricView 将资源色缓存为 Paint，仅构造、挂载、configuration 时更新，未关联原厂取色链。

精确修改两份 Java：SmallLyricView 接收两个已解析的文字色，仅变化时设置画笔并 invalidate；LyricHost 在创建 overlay 后及现有 onPreDraw 中、render 前，读取 title/subtitle.getCurrentTextColor。当前句用前者，其余句用后者，不叠加透明度。保留构造器签名、布局、字号、播放计时与切源边界，不加轮询或宿主补丁。

主线保留旧 media-next 审批及所有证据，新 RECEPTION 绑定旧批准输入，标记旧审批被此次修复取代。重新生成完整94类并做原有SDK/OEM ABI、隔离汇编、累计122路径精确发行合同检查，独立复核后重新审批、提交、冻结，由原出包会话唯一一次完整出包。

不新增或运行单元测试。最终签名APK/AEP检查不能代替实车；日夜/主题切换、暂停、大小卡和原厂/外部音源像素效果仍需该最终包上车验证。保持原厂SO、作者/增强身份、VIN模式与兼容条件，不安装或远端发布。
