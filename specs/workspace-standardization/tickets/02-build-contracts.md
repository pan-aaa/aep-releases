---
title: 公共工具版本与产品构建合同
tags: ["wayfinder:grilling"]
Status: open
Claimed by: null
Mode: HITL
---

# 公共工具版本与产品构建合同

Blocked by: 01 软件边界与唯一维护根

## 问题（Question）

不同产品应怎样选择、固定及升级 app-enhance 工具版本，同时保留各自唯一完整入口、独立 work-dir/锁/输出和可复用阶段凭据？

## 已有事实

工程 `.tools/app-enhance` 与当前用户技能存在五个不同的脚本；状态栏直接调用用户技能，L 入口读取工程配置。差异明细见[工具副本比对](../../../.work/workspace-standardization/skill-vs-project-tool-copy.csv)。相同版本号或相同运行库不证明整套脚本相同。

## 推荐方向（未决）

统一构建合同和工具登记方式，保留已接收版本快照；每批冻结精确工具摘要、完整 argv、解释器、JDK、framework、必要环境、实际锁和输出。升级是显式变更，不直接用最新技能覆盖旧工程工具。

## 关闭条件

确定工具分发/快照方式、原入口兼容策略和工具升级准入，明确中文路径与已证 ASCII 执行链的作用范围。
