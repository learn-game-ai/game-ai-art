---
description: 规划资产并提交 G4，确认后按 TASK 优先级拆图，G5 确认后按 TASK 优先级制作资产
---

版本：2.0.0

读取[项目公共入口](../rules/rules.md)，采用 CFG-008、ART-084–ART-086、ART-116、ART-130–ART-146。

将命令后文本作为场景 ID/工作单元路径与资产范围，读取[统筹技能](../skills/art-sdd-workflow/SKILL.md#命令入口)，执行 `art-assets` 入口及其初始化、前置和记录合并流程。

示例：`/art-assets sakura-town 规划房屋和树木的拆图与资产制作优先级`。
