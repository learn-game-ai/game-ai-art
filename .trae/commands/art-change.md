---
description: 登记场景规格变更并定位受影响资产、任务和确认
---

读取[项目公共入口](../rules/rules.md)，采用 CFG-008、ART-210–ART-218、T-05、T-06、V-01–V-10。

将命令后文本作为场景 ID/工作单元路径与修改要求，读取[统筹技能](../skills/art-sdd-workflow/SKILL.md#状态与变更入口)，执行 `art-change` 入口及其影响分析、当前记录修订与任务派发流程。

切换工具时采用 BCK-006、BCK-014。例如 `/art-change sakura-town 切换为 douyin-game-creator，先分析资产与工程迁移影响`。

示例：`/art-change sakura-town 将房屋外墙从米白改为浅粉，保留街道布局`。
