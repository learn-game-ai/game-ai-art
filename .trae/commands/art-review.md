---
description: 审阅指定阶段或完整场景并输出验收与修复项
---

先读取共享规则：`.trae/rules/art-sdd.md`（路径以工作区根目录为准）。

读取 `.trae/skills/art-sdd-workflow/SKILL.md`，按命令后场景 ID/路径与可选阶段进入“验收”。主 Agent 委派 art-reviewer；未指定范围时检查当前阶段已有产物，明确报告覆盖范围。最终验收需显式覆盖完整规格。

示例：`/art-review sakura-town 最终验收`。
