# .trae 配置导航

本目录包含美术场景 SDD 的命令、角色、技能和共享规则，支持 Unity 二维与三维场景制作。

## 目录职责

| 目录 | 内容 | 阅读入口 |
| --- | --- | --- |
| [commands/](commands/) | 9 个命令，定义用户意图、参数和流程入口 | [art-start](commands/art-start.md) |
| [agents/](agents/) | 7 个角色，定义职责、输入、可写范围、交付对象和所用技能 | [art-planner](agents/art-planner.md) |
| [skills/](skills/) | 11 个技能，定义流程统筹、专业执行步骤和检查方法 | [art-sdd-workflow](skills/art-sdd-workflow/SKILL.md) |
| [rules/](rules/) | 公共约束、配置维护规则和场景制作契约 | [公共规则入口](rules/rules.md) |

## 命令入口

| 命令 | 用途 |
| --- | --- |
| [art-start](commands/art-start.md) | 新建或恢复场景，推进当前阶段 |
| [art-reference](commands/art-reference.md) | 制作平面设计图与场景参考图 |
| [art-assets](commands/art-assets.md) | 规划资产、拆图和制作资产 |
| [art-build](commands/art-build.md) | 搭建 Unity Prefab、场景雏形与完整布局 |
| [art-lookdev](commands/art-lookdev.md) | 调整材质、灯光、二维调色与后期 |
| [art-play](commands/art-play.md) | 接入粒子、角色、碰撞和相机交互 |
| [art-review](commands/art-review.md) | 审阅指定阶段或完整场景 |
| [art-status](commands/art-status.md) | 查询阶段、任务、确认与下一步 |
| [art-change](commands/art-change.md) | 登记规格变更并分析影响 |

命令路由、角色调度和结果合并集中在 [流程统筹技能](skills/art-sdd-workflow/SKILL.md)。角色与专业技能的对应关系见各角色文件。

## 角色入口

- [场景规划](agents/art-planner.md)：规格、资产规划、任务拆分与变更影响分析。
- [图像制作](agents/art-image-artist.md)：设计图、参考图、拆图与二维资产。
- [三维建模](agents/art-modeler.md)：Blender 建模、材质与 Unity 资源导出。
- [场景搭建](agents/art-scene-builder.md)：资源导入、Prefab、布局与碰撞。
- [渲染调校](agents/art-lookdev-artist.md)：材质、灯光、调色与后期。
- [场景交互](agents/art-interaction-builder.md)：粒子、动画、移动与相机。
- [场景审阅](agents/art-reviewer.md)：资产和场景检查、验收与修复建议。

## 技能入口

| 工作内容 | 技能 |
| --- | --- |
| 流程统筹 | [art-sdd-workflow](skills/art-sdd-workflow/SKILL.md) |
| 场景规格 | [art-scene-spec](skills/art-scene-spec/SKILL.md) |
| 设计图与参考图 | [art-reference-design](skills/art-reference-design/SKILL.md) |
| 资产规划与拆图 | [art-asset-breakdown](skills/art-asset-breakdown/SKILL.md) |
| 二维资产 | [art-2d-assets](skills/art-2d-assets/SKILL.md) |
| 三维资产 | [art-3d-modeling](skills/art-3d-modeling/SKILL.md) |
| Unity 组装 | [art-unity-assembly](skills/art-unity-assembly/SKILL.md) |
| 黏土材质组件 | [unity-clay-render-options](skills/unity-clay-render-options/SKILL.md) |
| 视觉调校 | [art-lookdev](skills/art-lookdev/SKILL.md) |
| 场景交互 | [art-interaction](skills/art-interaction/SKILL.md) |
| 阶段审阅与验收 | [art-scene-review](skills/art-scene-review/SKILL.md) |

技能附带参考：[二维组装](skills/art-unity-assembly/references/2d.md)、[三维组装](skills/art-unity-assembly/references/3d.md)、[黏土材质选项](skills/unity-clay-render-options/references/render-options.md)。

## 规则入口

| 文件 | 定义内容 |
| --- | --- |
| [rules.md](rules/rules.md) | 公共规则导航与适用对象 |
| [constitution.md](rules/constitution.md) | 通用约束、语言表达和文档管理规则 |
| [art-config.md](rules/art-config.md) | 配置职责、维护方式与检查要求（CFG） |
| [art-sdd.md](rules/art-sdd.md) | 场景制作、Unity 工程、阶段确认、任务和证据契约（ART） |

维护本目录时，从 [配置维护规则](rules/art-config.md) 开始；场景阶段与确认要求见 [场景共享规则](rules/art-sdd.md#确认点)，执行步骤见 [流程统筹技能](skills/art-sdd-workflow/SKILL.md#正常推进)。
