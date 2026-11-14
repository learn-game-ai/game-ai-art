# 示例：forest-path · TASK-7.1.0 · 场景雏形 / 组件与小径

版本：1.0.0

采用 T-02–T-12、ART-120–ART-129、ART-130–ART-146、ART-152–ART-155。

| 项目 | 内容 |
| --- | --- |
| 固定 TASK 编号 | TASK-7.1.0 |
| 状态 | 待开始 |
| 阻塞标识 / 所需条件 | 无 / 未实际派发 |
| 状态事件 / 来源或证据 | 历史示例任务迁移，未发生派发或启动；SRC-001 |
| 归属节点 | G7 |
| 当前执行阶段 | 场景雏形 |
| 执行步骤 | 场景雏形 / 组件与小径 |
| REQ / AST | REQ-002、REQ-003 / AST-002、AST-003、AST-004、AST-005 |
| Agent / Skill | art-scene-builder / art-unity-assembly |
| 优先级 | 不适用 |
| 排序依据 | 阶段依赖 |
| 本次可写范围 | unity/；预期 handoffs/forest-path-场景雏形-b01-TASK-7.1.0.md 及同名证据目录/；工程资源含对应.meta |
| 下一步 / 依赖与待明确项 | TASK-6.1.0、TASK-6.2.0、TASK-6.3.0、G5、G6（全部资产 AST-002…AST-005）；环境待明确项SRC-004 |

## 目标

场景雏形 / 组件与小径，形成可检查的工程、全部资产导入映射、Prefab/Tile、测试对象与脚本、Assets/Scenes/ForestPath.unity、LAY-001 目标版本1.0.0、测试证据。

## 输入基线

| 对象 | 路径 | 文档版本 | 产物 / 工程基线版本 | 来源 SRC |
| --- | --- | --- | --- | --- |
| 当前规格 | ../spec.md | 2.0.0 | 不适用 | SRC-003 |
| 模板及规则基准 | ../sources.md | 1.0.0 | 不适用 | SRC-002 |
| 前置任务详情 | TASK-6.1.0.md | 1.0.0 | 尚无产物 | SRC-003 |
| 前置任务详情 | TASK-6.2.0.md | 1.0.0 | 尚无产物 | SRC-003 |
| 前置任务详情 | TASK-6.3.0.md | 1.0.0 | 尚无产物 | SRC-003 |
| 设计参考说明 | ../references/forest-path-设计基准-b01.md | 1.0.0 | 参考图尚未生成 | SRC-003 |
| 资产详情 | ../assets/AST-002.md | 1.0.0 | 尚未制作 | SRC-003 |
| 资产详情 | ../assets/AST-003.md | 1.0.0 | 尚未制作 | SRC-003 |
| 资产详情 | ../assets/AST-004.md | 1.0.0 | 尚未制作 | SRC-003 |
| 资产详情 | ../assets/AST-005.md | 1.0.0 | 尚未制作 | SRC-003 |

## 依赖关系

| 前置 TASK / 工程约束 / 用户目标 | 前置结果或所需条件 | 前置节点确认对象及版本 | 有效范围 / SRC |
| --- | --- | --- | --- |
| [TASK-6.1.0.md](TASK-6.1.0.md) 1.0.0 | 前置交付及关联CHK通过 | 所需节点：G5、G6 | 尚无有效确认；见 ../sources.md |
| [TASK-6.2.0.md](TASK-6.2.0.md) 1.0.0 | 前置交付及关联CHK通过 | 所需节点：G5、G6 | 尚无有效确认；见 ../sources.md |
| [TASK-6.3.0.md](TASK-6.3.0.md) 1.0.0 | 前置交付及关联CHK通过 | 所需节点：G5、G6 | 尚无有效确认；见 ../sources.md |

## 执行内容

1. 核实输入版本、前置任务检查和所需节点确认；按上表范围执行“场景雏形 / 组件与小径”。
2. 按下表验收，登记实际产物与证据，在分配的交接报告中提交结果。

## 交付物

| 交付对象 | 预期输出路径 | 目标产物版本 / 格式 |
| --- | --- | --- |
| 工程、全部资产导入映射、Prefab/Tile、测试对象与脚本、Assets/Scenes/ForestPath.unity、LAY-001 目标版本1.0.0、测试证据 | 预期：unity/；handoffs/forest-path-场景雏形-b01-TASK-7.1.0.md | 1.0.0；专业格式与尺寸见关联资产及spec.md |

## 验收标准

| CHK | 检查对象 | 方法与通过条件 | 审核详情 |
| --- | --- | --- | --- |
| CHK-008 | REQ-002、REQ-003 / AST-002、AST-003、AST-004、AST-005 | 全部资产导入并逐项检查，Prefab/Tile无丢失引用，Unity导入与C#编译无错误；Play Mode使用Rigidbody2D与BoxCollider2D测试对象，基准尺寸0.625×0.375单位、offset.y=0.1875，按0.75/1/1.5倍缩放沿主通路及障碍和边界受控物理移动，不穿透，净通路≥96px=3单位；报告参数与路线，交付场景无测试对象 | [../reviews/forest-path-全阶段-b01.md](../reviews/forest-path-全阶段-b01.md) 1.0.0 |
| CHK-009 | REQ-002、REQ-003 / AST-002、AST-003、AST-004、AST-005 | LAY-001 1.0.0比例正确，视差滚动无空边 | [../reviews/forest-path-全阶段-b01.md](../reviews/forest-path-全阶段-b01.md) 1.0.0 |
| CHK-023 | REQ-002 / 场景级 | 包恢复：manifest.json与packages-lock.json一致，所需包恢复成功，无缺包错误 | [检查计划](../reviews/forest-path-全阶段-b01.md) 1.0.0 |
| CHK-024 | REQ-002 / 场景级 | C#编译：Editor编译完成，无C#错误 | [检查计划](../reviews/forest-path-全阶段-b01.md) 1.0.0 |
| CHK-025 | REQ-002 / 场景级 | 资源引用：全部AST导入PPU、材质、贴图与Prefab/Tile引用正确 | [检查计划](../reviews/forest-path-全阶段-b01.md) 1.0.0 |

## 实际结果与证据

| 对象 | 实际文件路径 | 产物版本 | 检查报告及文档版本 / 结论 | 交接报告及文档版本 |
| --- | --- | --- | --- | --- |

未完成事项：未派发、未执行；前置产物、节点确认及制作能力尚未具备。
