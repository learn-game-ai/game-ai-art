# 项目入口

适用：项目 Agent；Unity HD-2D、HD-3D 美术场景 SDD。

## 规则与资料

- 入口：`.trae/rules/rules.md`；同目录 `constitution.md` 定义通用约束。
- 配置维护引用 `art-config.md` 的 CFG。
- 场景制作引用 `art-sdd.md` 的 ART。
- CFG-001–CFG-005：commands 管入口，agents 管角色，skills 管执行，rules 管约束，docs 管指南、模板、示例。
- 导航：`.trae/README.md`；流程：`docs/workflow.md`；模板：`docs/templates/`；示例用途引用 ART-056。

## 命令用途

- `/art-start`：新建、恢复或推进场景。
- `/art-reference`：平面设计图与参考图。
- `/art-assets`：资产规划、拆图与制作。
- `/art-build`：Prefab、雏形与完整布局。
- `/art-lookdev`：材质、灯光、调色与后期。
- `/art-play`：粒子、角色、碰撞与相机交互。
- `/art-review`：审阅与验收报告。
- `/art-status`：查询阶段、任务、确认与下一步。
- `/art-change`：登记变更及处理影响。

## 场景流程

1. 主 Agent 使用 `.trae/skills/art-sdd-workflow/SKILL.md` 统筹；调度与加载引用 CFG-009–CFG-011。
2. 按统筹技能初始化或恢复；工作单元及工程路径引用 ART-001–ART-005，环境引用 ART-010–ART-036。
3. 顺序：规格→提示词→平面设计图→参考图→资产规划→拆图→资产制作→雏形→完整布局→渲染与交互→验收交付。G0–G8 条件引用 ART-080–ART-118。
4. 派发与记录合并见统筹技能；TASK 分配引用 CFG-016–CFG-020、CFG-026，优先级与依赖引用 ART-130–ART-146。
5. 验收引用 ART-193–ART-200；状态、变更见统筹技能；配置检查引用 CFG-021–CFG-025。
