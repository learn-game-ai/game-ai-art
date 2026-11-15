# 项目入口

适用：项目 Agent；支持 `unity-blender` 与 `douyin-game-creator` 的 HD-2D、HD-3D 美术场景 SDD。

## 规则与资料

| 对象 | 读取规则 |
| --- | --- |
| 所有命令、角色、技能、规则及其文档 | [宪章](.trae/rules/constitution.md) |
| 流程配置及配套文档维护 | [配置维护规则](.trae/rules/art-config.md) |
| art 系列场景制作 | [场景共享规则](.trae/rules/art-sdd.md) |
| 模式选择、恢复、切换与工具适配 | [开发模式契约](.trae/rules/art-backends.md) |
| Unity + Blender 模式 | [Unity 契约](.trae/rules/art-unity.md) |

## 命令用途

- `/art-start`：新建、恢复或推进场景。
- `/art-reference`：平面设计图与参考图。
- `/art-assets`：资产规划、拆图与制作。
- `/art-build`：可复用组件、雏形与完整布局。
- `/art-lookdev`：材质、灯光、调色与后期。
- `/art-play`：粒子、角色、碰撞与相机交互。
- `/art-review`：审阅与验收报告。
- `/art-status`：查询阶段、任务、确认与下一步。
- `/art-change`：登记变更及处理影响。

## SDD 制作流程

1. 主 Agent 使用 [统筹技能](.trae/skills/art-sdd-workflow/SKILL.md) 选择执行角色，按需加载规则、技能和参考。
2. 按 [输入与初始化](.trae/skills/art-sdd-workflow/SKILL.md#输入与初始化) 确定开发模式并新建工作单元，或从正式记录与已有会话确认恢复。模式决定工具，视觉路线单独选择。
3. 按 [制作流程](docs/workflow.md#顺序与分支) 推进：规格→参考图提示词→平面设计图→场景参考图→资产规划→拆图→资产制作→场景雏形→完整布局→渲染与交互→验收交付；各阶段提交材料与推进条件见 [确认点](.trae/rules/art-sdd.md#确认点)。
4. 按 CFG-016–CFG-020 [分配并登记 TASK](.trae/rules/art-config.md#项目-task-分配)，依据 [TASK 优先级与执行顺序](.trae/rules/art-sdd.md#task-优先级与执行顺序) 派发任务；输入、交付与正式记录合并见 [派发与结果合并](.trae/skills/art-sdd-workflow/SKILL.md#派发与结果合并)。
5. 按 [阶段交付要求](docs/workflow.md#每阶段的交付) 汇总检查与审阅；最终验收采用 [BCK 验收映射](.trae/rules/art-backends.md#验收映射)，全部适用 CHK 通过后由主 Agent 交付。
6. 制作中的状态查询与变更处理见 [状态与变更入口](.trae/skills/art-sdd-workflow/SKILL.md#状态与变更入口)，恢复及变更示例见 [恢复与变更](docs/workflow.md#恢复与变更)。
7. 维护流程配置时，从 [配置导航](.trae/README.md) 进入，按 CFG-021–CFG-025 完成 [配置检查](.trae/rules/art-config.md#配置检查)。
