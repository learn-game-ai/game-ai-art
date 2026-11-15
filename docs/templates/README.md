# 场景正式记录模板包

版本：2.0.0

本目录包含九份总览或记录模板，以及六类详情模板，两种开发模式使用同一套记录。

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

## 初始化清单

1. 按 ART-001 和 BCK-003 确定场景工作单元及模式。
2. 复制本页“总览与记录模板”列出的九份文件到工作单元；新场景文档自身版本设为 `1.0.0`，模板版本作为输入基线在 sources.md 记录。
3. 建立 `references/`、`tasks/`、`assets/`、`prompts/`、`reviews/`、`handoffs/`、`planning/`。六类详情按实际任务创建，不预造完成结果。
4. 填写规格的公共字段及所选模式环境，未选模式按 BCK-012 处理；模式选择与事实依据集中写入 sources.md。
5. 替换占位符；未知信息登记为待明确，空索引移除示例数据行。TASK 由 CFG-016 项目登记分配，不直接使用模板占位编号。
6. 工程和平台项目在实际组装任务中创建或绑定；复制模板不代表工程或产物已存在。

## 字段说明

- `<场景 ID>`、`<范围>`、`<版本>` 等尖括号内容为填写占位符。
- 模板使用各文件当前版本；初始化后的场景文档、输入文档、资产与产物版本分别记录。
- 总览模板通过详情路径和版本关联具体记录，详情模板保存完整内容。
- 详情模板区分预期交付与实际结果，并提供验收标准或检查关联字段。
