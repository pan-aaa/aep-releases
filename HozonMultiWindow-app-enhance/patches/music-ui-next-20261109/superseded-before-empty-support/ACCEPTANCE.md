# 音乐卡片与实际音源目录增量

用户2026-11-09最新要求覆盖之前强映射方案：原厂仅备注；加入状态按桌面实际iconList，不按已安装或预设“原厂必在”判断；原厂/独立应用均允许增减，明确移除持久化。独立安装包与OEM编号分别展示，不按名称或包名推断同一入口。

工单10：接收历史歌词材料并确定多音源迁移范围。用户11月9日要求：小卡不显示进度条，匹配失败置于歌词框，歌手栏保留歌手；修复10:28新软件漏扫和原厂项误标未加入。

已定位：SourceCard将cardHint拼接到歌手栏；ExternalLyrics缺词时清空浮层；progress未区分大小卡。SourceDiscovery未扫描Media3服务或已有授权的系统会话；byPackage仅QQ/网易映射原厂。

九份Java权威源修改，94功能类受控生成。真实SDK/OEM组合类/方法/调用数量见当前verification.json，ABI错误/未解析均0，隔离汇编退出0。当前输入变化数量以新production-verification.json为准；旧23输入收据已保留在superseded-for-actual-membership，仅作历史。，详见production-verification.json。尚未批准、冻结、完整打包或上车；像素、大小卡切换、原厂/三方切换和myMusic实际加入连接待验。无单元测试。

状态独立于歌词文档，不产生VIEW_DRAW/歌词显示成功事件；旧请求选择失效不显示旧曲目。small progress用宿主可恢复visibility覆盖，大卡切换、销毁/宿主更新恢复；未改seek动作能力。Media3仅用于发现，连接仍走已有同包唯一授权系统会话，未新增权限或Media3客户端依赖。已撤销新增喜马拉雅/bili及旧QQ/网易的包名→原厂强映射；“＋”分别列原厂路由和可发现应用，原厂标签只作备注。SourceDirectory.joined精确读取holder.iconList；OEM_MEMBERS保存明确选择；merge及restoreLegacy不再默认补项。重启虽可能经过OEM initSoundData，随后仍按保存选择过滤。每项均可移除；为避免OEM空列表，移除最后一个实际项时提示先添加另一个，不自动添加替代项。发现不自动添加或自动播放。

汽水/风火轮共享经验匹配机制，但各失败拒绝项不同；风火轮10:19:09 artist_mismatch，10:20:50接受文档，10:21:39及10:24:57 candidate_ambiguous。原始曲名/歌手/候选未写诊断，尚不能认定具体名称差异或源端无歌词。严格源端供词由两个既有会话独占调研，不属于本次UI修复。扩大候选、版本保留的名称归一和消歧均为后续方案，匹配阈值本次未改。

采样两轮已实际完成，有超时明确记录，非无人值守持续监控。原始日志及APK只在.work，接收摘要见specs/enhancement-roadmap/evidence/car1-music-monitor-20261109.json。宿主V212仍为上车版本，本次静态通过不代表已生效。

生命周期旧四输入收据保持历史。本次新累计收据包含当前输入，不把旧收据称为当前；组合复验额外核对生命周期SHA256封存每个成员。原审查发现的prepare回滚覆盖仍待修订，未使用该脚本再次集成。