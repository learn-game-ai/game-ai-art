---
description: 按 Unity + Blender 或抖音开发模式新建或恢复场景 SDD 工作单元
---

读取[项目公共入口](../rules/rules.md)，采用 CFG-008、CFG-016–CFG-020、ART-001、ART-002、ART-055、ART-116、ART-126。

将命令后文本作为场景 ID/工作单元路径、可选 `--backend <模式ID>` 与需求补充，读取[统筹技能](../skills/art-sdd-workflow/SKILL.md#输入与初始化)，执行 `art-start` 的新建或恢复分支。模式选择、持久化和恢复采用 [BCK-001–BCK-009](../rules/art-backends.md#模式登记)。

示例：

- `/art-start sakura-town --backend unity-blender HD-3D 日式小镇，先编写规格`
- `/art-start island --backend douyin-game-creator 可漫游海岛，先编写规格`
- `/art-start island`：沿用已登记模式恢复。
