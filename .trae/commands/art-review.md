---
description: 审阅指定阶段或完整场景并输出验收与修复项
---

版本：2.0.0

读取[项目公共入口](../rules/rules.md)，采用 CFG-008、ART-183、ART-187、ART-193–ART-198。

将命令后文本作为场景 ID/工作单元路径与审阅范围，读取[统筹技能](../skills/art-sdd-workflow/SKILL.md#命令入口)，执行 `art-review` 入口，按当前审核模板汇总报告与建议。

示例：`/art-review sakura-town 最终验收`。
