# 示例：sakura-town · TASK-8.3.0 · 交互 / 角色、花瓣、相机

版本：1.0.0

采用 T-02–T-12、ART-120–ART-129、ART-130–ART-146、ART-152–ART-155。

| 项目 | 内容 |
| --- | --- |
| 固定 TASK 编号 | TASK-8.3.0 |
| 状态 | 待开始 |
| 阻塞标识 / 所需条件 | 无 / 未实际派发 |
| 状态事件 / 来源或证据 | 历史示例任务迁移，未发生派发或启动；SRC-001 |
| 归属节点 | G8 |
| 当前执行阶段 | 交互 |
| 执行步骤 | 交互 / 角色、花瓣、相机 |
| REQ / AST | REQ-005 / AST-005、AST-006 |
| Agent / Skill | art-interaction-builder / art-interaction |
| 优先级 | 不适用 |
| 排序依据 | 阶段依赖 |
| 本次可写范围 | unity/Assets/Scenes/、unity/Assets/Scripts/、unity/Assets/Prefabs/、unity/Assets/Art/Animations/、unity/Assets/Art/AST-006/、unity/Assets/Settings/、unity/ProjectSettings/；预期 handoffs/sakura-town-交互-b01-TASK-8.3.0.md 及同名证据目录/；工程资源含对应.meta |
| 下一步 / 依赖与待明确项 | TASK-8.2.0、G8；环境待明确项SRC-004 |

## 目标

交互 / 角色、花瓣、相机，形成可检查的输入与Animator、Particle System、操作场景与首帧证据。

## 输入基线

| 对象 | 路径 | 文档版本 | 产物 / 工程基线版本 | 来源 SRC |
| --- | --- | --- | --- | --- |
| 当前规格 | ../spec.md | 2.0.0 | 不适用 | SRC-003 |
| 模板及规则基准 | ../sources.md | 1.0.0 | 不适用 | SRC-002 |
| 前置任务详情 | TASK-8.2.0.md | 1.0.0 | 尚无产物 | SRC-003 |
| 设计参考说明 | ../references/sakura-town-设计基准-b01.md | 1.0.0 | 参考图尚未生成 | SRC-003 |
| 资产详情 | ../assets/AST-005.md | 1.0.0 | 尚未制作 | SRC-003 |
| 资产详情 | ../assets/AST-006.md | 1.0.0 | 尚未制作 | SRC-003 |

## 依赖关系

| 前置 TASK / 工程约束 / 用户目标 | 前置结果或所需条件 | 前置节点确认对象及版本 | 有效范围 / SRC |
| --- | --- | --- | --- |
| [TASK-8.2.0.md](TASK-8.2.0.md) 1.0.0 | 前置交付及关联CHK通过 | 所需节点：G8 | 尚无有效确认；见 ../sources.md |

## 执行内容

1. 核实输入版本、前置任务检查和所需节点确认；按上表范围执行“交互 / 角色、花瓣、相机”。
2. 按下表验收，登记实际产物与证据，在分配的交接报告中提交结果。

## 交付物

| 交付对象 | 预期输出路径 | 目标产物版本 / 格式 |
| --- | --- | --- |
| 输入与Animator、Particle System、操作场景与首帧证据 | 预期：unity/Assets/Scenes/、unity/Assets/Scripts/、unity/Assets/Prefabs/、unity/Assets/Art/Animations/、unity/Assets/Art/AST-006/、unity/Assets/Settings/、unity/ProjectSettings/；handoffs/sakura-town-交互-b01-TASK-8.3.0.md | 1.0.0；专业格式与尺寸见关联资产及spec.md |

## 验收标准

| CHK | 检查对象 | 方法与通过条件 | 审核详情 |
| --- | --- | --- | --- |
| CHK-014 | REQ-005 / AST-005、AST-006 | 四向/斜向3m/s，缩放0.75/1/1.5碰撞同步，相机投影不变；首帧有花瓣，地面下残留≤0.5m | [../reviews/sakura-town-全阶段-b01.md](../reviews/sakura-town-全阶段-b01.md) 1.0.0 |

## 实际结果与证据

| 对象 | 实际文件路径 | 产物版本 | 检查报告及文档版本 / 结论 | 交接报告及文档版本 |
| --- | --- | --- | --- | --- |

未完成事项：未派发、未执行；前置产物、节点确认及制作能力尚未具备。
