# Spec source review

结论：ACCEPT，P1/P2/P3均为0；本轮没有可证规格缺陷。只读独审固定上游 `4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f` 的7份源码／协议文件，逐字核49源闭包恰仅ExternalLyrics、NetaSessionLyrics两份不同。未读取Standards结论，未执行候选、测试、模拟或生产写入。

| 来源规格 | 独立核对 |
| --- | --- |
| 上游README:55–62的Long v1、完整MEDIA_ID一致、三种state、ARTIST“已知时提供”；SessionLyrics.kt:80–87移除旧正文／歌手后按可选值重写 | 候选NetaSessionLyrics:39–57强制必需头，原始歌手缺失／畸形仅置未知；60–65分别撤销观察中变化的artist/body；31–34接受同ID ready文档不依赖ARTIST。 |
| README:65及MusicViewModel.kt:4325–4355允许raw系统artist被当前歌词行替换；原始歌手来自同文件357–366的song.artist | 候选ExternalLyrics:177–178对Neta只用fenced原始artist或空串，不取raw artist为搜索身份；225–227阻止未知头／未知artist搜索；141–150与NetaSessionLyrics:68–72仅copy投影，不改controller/raw对象。 |
| README:66要求loading有界等待、建议最多2秒；extras只作为会话发布唤醒 | Binding:191–194按ID/title/album/duration的base首次loading设置固定elapsed deadline，artist／重复extras不延长，base变化／真实replay重置；161与257–262让passive extras不移除既有timer。228–245只有search入口能发搜索／retry。 |
| README:62–66同ID文档优先，unavailable可回退；上游SessionLyrics.kt:48–64保留已有矛盾身份标签 | ready文档215–220先retire旧请求再建新epoch；旧sourceBase永久禁搜标记已去除，225–245仅有合格原始artist才进现有eligible/retry。NetaSessionLyrics:76–107扫描全部显式ti/ar/length，保留缺标签、合作歌手及缩略容差；超长标签仅拒文档。 |
| author DESIGN:9保留身份／token／播放／命令确认／请求预算／大小门；源协议不是原子事件 | 未改BrowserSession及validState、awaitUpdate、Request.live／close、retry budget或LyricDocument。BrowserSession:51–60、377–404继续先资格校验，再分主动observe／passive extras；Binding:135–138复验选中stamp、token、包／UID／签名。原65536字符／1024行／1024行长保持，未为上游131072上限放宽本地资源门。 |

这里的“接受”只指来源规格与两源静态实现；不能推出跨getter源端原子性、同ID内容真实性或实车效果。未知原始artist时仍可能保留raw UI展示，但它没有进入匹配身份，且未从LRC ar推导搜索artist。宽限是固定判定期限，主线程调度仍决定实际执行时刻。
