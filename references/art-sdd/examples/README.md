# 场景填写范例

版本：1.0.0

两套范例按[当前模板包](../templates/README.md)展示总览与详情的填写方式。图片、模型、Unity工程、Player与运行证据均未生成，G0–G8均未提交或确认。设计参数及待核实环境集中记录在各自的sources.md。

| 路线 | 规格入口 | 任务入口 | 资产入口 | 来源与修订 |
| --- | --- | --- | --- | --- |
| HD-3D樱花小镇 | [spec.md](hd3d-town/spec.md) 2.0.0 | [tasks.md](hd3d-town/tasks.md) 2.0.0 | [assets.md](hd3d-town/assets.md) 2.0.0 | [sources.md](hd3d-town/sources.md)、[changes.md](hd3d-town/changes.md) 1.0.0 |
| HD-2D森林小径 | [spec.md](hd2d-layered/spec.md) 2.0.0 | [tasks.md](hd2d-layered/tasks.md) 2.0.0 | [assets.md](hd2d-layered/assets.md) 2.0.0 | [sources.md](hd2d-layered/sources.md)、[changes.md](hd2d-layered/changes.md) 1.0.0 |

## 阅读顺序

1. 阅读spec.md了解目标、镜头、路线预算与验收标准；查看sources.md了解假设和待明确项。
2. 从tasks.md进入固定编号任务详情，查看优先级、前置条件、可写范围和预期交付。
3. 从assets.md、prompts.md和references.md进入专业详情；独立提示词保存完整正文。
4. 查看reviews.md及reviews/中的检查计划。handoffs/包含待执行交接的填写示例；handoffs.md暂为空，实际交接发生后再登记。

## 结构与迁移

每套范例包含sources.md、changes.md、spec.md、references.md、tasks.md、reviews.md、handoffs.md、prompts.md、assets.md九份直属记录，以及references/、tasks/、reviews/、handoffs/、prompts/、assets/六类详情。

原decisions.md的设计假设和节点记录已迁入sources.md，变更演练迁入changes.md。原handoff.md及三维handoffs.md中的交接内容迁入handoffs/。原任务、资产、检查大表分别拆为当前模板的总览和详情。

沿用原范例已有TASK编号。编号不表示阶段、执行顺序或文档版本；各字段在详情中独立登记。两套范例的相同历史编号用于独立填写演示，不能直接导入同一真实任务登记。真实初始化按CFG-016–CFG-020处理；当前配置指向的项目编号登记文件不存在，见各范例SRC-006。未为本次迁移分配新TASK。

独立阶段审核及最终交付任务在真实初始化时另行登记；本范例不虚构其项目编号。拆图与制作按详情中的P0→P1及依赖推进，G6汇集当前范围全部资产后再提交。模型与图像的输出路径均为预期，实际结果、证据和交付表暂为空。

## 本次检查范围

检查两套范例的模板章节、表头与专业字段覆盖、本地Markdown链接、语义版本、TASK总表与详情一致性、REQ/AST/TASK/CHK关联、优先级依赖及旧文件名迁移情况。未执行图像生成、Blender或Unity导入、运行、构建、画面和设备验证；审核计划中的技术结论均为“未检查”。
