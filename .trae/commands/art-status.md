---
description: 只读查看场景开发模式、工程入口、阶段、任务、确认、依赖与下一步
---

读取[项目公共入口](../rules/rules.md)，采用 CFG-008、ART-125、ART-192。

将命令后文本作为场景 ID/工作单元路径，读取[统筹技能](../skills/art-sdd-workflow/SKILL.md#状态与变更入口)，直接执行 `art-status` 只读分支，输出当前记录、任务、确认有效范围及建议命令。

示例：`/art-status sakura-town`。
