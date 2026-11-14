# 场景正式记录模板包

本目录包含九份总览或记录模板，以及六类详情模板，覆盖美术场景的规格、来源、任务、参考、资产、提示词、审核与交接。

## 总览与记录模板

| 模板 | 内容 |
| --- | --- |
| [spec.md](spec.md) | 场景目标、环境、视觉与镜头、范围、预算、交互和验收标准 |
| [sources.md](sources.md) | 来源记录、待明确项、节点提交与确认、确认要求调整 |
| [changes.md](changes.md) | 文档修订与变更记录 |
| [references.md](references.md) | 参考资料与详情索引 |
| [tasks.md](tasks.md) | 任务编号、名称、状态与详情链接 |
| [assets.md](assets.md) | 资产总览与详情索引 |
| [prompts.md](prompts.md) | 提示词总览与正文索引 |
| [reviews.md](reviews.md) | 审核范围、基线、状态与结论索引 |
| [handoffs.md](handoffs.md) | 交接输入、产物、报告、接收记录与状态索引 |

## 详情模板

| 模板 | 内容 | 对应总览 |
| --- | --- | --- |
| [references/reference.md](references/reference.md) | 参考资料、版本、用途、来源关联与参考内容 | [references.md](references.md) |
| [tasks/task.md](tasks/task.md) | 任务目标、输入、依赖、执行内容、交付物、验收与实际结果 | [tasks.md](tasks.md) |
| [assets/asset.md](assets/asset.md) | 资产尺度、预算、输入、拆图、预期输出、导入与实际交付 | [assets.md](assets.md) |
| [prompts/prompt.md](prompts/prompt.md) | 输入基线、完整提示词、生成参数、排除项与检查关联 | [prompts.md](prompts.md) |
| [reviews/review.md](reviews/review.md) | 审核对象、CHK 检查项、分层证据、修复复查与审核结果 | [reviews.md](reviews.md) |
| [handoffs/handoff.md](handoffs/handoff.md) | 相关文档、输入基线、实际产物、证据、未完成事项与下一步 | [handoffs.md](handoffs.md) |

## 阅读顺序

1. 阅读 `spec.md` 和 `sources.md`，了解需求字段、来源分类与确认记录结构。
2. 阅读 `tasks.md` 和 `tasks/task.md`，了解任务总览与详情的对应关系。
3. 阅读参考、资产和提示词的总览及详情模板，了解输入、输出与专业参数的关联。
4. 阅读审核与交接模板，了解检查结果、证据、实际产物和后续动作的记录方式。

## 字段说明

- `<场景 ID>`、`<范围>`、`<版本>` 等尖括号内容为填写占位符。
- 模板文档版本标为 `1.0.0`，输入文档、资产与产物版本在各自字段中记录。
- 总览模板通过详情路径和版本关联具体记录，详情模板保存完整内容。
- 详情模板区分预期交付与实际结果，并提供验收标准或检查关联字段。
