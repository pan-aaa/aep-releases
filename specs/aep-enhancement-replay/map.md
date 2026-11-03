---
wayfinder:map
---

# AEP 增强复刻地图（EP32 多窗口桌面 V1.3.1 → 新项目从 0 开始）

## 目的地（Destination）

在任意新项目（新基线 APK / 新车型）中，从零复刻 EP32 AEP `multiwindow-05.33.33-20261014-1911`（对外 V1.3.1）的 7 个功能域增强，产出走完 app-enhance 交付链（回编译、签名、AEP、重提取静态验证）的可审计交付物，且 AEP 元数据如实声明包括 native 修改在内的全部改动。

## 备注（Notes）

- **领域**：无源码 Android APK 离线 smali/native 增强。
- **权威事实来源**：`docs/ep32-enhancement-audit/REPORT.md`（审计报告，按应用→目标→功能组织）、`docs/ep32-enhancement-audit/EXPERIENCE.md`（实现经验手册：各域实现了什么/如何实现/契约/静态验证）与 `docs/ep32-enhancement-audit/evidence/`（方法级反汇编、diff、认证头）。把新项目当"另一个项目"用时，将这几个目录与本 `specs/aep-enhancement-replay/` 一起拷贝过去——工单只写配方要点，全量细节在证据里。
- **技能**：`app-enhance`（SOP/smali/签名/AEP；AEP 只能用技能脚本 `aep.py` 处理，不可当普通 ZIP）；构建或静态检查失败时用 `systematic-debugging`；HITL 工单配 `grilling` + `domain-modeling`。
- **默认模式例外**：本地图把执行纳入工单——每张功能域工单的「解决」= 在新基线上落地该域并通过其验收标准，不是只写一份决策。
- **版本契约红线**（app-enhance 技能）：目标、OEM 版本、包名、JNI 名称、偏好键、资源 ID、方法描述符、系统路径都是版本契约；EP32 配方不能自动批量同步，每张工单内列了自己的契约清单。
- **姊妹地图**：`specs/ep32-multiwindow-migration/`（EP32↔EP40 迁移研究）；统一术语见根目录 `GLOSSARY.md`。
- **节律**：每个会话最多解决一张工单；动手前先在工单 frontmatter 写 `Claimed by:`。

## 迄今的决策（Decisions so far）

<!-- 本图决策从新项目第一张工单起算。EP32 审计结论是外部既有知识（REPORT.md），不在此重复记录。 -->

- [native il2cpp 补丁归因与复刻决策（HITL）](tickets/08-native-il2cpp-patch.md): 2026-11-04 决策——本轮不复刻，留作后续实车验证事宜；届时复刻必须写入 AEP 元数据与工作日志。

## 尚未明确（Not yet specified）

- **新项目的基线 APK、目标车型与兼容属性**：用户点名新项目后，这片雾毕业为「基线身份与接缝类核对」工单的具体输入。
- **功能域子集选择**：7 域全复刻还是只移植子集（如仅 SR 落盘 + 路测开关）——HITL 决策，依赖新项目的用途。
- **异车型信号链同构性**：若新基线不是 EP32，ADAS 信号链（propertyId `0x21400844`、SystemUI 图标类型串、状态枚举值）是否同构，等基线核对结果。
- **宿主版本漂移重移植策略**：新基线 smali 寄存器/指令布局漂移时，逐方法重移植 vs 补丁式注入的取舍。
- **ROADTEST 广播加固方案**：权限级 / 签名级 / 仅 adb 可发的取舍——等交付链工单的安全评估结论后毕业为独立工单。

## 范围外（Out of scope）

- **EP40 donor 功能迁移**：归姊妹地图 `specs/ep32-multiwindow-migration/`，与本图路线无关。
- **实车 / 实机验收执行**：L2/L3 需用户另行授权；本图以静态验证为验收上限。
- **原厂（OEM）签名匹配**：AEP 离线加载只要求 APK 签名有效，公开用途证书即可。
