# V224 上车后最短取证与修复分支

当前车1为V223，同一音源状态/歌词跟随已有用户正反馈，独立网易与吒友之间自动切源仍失败。V224 build190655486仅补诊断；旧研究关于V223尚未构建/装车的文字是历史状态。本说明由root据已接收SCHEMA和实际exporter整理，不冒充原作者交付。没有其他已过审待融合功能：吒友循环/收藏已在V223，无须重复加入。

## 收集

新包完成最终接收后，按本次实际驻车授权部署。用户自然从吒友切到独立网易、再切回时记录大致时间；不要额外点卡片来掩盖恢复故障。主线只读回收该窗口完整F10受管卷，保留原文件SHA与文件顺序；保留music_route和music_oem_package同窗。设备写入和应用操作不由本说明自动授权。原始日志仅本地受限保存，不公开曲名/歌词/账号/VIN。

本地对真实日志运行现有scripts/export_oem_package.py，传明确文件列表和不存在的--output路径；最多16输入/40MB/200000行/4096B单行/4096结果。partial、rejected、suppressed、coalesced、dropped必须一同检查，不能剪去无关长行后宣称原日志无损通过。music_route沿原导出入口另读，不伪造事件样本。

## 同窗关联

1. music_oem_package的pid+seq仅关联同进程music_route；kind=0只证source通知，kind=1才可能带metadata。source不是应用映射。
2. field_state=9才把pkg当已读取包；其余unknown不得凭OEM名称补齐。event_ms/main_ms/worker_ms是不同采样时刻；代次captured_selection/connection、selection/connection及stamp_same必须逐项看。
3. candidate只是最后非null Sample快照，close不会清空它；candidate_ms、delta_ms、candidate_origin、candidate_selection/connection、candidate_stamp_same决定能否与该事件对应。delta允许为负，无既定新鲜度阈值；旧快照的playing=1不证明当前仍唯一播放。
4. oem_member、app_member、catalog是Main读取的实际目录；stored_*是worker稍后读取的持久键，两者不是同一事务。state=3才可判member=0/1；缺键/无效/超预算为未知。OEM网易存在不能代替独立网易条目存在，也不能自动加入用户移除的音源。
5. PM与Sample包相等且双方字段均已知时才解释uid_equal/updated_equal/installed_equal；caller_uid不是认证源端身份。签名可读与匹配分开看。authority固定-1，诊断不授予OEM↔app映射权威。

## 后续修复决策

- 通知存在且route被既有门槛拒绝：结合实际目录、选中身份与同窗播放候选定位具体门槛，再设计最小修复；不能直接放宽所有外部选择保护。
- 已进入提交而卡片仍无变化：追selection/connection、snapshot/cache/Holder和UI交接，不归因播放器未安装。
- 目录有OEM项但无独立app项：先厘清实际列表合同与用户选择，不做强映射/自动补回。
- pkg不可读、快照过旧、代次不一致或日志丢行：明确缺口，不判断唯一根因；只补对应证据。

关闭条件是自然复现日志能定位根因，获审修复进入新成品，并实车验证双向切源、同源持续监听、清理重开、暂停保词及SR无回退。静态编译或新tag出现均不足以关闭跨应用故障。
