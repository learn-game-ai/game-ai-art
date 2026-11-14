# 示例：sakura-town · TASK-7.1.0 · 场景雏形 / 组件与比例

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
| 执行步骤 | 场景雏形 / 组件与比例 |
| REQ / AST | REQ-002、REQ-003 / AST-002、AST-003、AST-004、AST-005、AST-006 |
| Agent / Skill | art-scene-builder / art-unity-assembly |
| 优先级 | 不适用 |
| 排序依据 | 阶段依赖 |
| 本次可写范围 | unity/；预期 handoffs/sakura-town-场景雏形-b01-TASK-7.1.0.md 及同名证据目录/；工程资源含对应.meta |
| 下一步 / 依赖与待明确项 | TASK-6.1.0、TASK-6.3.0、TASK-6.2.0、G5、G6（全部资产 AST-002…AST-006）；环境待明确项SRC-004 |

## 目标

场景雏形 / 组件与比例，形成可检查的工程、全部资产导入映射、Prefab/粒子材质、测试对象与脚本、Assets/Scenes/SakuraTown.unity、LAY-001 目标版本1.0.0、测试证据。

## 输入基线

| 对象 | 路径 | 文档版本 | 产物 / 工程基线版本 | 来源 SRC |
| --- | --- | --- | --- | --- |
| 当前规格 | ../spec.md | 2.0.0 | 不适用 | SRC-003 |
| 模板及规则基准 | ../sources.md | 1.0.0 | 不适用 | SRC-002 |
| 前置任务详情 | TASK-6.1.0.md | 1.0.0 | 尚无产物 | SRC-003 |
| 前置任务详情 | TASK-6.3.0.md | 1.0.0 | 尚无产物 | SRC-003 |
| 前置任务详情 | TASK-6.2.0.md | 1.0.0 | 尚无产物 | SRC-003 |
| 设计参考说明 | ../references/sakura-town-设计基准-b01.md | 1.0.0 | 参考图尚未生成 | SRC-003 |
| 资产详情 | ../assets/AST-002.md | 1.0.0 | 尚未制作 | SRC-003 |
| 资产详情 | ../assets/AST-003.md | 1.0.0 | 尚未制作 | SRC-003 |
| 资产详情 | ../assets/AST-004.md | 1.0.0 | 尚未制作 | SRC-003 |
| 资产详情 | ../assets/AST-005.md | 1.0.0 | 尚未制作 | SRC-003 |
| 资产详情 | ../assets/AST-006.md | 1.0.0 | 尚未制作 | SRC-003 |

## 依赖关系

| 前置 TASK / 工程约束 / 用户目标 | 前置结果或所需条件 | 前置节点确认对象及版本 | 有效范围 / SRC |
| --- | --- | --- | --- |
| [TASK-6.1.0.md](TASK-6.1.0.md) 1.0.0 | 前置交付及关联CHK通过 | 所需节点：G5、G6 | 尚无有效确认；见 ../sources.md |
| [TASK-6.3.0.md](TASK-6.3.0.md) 1.0.0 | 前置交付及关联CHK通过 | 所需节点：G5、G6 | 尚无有效确认；见 ../sources.md |
| [TASK-6.2.0.md](TASK-6.2.0.md) 1.0.0 | 前置交付及关联CHK通过 | 所需节点：G5、G6 | 尚无有效确认；见 ../sources.md |

## 执行内容

1. 核实输入版本、前置任务检查和所需节点确认；按上表范围执行“场景雏形 / 组件与比例”。
2. 按下表验收，登记实际产物与证据，在分配的交接报告中提交结果。

## 交付物

| 交付对象 | 预期输出路径 | 目标产物版本 / 格式 |
| --- | --- | --- |
| 工程、全部资产导入映射、Prefab/粒子材质、测试对象与脚本、Assets/Scenes/SakuraTown.unity、LAY-001 目标版本1.0.0、测试证据 | 预期：unity/；handoffs/sakura-town-场景雏形-b01-TASK-7.1.0.md | 1.0.0；专业格式与尺寸见关联资产及spec.md |

## 验收标准

| CHK | 检查对象 | 方法与通过条件 | 审核详情 |
| --- | --- | --- | --- |
| CHK-009 | REQ-002、REQ-003 / AST-002、AST-003、AST-004、AST-005、AST-006 | 全部资产导入并逐项检查，Prefab及URP材质无缺失，Unity导入与C#编译无错误；Play Mode使用CharacterController测试胶囊，基准高1.6m、半径0.25m、center.y=0.8，按0.75/1/1.5倍缩放同步尺寸、中心与stepOffset，沿主通路及建筑和边界执行Move并处理接地，不穿透，主通路≥2m；报告参数与路线，交付场景无测试对象 | [../reviews/sakura-town-全阶段-b01.md](../reviews/sakura-town-全阶段-b01.md) 1.0.0 |
| CHK-010 | REQ-002、REQ-003 / AST-002、AST-003、AST-004、AST-005、AST-006 | LAY-001 1.0.0与参考比例一致，1.6m标尺合理 | [../reviews/sakura-town-全阶段-b01.md](../reviews/sakura-town-全阶段-b01.md) 1.0.0 |
| CHK-026 | REQ-002 / 场景级 | 包恢复：manifest.json与packages-lock.json一致，所需包恢复成功，无缺包错误 | [检查计划](../reviews/sakura-town-全阶段-b01.md) 1.0.0 |
| CHK-027 | REQ-002 / 场景级 | C#编译：Editor编译完成，无C#错误 | [检查计划](../reviews/sakura-town-全阶段-b01.md) 1.0.0 |
| CHK-028 | REQ-002 / 场景级 | 资源引用：全部AST导入尺度、轴向、材质、贴图与Prefab引用正确 | [检查计划](../reviews/sakura-town-全阶段-b01.md) 1.0.0 |

## 实际结果与证据

| 对象 | 实际文件路径 | 产物版本 | 检查报告及文档版本 / 结论 | 交接报告及文档版本 |
| --- | --- | --- | --- | --- |

未完成事项：未派发、未执行；前置产物、节点确认及制作能力尚未具备。
