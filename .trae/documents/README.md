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

任务编号、阶段归属、步骤分配与修订方式统一见 [TASK 编号与修订](../rules/art-sdd.md#task-编号与修订)；修改编号时同步模板、两套示例及其 REQ/AST/CHK、依赖与产物路径。

规格与参考图分别作为任务阶段：G0 确认规格后编写提示词，G1 人工审核提示词，G2 生成平面设计图并人工审核，再制作参考图；G3 确认参考图后由 art-planner 编写 AST 清单、独立提示词与含优先级的 TASK 清单，G4 用户确认后由 art-image-artist 执行拆图任务，G5 确认拆图成果后制作资产；全部资产完成并经 G6 确认后组装雏形，G7 确认雏形后制作完整布局，G8 确认完整布局后进入渲染与交互。确认及任务顺序契约见 [共享规则](../rules/art-sdd.md#确认点)。

## 配套资料

- [完整流程](../../references/art-sdd/workflow.md)：供人阅读的阶段说明。
- [记录模板](../../references/art-sdd/templates/)和[填写示例](../../references/art-sdd/examples/)：场景数据结构。
- [Unity 组装技能](../skills/art-unity-assembly/SKILL.md)：资源导入、Prefab、二维/三维组装与场景雏形。
- [Unity 黏土组件技能](../skills/unity-clay-render-options/SKILL.md)：六项材质参数的实现和验证规范，可单独使用。

## Unity 流程维护

保留 9 个命令和 7 个角色的名称；11 个技能中，组装与黏土专项改为 `art-unity-assembly`、`unity-clay-render-options`。引擎、目录、GUID、资源格式和交付约定集中在 [Unity 工程契约](../rules/art-sdd.md#unity-工程契约)。

模板和两套示例覆盖 Unity 环境、入口场景、包版本、构建与启动证据；二维示例用 PPU 换算尺寸、速度和正交镜头，三维示例默认 FBX。Unity 黏土技能提供新组件规范，当前没有附带已验证的 Unity 组件源码。

原始教程、Godot 技能源码保留在 `references/教程资源/`，首次实施计划保留在 `archive/`，均用于来源追溯，不参与当前制作路由。

维护时验证 frontmatter、命名、引用、命令路由与示例关联。文件检查不能替代 TRAE 新会话加载、Unity 导入、运行或构建验证。
