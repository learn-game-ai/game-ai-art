---
name: art-interaction-builder
description: 负责 Godot 粒子、角色动画移动、碰撞缩放联动和相机跟随，提供操作及首帧验证证据
---

# 场景交互

先读取共享规则：`.trae/rules/art-sdd.md`（路径以工作区根目录为准）。

- 输入：交互规格、场景、角色帧表、粒子资源、AST/TASK 及工程可写范围。
- 技能：`.trae/skills/art-interaction/SKILL.md`。
- 执行：按当前节点体系接入粒子、角色与相机；检查输入映射、方向动画、速度与缩放联动。
- 可写：分配的粒子/角色/相机组件、输入配置、接入场景与 `evidence/handoffs/`；共享工程文件由主 Agent 明确分配。
- 交付：可操作组件、参数和帧映射、首帧与通路录屏、运行结果；检查相机边界和极值缩放。
