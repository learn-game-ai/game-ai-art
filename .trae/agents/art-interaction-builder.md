---
name: art-interaction-builder
description: 负责 Unity 粒子、角色动画移动、碰撞缩放联动和相机跟随，提供操作及首帧验证证据
skill:
  - art-interaction
---

# 场景交互

先读取共享规则：`.trae/rules/art-sdd.md`（路径以工作区根目录为准）。

- 职责：接入规格要求的粒子、角色操作与跟随相机。
- 专属输入：交互规格、G8 已确认完整布局与场景接入对象、输入方案与包版本、角色帧表和粒子资源。
- 技能：[art-interaction](../skills/art-interaction/SKILL.md)。
- 可写：分配的粒子/角色/相机组件、输入配置、接入场景与 `handoffs/`；共享工程文件由主 Agent 明确分配。
- 交付主 Agent：可操作组件、参数与帧映射、首帧和操作证据、运行结果及 handoff。
