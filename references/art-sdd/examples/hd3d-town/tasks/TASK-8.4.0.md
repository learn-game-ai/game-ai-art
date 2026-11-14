# 示例：sakura-town · TASK-8.4.0 · 验收 / 构建与全量复查

版本：1.0.0

采用 T-02–T-12、ART-120–ART-129、ART-130–ART-146、ART-152–ART-155。

| 项目 | 内容 |
| --- | --- |
| 固定 TASK 编号 | TASK-8.4.0 |
| 状态 | 待开始 |
| 阻塞标识 / 所需条件 | 无 / 未实际派发 |
| 状态事件 / 来源或证据 | 历史示例任务迁移，未发生派发或启动；SRC-001 |
| 归属节点 | G8 |
| 当前执行阶段 | 验收 |
| 执行步骤 | 验收 / 构建与全量复查 |
| REQ / AST | REQ-001、REQ-002、REQ-003、REQ-004、REQ-005、REQ-006 / 场景级 |
| Agent / Skill | art-reviewer / art-scene-review |
| 优先级 | 不适用 |
| 排序依据 | 阶段依赖 |
| 本次可写范围 | reviews/；预期 handoffs/sakura-town-验收-b01-TASK-8.4.0.md 及同名证据目录/；工程资源含对应.meta |
| 下一步 / 依赖与待明确项 | TASK-8.3.0、G8；环境待明确项SRC-004 |

## 目标

验收 / 构建与全量复查，形成可检查的Player、构建/启动日志、最终报告。

## 输入基线

| 对象 | 路径 | 文档版本 | 产物 / 工程基线版本 | 来源 SRC |
| --- | --- | --- | --- | --- |
| 当前规格 | ../spec.md | 2.0.0 | 不适用 | SRC-003 |
| 模板及规则基准 | ../sources.md | 1.0.0 | 不适用 | SRC-002 |
| 前置任务详情 | TASK-8.3.0.md | 1.0.0 | 尚无产物 | SRC-003 |
| 设计参考说明 | ../references/sakura-town-设计基准-b01.md | 1.0.0 | 参考图尚未生成 | SRC-003 |

## 依赖关系

| 前置 TASK / 工程约束 / 用户目标 | 前置结果或所需条件 | 前置节点确认对象及版本 | 有效范围 / SRC |
| --- | --- | --- | --- |
| [TASK-8.3.0.md](TASK-8.3.0.md) 1.0.0 | 前置交付及关联CHK通过 | 所需节点：G8 | 尚无有效确认；见 ../sources.md |

## 执行内容

1. 核实输入版本、前置任务检查和所需节点确认；按上表范围执行“验收 / 构建与全量复查”。
2. 按下表验收，登记实际产物与证据，在分配的交接报告中提交结果。

## 交付物

| 交付对象 | 预期输出路径 | 目标产物版本 / 格式 |
| --- | --- | --- |
| Player、构建/启动日志、最终报告 | 预期：reviews/；handoffs/sakura-town-验收-b01-TASK-8.4.0.md | 1.0.0；专业格式与尺寸见关联资产及spec.md |

## 验收标准

| CHK | 检查对象 | 方法与通过条件 | 审核详情 |
| --- | --- | --- | --- |
| CHK-015 | REQ-001、REQ-002、REQ-003、REQ-004、REQ-005、REQ-006 / 场景级 | macOS Apple Silicon构建成功，从SakuraTown入口启动，角色/花瓣/碰撞/相机正常，材质与Shader无缺失 | [../reviews/sakura-town-全阶段-b01.md](../reviews/sakura-town-全阶段-b01.md) 1.0.0 |
| CHK-016 | REQ-001、REQ-002、REQ-003、REQ-004、REQ-005、REQ-006 / 场景级 | macOS Player，M1 8GB，1280×720，4房屋6树1地面1角色120粒子；预热10秒采样60秒P95≤16.7ms，纹理≤64MiB，可见tris≤40000 | [../reviews/sakura-town-全阶段-b01.md](../reviews/sakura-town-全阶段-b01.md) 1.0.0 |
| CHK-017 | REQ-001、REQ-002、REQ-003、REQ-004、REQ-005、REQ-006 / 场景级 | blend/FBX/PNG、Unity工程Assets及.meta、Packages锁定文件、ProjectSettings、入口Scene、Player、操作说明和证据齐全，确认版本有效 | [../reviews/sakura-town-全阶段-b01.md](../reviews/sakura-town-全阶段-b01.md) 1.0.0 |

## 实际结果与证据

| 对象 | 实际文件路径 | 产物版本 | 检查报告及文档版本 / 结论 | 交接报告及文档版本 |
| --- | --- | --- | --- | --- |

未完成事项：未派发、未执行；前置产物、节点确认及制作能力尚未具备。
