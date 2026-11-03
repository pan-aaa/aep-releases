---
wayfinder:task
Status:closed
---

# 交付链验证与安全评估（收口）

## 问题（Question）

全部功能域落地后：走完 app-enhance 交付链并验证零非预期变化；对 ROADTEST 广播无权限保护与 /sdcard 落盘做安全决策——这是通往目的地（可审计交付物）的最后一张工单。

Blocked by: 02 桌面开关 UI 注入；03 SR 落盘链重建（F1）；04 SR 几何门控与 NNP 状态覆写（F2）；05 SR 避让保留、网格裁剪与诊断（F3）；06 SystemUI ADAS 图标强制门控（F6）；07 NNP 图标命名模式与资源（F7）；08 native il2cpp 补丁归因与复刻决策（HITL，已关闭）；10 统一滚动日志接缝

## EP32 配方（经验手册 §0/§9/§10，技能 `app-enhance` SOP §3–§5）

- 交付链（每步命令见技能 AEP 快速入口）：`sign_apk.py`（16KB 对齐 + v3 签名）→ `new_aep_record.py`（不可覆盖构建记录）→ `aep.py create`（加载端 schema 检查 + GCM 加密复核）→ `aep.py verify`（loaderSchema/header/payload 全 true）→ 从最终 APK 重提取比对。
- 重提取比对口径（EP32 实测）：类 11095→11100（+5 roadtest，0 删除）；66 方法元数据变化与工单清单一致；资源 +13 ID、0 值变化、0 XML 内容变化；Manifest 零组件/零 process 变更、权限表仅重排；native 仅声明的补丁组。
- 元数据完整性：AEP description **必须声明 native 修改**（EP32 版缺口）；描述与发布内容一致（`metadata.md` 规则）。
- 安全评估：`com.hozonauto.multiwindow.ROADTEST` 动态注册无权限/包名限制（同设备任意应用可切 ADAS 常显/换边/开日志）；写 `/sdcard/Download/sr/log/`。产出加固决策（权限级/签名级/仅 adb/维持现状），必要时毕业为独立工单。

## 验收

- AEP verify 三项全 true，AEP SHA-256 与大小落工作日志；
- 重提取 diff 与各功能域工单的预期清单**逐项对账**，非预期变化为 0；
- 安全决策记录在案；未安装/未连车状态如实写明"未验收"。

## 解决（2026-11-04，EP32 增强重建 V1.4.0）

交付链完成：APK SHA f66185a9…、AEP verify 三项全 true、重提取对账 24/24 PASS（check_expected.py）、安全决策记录（维持现状+量产前评估，见 docs/domains.md 安全面观察）。未安装/未连车如实声明。
