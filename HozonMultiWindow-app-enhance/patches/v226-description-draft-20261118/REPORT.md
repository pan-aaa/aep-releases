# V226 发行 prefix 草案

2026-11-18。仅准备文案，未覆盖旧 prefix、未读原始车辆数据、未改生产/metadata或共享日志，也未执行生成、验证、业务绑定、材料化、测试、Git或ADB。

DRAFT-PREFIX.txt 保留首行 V1.3.1、修订 V2.0.26、作者公钥/稳定增强ID/VIN激活/兼容条件，以及原“前版保留”末行的精确文字。它只含新prefix，不复制历史tail；后续仍由既有材料化工具把原description第三行起的历史tail逐字拼接，不能重排旧说明。原DESCRIPTION-PREFIX.txt保持不变。

以C01+C02静态范围替代旧“成员待合入/选源仍评估”两段，补上保存签名、真实Add及安装检查失败保留、完整顺序/OEM声明、被动fallback不落成选择和选源身份绑定。music_intent只描述意图/投影证据，不写成媒体已恢复。旧v10及11/18三项绑定修补保留，V225/Pan1857比较边界不变。

当前稿的【组合状态】明确不宣称组合已应用/生成/整版批准。root后续仅在实际收据到位后更新该状态句；这不是实车验收结论。车1V223和匹配ADDENDUM要求继续保留歌名/歌手拒绝、并列候选、多个PLAYING、STATE_MISSING及歌词空白边界，不能以C01+C02或新增诊断冒充对应修复。待验项沿指定材料列举，没有扩大调研。

输入pins（本轮实际读取的字节）：

| 输入（工程相对路径） | 字节 | SHA256 |
| --- | ---: | --- |
| `patches/v226-business-binding-tools-20261118/PREFIX-CHANGES.md` | 2224 | `86103cd10a6b7340a263bcb26a6f072c7169cb7633ea7b8f667b19f6b4325a89` |
| `patches/v226-release-preparation-20261118/DESCRIPTION-PREFIX.txt` | 2935 | `61018f59178d8ed0710aca05b828a4b8481fd5bf86ef366df7c5de24aaab9057` |
| `patches/v226-release-preparation-20261118/ROOT-HANDOFF.md` | 9891 | `2638ddfc6983083b3e7e2880aa9857c1935e5312d258842890057c4ac32ef675` |
| `docs/car1-media-closeout-20261118.md` | 4240 | `b35fb319dad7bf70bf59d3d67fe114578f82a3a6792c6957ffd3313b78f49731` |
| `patches/matching-closeout-20261118/ADDENDUM.md` | 10804 | `a8062b831e2f62534be0c4bcf891a81fb630b27a0de3792e0c77b9526e196ce8` |

草稿 SHA256：`d4500d3cda83f7ff0cd7229bf8b6d6a60d5270880191591337b03e1c47ffca27`。
