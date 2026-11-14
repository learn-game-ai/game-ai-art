# 场景正式记录模板包

版本：1.0.1

适用对象：新建或恢复 art 场景工作单元。公共约束见[项目规则入口](../../../.trae/rules/rules.md)；本目录提供字段和初始化用法，不另行定义公共规则。

## 初始化清单

| 模板 | 工作单元目标 | 采用规则 |
| --- | --- | --- |
| [rules.md](rules.md) | rules.md | G-04、CFG-013 |
| [sources.md](sources.md) | sources.md | S-01–S-08、A-06–A-11 |
| [changes.md](changes.md) | changes.md | V-08、V-09、ART-210–ART-218 |
| [spec.md](spec.md) | spec.md | Q-01–Q-08、ART-050–ART-060 |
| [references.md](references.md) | references.md | 宪章文件职责 |
| [tasks.md](tasks.md) | tasks.md | T-01、T-08 |
| [reviews.md](reviews.md) | reviews.md | A-01–A-05 |
| [handoffs.md](handoffs.md) | handoffs.md | H-01–H-07 |
| [prompts.md](prompts.md) | prompts.md | ART-066、ART-067 |
| [assets.md](assets.md) | assets.md | ART-061–ART-065、ART-099 |

1. 将上表十份模板复制到工作单元直属目录，建立 `references/`、`tasks/`、`reviews/`、`handoffs/`、`prompts/`、`assets/`。
2. 按 CFG-016–CFG-020、CFG-026 登记真实 TASK；使用下表详情模板，替换场景、编号、路径和正文占位符。
3. 重算 rules.md 中项目入口相对于工作单元的链接，登记当前规则版本；其他占位路径填写为 CFG-013、ART-003、ART-004 对应的路径。
4. 正式文档自身版本初始化为 `1.0.0`；本包模板版本和输入版本在 sources.md 登记。迁移已有文档采用 V-02–V-04，已有任务标识按 T-05 保留。
5. 索引中的占位行在创建实际详情时替换；尚无记录的索引仅保留表头。逐份填写目标、范围、专业参数和可判定验收标准，完成对应审核。

## 详情与命名

| 模板 | 正式文件名 | 字段职责 |
| --- | --- | --- |
| [references/reference.md](references/reference.md) | references/`<范围>-<用途>-<批次>.md` | 资料、版本、用途与来源关联 |
| [tasks/task.md](tasks/task.md) | tasks/`<TASK-ID>.md` | 固定标识、目标、执行、验收、依赖与结果 |
| [reviews/review.md](reviews/review.md) | reviews/`<范围>-<阶段>-<批次>[-<TASK-ID>].md` | 全部审核基线、CHK 与五类证据 |
| [handoffs/handoff.md](handoffs/handoff.md) | handoffs/`<范围>-<阶段>-<批次>[-<TASK-ID>].md` | 输入、实际结果、未完成项、下一步与接收 |
| [prompts/prompt.md](prompts/prompt.md) | prompts/`<范围>-<用途>-<批次>[-<TASK-ID>].md` | 完整独立提示词与生成参数 |
| [assets/asset.md](assets/asset.md) | assets/`<AST-ID>.md` | 尺度、输入、输出、导入映射与实际交付 |

`<范围>`、`<阶段>`、`<批次>` 采用当前任务的实际标识。仅对应单项任务时使用含完整 `<TASK-ID>` 的命名，按 F-01–F-03；固定任务详情和资产详情以编号识别范围。保留同一文档多个版本时按 F-04 加 `-<文档版本>`，例如 `<范围>-<阶段>-b01-<TASK-ID>-1.0.0.md`。单份现行文档按 ART-163 在原路径增版。产物命名另按 ART-071，字段中分列文档版本与产物版本。

## 旧模板迁移

| 历史文件名 | 当前入口 |
| --- | --- |
| asset-manifest.md | assets.md、assets/asset.md、prompts.md、prompts/prompt.md |
| checklist.md | reviews.md、reviews/review.md |
| decisions.md | sources.md、changes.md；有效选择写入对应业务正文 |
| handoff.md | handoffs.md、handoffs/handoff.md |
| spec.md | 当前 spec.md，专业字段保留 |
| tasks.md | 当前四列 tasks.md 与 tasks/task.md |

旧文件名用于定位已有场景记录的迁移去向；初始化采用上列当前模板。旧字段逐项映射见[字段迁移表](../../../docs/constitution-refactor/references/TASK-9.3.0-template-migration.md)。命令和统筹技能已由 TASK-9.4.0 接入初始化清单。
