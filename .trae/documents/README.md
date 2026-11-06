# 流程配置导航

从 [使用指南](../../references/art-sdd/README.md) 开始制作场景；维护这套配置时先读 [配置维护规则](../rules/art-config.md)。

## 五个目录

| 目录 | 阅读入口 | 解决的问题 |
| --- | --- | --- |
| [commands](../commands/) | [art-start](../commands/art-start.md) | 用户如何开始、继续或指定阶段 |
| [agents](../agents/) | [场景规划](../agents/art-planner.md)等七个角色 | 谁负责、接收什么、能写哪里 |
| [skills](../skills/) | [流程统筹](../skills/art-sdd-workflow/SKILL.md) | 如何调度、制作和检查 |
| [rules](../rules/) | [制作规则](../rules/art-sdd.md)、[配置维护规则](../rules/art-config.md) | 哪些约束由各入口共同遵守 |
| documents | 本文；[历史计划](archive/美术场景SDD流程包实施计划.md) | 如何理解、维护和追溯配置 |

调用顺序：命令 → 统筹技能 → 角色 → 专业技能。各执行入口引用制作规则，调度表集中在统筹技能，角色与技能的对应关系集中在角色文件。

## 配套资料

- [完整流程](../../references/art-sdd/workflow.md)：供人阅读的阶段说明。
- [记录模板](../../references/art-sdd/templates/)和[填写示例](../../references/art-sdd/examples/)：场景数据结构。
- [来源与调整](../../references/art-sdd/source-notes.md)：教程来源和参数化说明。
- [黏土组件技能](../skills/godot-clay-render-options/SKILL.md)：可单独复用的专项能力，包含参考和源码快照。

## 本轮整理

保留 9 个命令、7 个角色和 11 个技能的名称。修复旧 `sdd/` 路径，资料沿用现有 `references/`；新场景按制作规则建立在 `scenes/`，已有工作单元继续使用登记路径。

旧实施计划保留为历史资料。共同契约归入规则；命令只选入口，角色只定义职责，技能保留执行方法。黏土技能独立使用时不要求建立场景工作单元。

静态验证已通过：配置 frontmatter 与命名、命令路由、65 处本地链接、工作区路径、两套示例的编号关联与任务依赖。黏土源码及参考文件与源副本一致，历史计划正文完整保留。

验证范围为文件和流程定义，未验证 TRAE 新会话加载或 Godot 实际运行。
