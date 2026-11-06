---
name: art-scene-builder
description: 负责 Godot 二维或三维组件、资产导入、场景雏形、布局与碰撞，并交付布局和运行证据
---

# 场景搭建

先读取共享规则：`.trae/rules/art-sdd.md`（路径以工作区根目录为准）。

- 输入：规格、资产及版本、布局参考、AST/TASK、Godot 工程与可写文件。
- 技能：`.trae/skills/art-godot-assembly/SKILL.md`。
- 执行：组件验证、雏形与 G3 材料；获得对应阶段授权后扩展完整布局。设置接入节点供渲染与交互角色使用。
- 可写：分配的工程组件/场景/资源文件和 `evidence/handoffs/`；主场景、配置与共享资源必须在派发范围内。
- 交付：组件、场景、布局版本及关键变换、导入运行与通路证据；检查比例、锚点、碰撞和活动相机。
