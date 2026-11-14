# 美术场景 SDD 流程包

版本：1.0.1

从规格、参考图到可验收的 Unity 场景，覆盖 HD-2D 与 HD-3D 路线。先确认规格，再编写并审核提示词，生成并确认参考图，随后确认成品资产、场景雏形和完整布局；完整布局经 G8 确认后进入渲染与交互。

## 开始使用

1. 在 TRAE 中打开本仓库根目录，进入内置 Agent 会话。
2. 输入场景目标，例如：

   ```text
   /art-start sakura-town 制作可漫游的日式小镇，HD-3D，Unity 2021 LTS 与 URP；先编写镜头、设备预算等规格，确认后制作参考图。
   ```

   或：

   ```text
   /art-start forest-path 用 Unity URP 2D 制作横向探索的 HD-2D 森林小径，使用二维分层、瓦片与四方向角色。
   ```

3. 工作单元默认建立在 `scenes/<scene-id>/`，Unity 工程位于其 `unity/`。流程先补齐规格并提交 G0 审阅，等待用户确认。
4. 确认规格后，流程编写提示词并提交 G1 人工审核，通过后生成平面设计图并提交 G2 人工审核，再生成参考图并准备 G3 审阅材料；也可用 `/art-reference <scene-id>` 指定参考图阶段。
5. 用 `/art-status <scene-id>` 查看阶段与下一步；继续时使用 `/art-start <scene-id>`。

本包包含流程配置、模板和填写示例。首次制作时核实图像生成、Blender、Unity Editor 与目标平台 Build Support，并登记准确 Editor 版本、管线、Renderer 和包版本。Unity 工程与 Player 在实际制作任务中生成。

配置位于项目 `.trae/`。当前会话新增的配置可能需要新会话或重新打开项目才能识别；若命令或 Skill 尚未显示，可直接要求内置 Agent 读取 `.trae/commands/art-start.md`。调度方式见 [统筹技能](../.trae/skills/art-sdd-workflow/SKILL.md)。

## 常用命令

| 命令 | 用途 |
| --- | --- |
| `/art-start <id>` | 新建、恢复并推进流程 |
| `/art-reference <id>` | 按已确认规格编写提示词，依次完成 G1 提示词与 G2 平面设计图审核后制作参考图并准备 G3 |
| `/art-assets <id>` | 资产规划与 TASK 优先级、G4、按优先级拆图、G5、按优先级制作全部资产与 G6 资产检查 |
| `/art-build <id>` | 组件、雏形、G7、完整布局和 G8 布局确认 |
| `/art-lookdev <id>` | 材质、灯光、二维调色与后期 |
| `/art-play <id>` | 粒子、角色、碰撞和相机 |
| `/art-review <id> [阶段]` | 阶段或最终验收 |
| `/art-status <id>` | 读取当前进度 |
| `/art-change <id> <改动>` | 更新规格并安排受影响项重做 |

可用工作单元路径代替 ID。上下文唯一时可省略；有多个场景时明确指定。

## 文件怎么分工

| 类型 | 职责 | 位置 |
| --- | --- | --- |
| 规则 | 所有入口共同遵守的状态、确认、证据和写入约束 | [art-sdd.md](../.trae/rules/art-sdd.md) |
| command | 接收意图并选择流程入口 | [commands](../.trae/commands/) |
| Agent | 确定谁负责、能写哪里、如何交接 | [agents](../.trae/agents/) |
| Skill | 专业制作方法和阶段检查 | [skills](../.trae/skills/) |
| documents | 配置导航与维护用法 | [配置导航](../.trae/documents/README.md) |
| 模板 | 单个场景的规格与过程记录 | [templates](../references/art-sdd/templates/) |

阅读 [完整流程](workflow.md)；参考 [二维示例](../references/art-sdd/examples/hd2d-layered/spec.md) 和 [三维示例](../references/art-sdd/examples/hd3d-town/spec.md)。示例只演示记录方式，所有制作产物均为预期路径，尚未生成或验收。

场景工作单元中的 `tasks.md` 用于查看整体排期，直属 `tasks/` 用于查阅各项 TASK 执行文档。具体记录与维护方式见 [TASK 执行文档](../.trae/rules/art-sdd.md#task-执行文档)。

任务编号、阶段、步骤和文档版本的对应方式见 [TASK 编号与修订](../.trae/rules/art-sdd.md#task-编号与修订)。两套示例按该规则展示完整排期。

## 在其他工程使用

一起复制 `.trae/` 中本流程的规则、命令、角色、技能和说明，以及 `docs/README.md`、`docs/workflow.md` 与 `references/art-sdd/` 配套资料。继续制作已有场景时，再携带对应 `scenes/<scene-id>/` 和外置 Unity 工程，工程文件范围按 [共享规则](../.trae/rules/art-sdd.md#unity-工程契约)。目标已有配置时合并对应文件，并在场景规格中更新工程路径。

黏土技能可单独复制 `unity-clay-render-options/` 目录（包含参数参考）到目标项目技能目录，按 [技能说明](../.trae/skills/unity-clay-render-options/SKILL.md) 实现并验证。
