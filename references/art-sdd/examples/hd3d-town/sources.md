# 示例：sakura-town · 事实来源与确认

版本：1.0.0

采用 S-01–S-08、Q-01–Q-05、A-06–A-11、ART-109–ART-112。来源编号采用 `SRC-001` 形式；历史 DEC、CHG 标识在关联字段保留。

## 来源记录

| SRC | 类型 | 有效性 / 替代关系 | 日期 | 原文或原始消息 / 文件定位 | 内容 | 支持的 REQ / AST / TASK / 条款 | 原 DEC / CHG 关联 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| SRC-001 | 需求 | 有效 | 2026-11-14 | 本轮用户请求：根据references/art-sdd/templates修改hd3d-town及examples范例 | 按当前模板迁移两套范例，补齐总览与详情，保留既有有效示例内容 | 本目录全部记录；CHG-001 | CHG-001 |
| SRC-002 | 事实 | 有效 | 2026-11-14 | ../../../../.trae/rules/rules.md 1.0.4；constitution.md 1.0.1；art-config.md 2.0.1；art-sdd.md 2.0.3；../../templates/README.md 1.0.2 | 模板及公共规则基准；spec.md/tasks.md模板2.0.0，其余记录模板1.0.0 | 本目录全部记录 | CHG-001 |
| SRC-003 | 假设 | 有效；未获用户确认 | 原范例未登记日期 | 原范例spec.md、assets.md、tasks.md、reviews.md、decisions.md（旧文档未标语义版本） | 保留原设计参数并补齐示例镜头、色板和验收值；固定镜头、360°模型外部、省略内部；全部为填写演示，不代表实际设备、产物或用户决定 | REQ-001至REQ-006；全部AST/TASK/CHK；spec.md各章节 | DEC-001 |
| SRC-004 | 假设 | 有效；待核实 | 2026-11-14 | spec.md 2.0.0环境字段及原范例待明确项 | 拟用Unity 2021 LTS、URP、Input System及macOS Apple Silicon；补丁版本、包ID/版本、生成工具与M1 8GB设备实况未核实 | REQ-006；TASK-0.1.0、TASK-7.1.0、TASK-8.4.0；各制作任务 | 无 |
| SRC-005 | 假设 | 有效；仅演练，未执行 | 原范例未登记日期 | 原decisions.md变更填写演练 | 假设未来要求房屋外墙改浅粉且保留布局；先定位影响并只重审受影响范围。TASK编号及详情路径固定，修订详情文档版本；无实际变更或确认 | changes.md变更演练；REQ-004 / AST-002 / TASK-8.2.0 / CHK-012、CHK-013 | 无 |
| SRC-006 | 事实 | 有效 | 2026-11-14 | ../../../../.trae/rules/art-config.md CFG-016登记路径docs/constitution-refactor/references/constitution-refactor-task-allocation.md（当前工作区不存在） | 沿用原范例已有TASK编号；没有分配新TASK。两范例的相同历史编号仅作独立填写演示，不能直接成为真实项目任务；实际初始化须恢复登记入口并分配项目唯一编号 | tasks.md及全部任务详情；示例使用说明 | 无 |

## 待明确项

| SRC | 问题 / 建议值 | 影响 REQ / TASK | 需要决定的时点 | 当前结论及有效范围 | 后续来源 |
| --- | --- | --- | --- | --- | --- |
| SRC-004 | 核实准确Editor补丁、Renderer、包ID/锁定版本、工具、Build Support及目标设备 | REQ-006；各制作任务及TASK-7.1.0/TASK-8.4.0 | 实际G0定稿及依赖任务启动前 | 待确认；仅保留示例选值 | 无 |
| SRC-006 | 真实初始化时恢复项目编号登记并分配唯一TASK | 全部TASK | 真实工作单元初始化前 | 本次保留历史演示编号 | 无 |

## 节点提交与确认

节点材料与推进范围采用 ART-080–ART-088；下表登记实际版本及事件，不另定义节点要求。

| 节点 / 材料规则 | SRC | 规格路径及版本 | 审阅材料路径及文档 / 产物版本 | 审核报告及结论 | 材料提交状态 / 日期 / 回复定位 | 用户确认状态 | 确认原文或原始消息定位 / 日期 | 确认有效范围 / 重审范围 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| G0 场景规格 / ART-080 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | spec.md 2.0.0；全部待明确项 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | 当前完整示例范围；尚无有效确认 |
| G1 参考图提示词 / ART-081 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | prompts/AST-001-plan-b01-TASK-1.1.0.md及场景参考提示词1.0.0 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | 当前完整示例范围；尚无有效确认 |
| G2 平面设计图 / ART-082 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | 预期平面设计图1.0.0；尚未生成 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | 当前完整示例范围；尚无有效确认 |
| G3 场景参考图 / ART-083 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | 预期AST-001场景参考图1.0.0；尚未生成 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | 当前完整示例范围；尚无有效确认 |
| G4 资产规划 / ART-084 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | assets.md 2.0.0及全部资产详情1.0.0；prompts.md与独立提示词1.0.0；tasks.md 2.0.0及全部详情1.0.0 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | 当前完整示例范围；尚无有效确认 |
| G5 拆图成果 / ART-085 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | 预期当前范围全部拆图1.0.0及同镜头对照；尚未生成 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | 当前完整示例范围；尚无有效确认 |
| G6 资产检查 / AST-002 / ART-086 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | 预期当前范围全部资产源文件、导出与预览1.0.0；尚未生成 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | AST-002；尚无有效确认 |
| G6 资产检查 / AST-003 / ART-086 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | 预期当前范围全部资产源文件、导出与预览1.0.0；尚未生成 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | AST-003；尚无有效确认 |
| G6 资产检查 / AST-004 / ART-086 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | 预期当前范围全部资产源文件、导出与预览1.0.0；尚未生成 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | AST-004；尚无有效确认 |
| G6 资产检查 / AST-005 / ART-086 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | 预期当前范围全部资产源文件、导出与预览1.0.0；尚未生成 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | AST-005；尚无有效确认 |
| G6 资产检查 / AST-006 / ART-086 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | 预期当前范围全部资产源文件、导出与预览1.0.0；尚未生成 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | AST-006；尚无有效确认 |
| G7 场景雏形 / ART-087 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | 预期unity/Assets/Scenes/SakuraTown.unity及LAY-001 1.0.0；尚未制作 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | 当前完整示例范围；尚无有效确认 |
| G8 布局确认 / ART-088 | SRC-003（设计假设；无确认来源） | [spec.md](spec.md) 2.0.0 | 预期完整布局LAY-001 1.1.0、场景、关键镜头与通路测试；尚未制作 | [reviews/sakura-town-全阶段-b01.md](reviews/sakura-town-全阶段-b01.md) 1.0.0 / 未检查 | 未提交 / — / — | 待确认 | — | 当前完整示例范围；尚无有效确认 |

## 确认要求调整

| SRC | 用户指令原文或定位 / 日期 | 调整或豁免的节点 | 对象路径及版本 | 适用范围 |
| --- | --- | --- | --- | --- |
