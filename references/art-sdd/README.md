# 美术场景 SDD 流程包

从规格、参考图到可验收场景，覆盖教程的 HD-2D 与 HD-3D 路线。先确认视觉方向，再确认代表资产，最后确认场景雏形；后续制作按已确认规格推进。

## 开始使用

1. 在 TRAE 中打开 `/Users/bytedance/Documents/aiwork` 作为项目根目录，进入内置 Agent 会话。
2. 输入场景目标，例如：

   ```text
   /art-start sakura-town 制作可漫游的日式小镇，HD-3D，Godot 4；先确定镜头、设备预算与参考图。
   ```

   或：

   ```text
   /art-start forest-path 制作横向探索的 HD-2D 森林小径，使用二维分层、瓦片与四方向角色。
   ```

3. 工作单元默认建立在 `sdd/art-sdd/scenes/<scene-id>/`。流程会补齐规格，制作参考图并准备 G1 审阅材料。
4. 用 `/art-status <scene-id>` 查看阶段与下一步；继续时使用 `/art-start <scene-id>`。

本包仅包含流程配置、模板和填写示例。首次制作时核实当前会话可用的图像生成、Blender 和 Godot 能力，并记录实际引擎版本与渲染器。

配置位于项目 `.trae/`。当前会话新增的配置可能需要新会话或重新打开项目才能识别；若命令或 Skill 尚未显示，可直接要求内置 Agent 读取 `.trae/commands/art-start.md` 和 `.trae/skills/art-sdd-workflow/SKILL.md`。Subagent 由内置 Agent 调用，不能彼此嵌套调用；不可调度时由主 Agent 读取对应角色与 Skill 顺序执行并注明执行方式。

## 常用命令

| 命令 | 用途 |
| --- | --- |
| `/art-start <id>` | 新建、恢复并推进流程 |
| `/art-reference <id>` | 规格对应的参考图与 G1 |
| `/art-assets <id>` | 拆解、样件、G2 和批量资产 |
| `/art-build <id>` | 组件、雏形、G3 和完整布局 |
| `/art-lookdev <id>` | 材质、灯光、二维调色与后期 |
| `/art-play <id>` | 粒子、角色、碰撞和相机 |
| `/art-review <id> [阶段]` | 阶段或最终验收 |
| `/art-status <id>` | 读取当前进度 |
| `/art-change <id> <改动>` | 更新规格并安排受影响项重做 |

可用工作单元路径代替 ID。上下文唯一时可省略；有多个场景时明确指定。

## 文件怎么分工

| 类型 | 职责 | 位置 |
| --- | --- | --- |
| 规则 | 所有入口共同遵守的状态、确认、证据和写入约束 | [art-sdd.md](../../.trae/rules/art-sdd.md) |
| command | 接收意图并选择流程入口 | [commands](../../.trae/commands/) |
| Agent | 确定谁负责、能写哪里、如何交接 | [agents](../../.trae/agents/) |
| Skill | 专业制作方法和阶段检查 | [skills](../../.trae/skills/) |
| 模板 | 单个场景的规格与过程记录 | [templates](templates/) |

阅读 [完整流程](workflow.md)；参考 [二维示例](examples/hd2d-layered/spec.md) 和 [三维示例](examples/hd3d-town/spec.md)。示例只演示记录方式，所有制作产物均为预期路径，尚未生成或验收。

## 迁移

一起复制 `.trae/rules/art-sdd.md`、9 个 `art-*.md` 命令、7 个 `art-*.md` 角色、10 个 `art-*` Skill、完整 `godot-clay-render-options` Skill，以及 `sdd/art-sdd/`。目标工程已有配置时合并对应文件，并在场景规格中更新工程路径。

黏土技能的 `assets/godot/.gdignore` 应保留在技能包内；部署进 Godot 时仅复制其 `templates/` 与 `shaders/`。本地教程无需随包复制，出处保留在 [来源与调整](source-notes.md)。
