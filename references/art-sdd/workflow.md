# 美术场景制作流程

主 Agent 使用 `art-sdd-workflow` 维护阶段与交接。共同规范见 [共享规则](../../.trae/rules/art-sdd.md)，每项任务使用同一套 [模板](templates/)。

## 顺序与分支

```mermaid
flowchart TD
    A[需求与环境] --> B[编写规格]
    B --> G0{G0 用户确认规格}
    G0 --> R[制作参考图]
    R --> G1{G1 用户确认参考图}
    G1 --> C[资产拆解与任务规划]
    C --> D{制作路线}
    D --> E[HD-2D 图层、瓦片、精灵样件]
    D --> F[HD-3D 正交视图、模型样件]
    E --> G2{G2 用户确认}
    F --> G2
    G2 --> H[批量资产与检查]
    H --> I[Unity Prefab 与场景雏形]
    I --> G3{G3 用户确认}
    G3 --> J[完整布局]
    J --> K[渲染与交互]
    K --> L[Player 构建、设备验收与交付]
```

## 每阶段的交付

| 阶段 | 输入 | 负责人 | 产物 | 结束条件 / 下一步 |
| --- | --- | --- | --- | --- |
| 规格 | 用户目标、教程、工程约束 | art-planner | 规格草案、REQ 与验收标准 | 检查完成后提交 G0，用户确认后进入参考图阶段 |
| 参考图 | G0 已确认规格、参考来源 | art-image-artist | 提示词、参考图、视觉对照 | 构图与风格匹配，准备 G1 |
| 资产规划 | G1 基准 | art-planner + art-image-artist | AST 清单、任务、二维分层或原视角/正交输入 | 每项有尺寸、预算、输出与样件范围 |
| 代表样件 | 已拆解输入、样件任务 | art-image-artist 或 art-modeler | 代表贴图/模型、技术报告、同镜头预览 | 专业检查完成，准备 G2 |
| 批量资产 | G2 样件标准 | 对应制作角色 | 全量资源与逐项报告 | 每个 AST 的制作检查通过 |
| 场景雏形 | 样件与资源、组件参数 | art-scene-builder | Unity 工程、Prefab、Scene、布局与通路证据 | 导入与 Play Mode、比例与路线可审阅，准备 G3 |
| 完整布局 | G3 布局基准、批量资产 | art-scene-builder | 完整场景与碰撞 | 地标、尺度、遮挡、通路符合规格 |
| 渲染 | 固定镜头、参考、场景 | art-lookdev-artist | 灯光/调色/材质与前后对照 | 同镜头风格检查、性能复查 |
| 交互 | 交互规格、角色/粒子资源 | art-interaction-builder | 粒子、角色、相机 | 操作、碰撞、首帧和边界验证 |
| 验收 | 完整工程、规格与产物 | art-reviewer | Player 构建与启动、分层证据、修复项、验收报告 | 全部适用 CHK 通过后由主 Agent 交付 |

二维分支使用 SpriteRenderer、Grid/Tilemap、Collider2D 和正交 Camera；三维分支使用模型 Prefab、Renderer、Collider 和光照。路线名称沿用教程，组件体系与渲染管线以规格为准。

Unity 组装从代表资产导入开始，先验证尺度、材质和 `.meta` 引用，再形成可复用 Prefab，最后扩展 Scene。渲染阶段按 2D Renderer 或三维管线配置灯光与后期；交互阶段接入输入、Animator、物理、Particle System 和相机。最终验收分别覆盖 Editor 导入/Play Mode、目标 Player 构建与启动、实际画面和设备性能。工程契约见共享规则，操作步骤见 [组装技能](../../.trae/skills/art-unity-assembly/SKILL.md)。

## 四次审阅

G0 看规格，G1 看参考图，G2 看代表资源，G3 看空间关系。各节点的必备材料、推进范围和确认记录统一见 [制作规则](../../.trae/rules/art-sdd.md#四个确认点)，填写方式见 [decisions 模板](templates/decisions.md)。

## 角色与技能

[统筹技能](../../.trae/skills/art-sdd-workflow/SKILL.md#调度表)维护阶段与角色的路由；各[角色文件](../../.trae/agents/)列出对应技能和专属写入范围。维护配置时从[配置导航](../../.trae/documents/README.md)进入。

## 一次资产交接

以三维示例的 `AST-002` 房屋为例：主 Agent 将规格 v1、房屋原视角和正交图 v1、`TASK-003`、`assets/AST-002/` 写入派发信息；建模角色产出 blend、FBX、贴图和预览，并在独立 handoff 中报告三角面、材质、尺寸及导出设置。审阅角色检查后提交报告。主 Agent 汇总资产清单、检查结论和任务状态，再准备 G2。这里描述的是操作顺序，示例没有实际模型或确认记录。

## 恢复与变更

`/art-start` 从正式记录与已有会话确认恢复，先找出当前可执行任务，保持产物版本与人工调整。`/art-change` 按共享规则追踪影响；例如只改房屋外墙色，应检查房屋材质、使用该材质的实例和画面对照，其他贴图、角色动画不自动重做。若改动影响 G0 规格，先确认修订规格，再更新参考图；涉及 G1 色板或 G2 样件标准时重审相应范围，G3 布局未受影响时保留有效。
