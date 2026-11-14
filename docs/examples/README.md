# 场景填写范例

本目录包含两套美术场景文档范例，展示规格、任务、资产、提示词、审核与交接的填写方式。

## 范例目录

| 范例 | 目录 | 展示内容 |
| --- | --- | --- |
| HD-3D 樱花小镇 | [hd3d-town/](hd3d-town/) | 三维街道、黏土材质、精灵角色与花瓣 |
| HD-2D 森林小径 | [hd2d-layered/](hd2d-layered/) | 二维分层、视差、瓦片、角色与脚底排序遮挡 |

## 阅读顺序

1. 阅读 `spec.md`，了解目标、镜头、范围、预算与验收标准；查看 `sources.md` 中的设计假设和待明确项。
2. 从 `tasks.md` 进入任务详情，查看优先级、依赖、可写范围和预期交付。
3. 从 `references.md`、`assets.md` 和 `prompts.md` 进入设计基准、资产详情与完整提示词。
4. 从 `reviews.md` 进入全阶段检查计划，再查看 `handoffs/` 中的资产制作交接范例。

## 文档入口

每套范例包含九份总览或记录文档。

| 文件 | 内容 | 樱花小镇 | 森林小径 |
| --- | --- | --- | --- |
| `spec.md` | 场景目标、需求与验收标准 | [规格](hd3d-town/spec.md) | [规格](hd2d-layered/spec.md) |
| `sources.md` | 来源、假设、待明确项与确认记录 | [来源](hd3d-town/sources.md) | [来源](hd2d-layered/sources.md) |
| `changes.md` | 文档修订内容与原因 | [修订](hd3d-town/changes.md) | [修订](hd2d-layered/changes.md) |
| `references.md` | 设计基准与参考详情索引 | [参考](hd3d-town/references.md) | [参考](hd2d-layered/references.md) |
| `tasks.md` | 任务编号、名称、状态与详情索引 | [任务](hd3d-town/tasks.md) | [任务](hd2d-layered/tasks.md) |
| `assets.md` | 资产总览与详情索引 | [资产](hd3d-town/assets.md) | [资产](hd2d-layered/assets.md) |
| `prompts.md` | 独立提示词索引 | [提示词](hd3d-town/prompts.md) | [提示词](hd2d-layered/prompts.md) |
| `reviews.md` | 审核范围、状态与检查计划索引 | [审核](hd3d-town/reviews.md) | [审核](hd2d-layered/reviews.md) |
| `handoffs.md` | 实际交接总览，当前尚无记录 | [交接](hd3d-town/handoffs.md) | [交接](hd2d-layered/handoffs.md) |

## 详情目录

| 目录 | 内容 | 樱花小镇 | 森林小径 |
| --- | --- | --- | --- |
| `references/` | 场景设计基准 | [参考详情](hd3d-town/references/) | [参考详情](hd2d-layered/references/) |
| `tasks/` | 各 TASK 的目标、交付物、验收与依赖 | [任务详情](hd3d-town/tasks/) | [任务详情](hd2d-layered/tasks/) |
| `assets/` | 各 AST 的尺寸、预算与预期输出 | [资产详情](hd3d-town/assets/) | [资产详情](hd2d-layered/assets/) |
| `prompts/` | 平面设计图、参考图与元素的完整提示词 | [提示词正文](hd3d-town/prompts/) | [提示词正文](hd2d-layered/prompts/) |
| `reviews/` | 全阶段检查计划与 CHK 检查项 | [审核详情](hd3d-town/reviews/) | [审核详情](hd2d-layered/reviews/) |
| `handoffs/` | 待执行的资产制作交接范例 | [交接详情](hd3d-town/handoffs/) | [交接详情](hd2d-layered/handoffs/) |

## 范例状态

两套范例均为文档填写示例，图片、模型、Unity 工程、Player 与运行证据尚未生成；G0–G8 均未提交或确认。模型和图像路径为预期输出，实际结果、证据及交付记录暂为空。

樱花小镇的检查计划包含 28 项 CHK，森林小径包含 25 项 CHK，均未检查，审核状态为“待审核”。`handoffs/` 中已有交接填写范例，`handoffs.md` 尚无实际交接记录。
