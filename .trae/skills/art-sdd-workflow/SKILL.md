---
name: art-sdd-workflow
description: 统筹美术场景 SDD 的新建、恢复、阶段路由、角色委派、版本确认与变更传播，供内置主 Agent 使用
---

# 场景流程统筹

先读取共享规则：`.trae/rules/art-sdd.md`（路径以工作区根目录为准）。

## 输入与初始化

接收场景 ID 或工作单元路径、用户意图、当前工程约束。省略标识且上下文不能唯一定位时，先请用户指定场景。

新场景从 `sdd/art-sdd/templates/` 建立六份记录，准备 `references/`、`assets/`、`evidence/`，登记 Godot 工程位置；已有场景读取六份记录、已有产物和会话中的确认。不要从示例继承用户确认或完成状态。

## 调度表

每次派发先读取 `.trae/agents/<角色名>.md`，附 REQ/AST/TASK、输入版本、可写范围和验收条件。

| 意图 / 阶段 | 委派 | 使用技能 | 可推进条件 |
| --- | --- | --- | --- |
| 规格 | art-planner | art-scene-spec | 需求与环境信息可获取 |
| 参考 | art-image-artist | art-reference-design | 规格已有可执行的视觉目标 |
| 拆解与排期 | art-planner、art-image-artist 分别处理计划和图像 | art-asset-breakdown | G1 有效 |
| 二维样件 / 批量 | art-image-artist | art-2d-assets | 样件需 G1；批量需 G2 |
| 三维样件 / 批量 | art-modeler | art-3d-modeling | 样件需 G1；批量需 G2 |
| 组件与雏形 | art-scene-builder | art-godot-assembly | G2 有效，所需资产检查通过 |
| 完整布局 | art-scene-builder | art-godot-assembly | G3 有效 |
| 渲染 | art-lookdev-artist | art-lookdev、按需 godot-clay-render-options | G3 有效且布局可用 |
| 交互 | art-interaction-builder | art-interaction | G3 有效且资源可用 |
| 任意阶段检查 | art-reviewer | art-scene-review | 存在可审阅产物 |

仅内置主 Agent 调用 Subagent。当前工具不支持委派时，主 Agent 读取对应角色与技能顺序执行，在 handoff 写明实际执行方式。

## 正常推进

1. 读取任务依赖和当前确认，找出最早未完成且输入齐全的任务。`art-start` 持续推进至需用户确认、必需信息缺失或交付完成；专项命令完成该阶段所需工作。
2. 核实制作工具，将具体能力和版本写入规格或依赖记录。按调度表分配任务；图像拆解与规划草案分别交付后再合并。
3. 接收执行报告，安排审阅角色检查；将实际产物、版本、证据汇入正式记录。修复项交回原负责角色。
4. 到达 G1/G2/G3 时，依共享规则整理可直接审阅的材料，向用户确认并登记原文。恢复时先核查现有确认的版本与范围。
5. 更新 `tasks.md` 当前阶段、依赖、下一步，以及 `handoff.md` 汇总索引。省略无需求的交互能力时，在对应 CHK 写明不适用依据。
6. 最终确认适用检查项全部通过、三个节点有效、交付文件可定位，提供工程入口、资产索引、证据和操作说明。

## 状态与变更入口

- `art-status` 只读记录和产物，返回场景/规格版本、阶段、任务状态计数、G1/G2/G3 有效范围、当前依赖、下一条建议命令；记录不一致时指出具体项。
- `art-change` 由 art-planner 先交付影响分析，主 Agent 按共享规则合并版本与状态。安排局部重做，收集证据后仅重审受影响确认。
- 阶段命令不能绕过前置节点。若前置缺失，先推进前置材料；材料完成后在相应确认点停下。

## 输出与自检

输出更新后的六份正式记录、各执行/审阅报告索引、当前阶段及下一步。自检：有无无输入任务、未获确认的跨阶段制作、同一文件并行写入、已失效证据仍计通过。专业方法详见各技能，流程全图见 `sdd/art-sdd/workflow.md`。
