# 开发模式指南

版本：1.0.0

同一套 `art-*` 命令支持 `unity-blender` 和 `douyin-game-creator`。模式决定工程、资产制作工具与运行验证方式；HD-2D/HD-3D 决定视觉路线。选择与切换规则统一见 [BCK](../.trae/rules/art-backends.md)。

## 开始制作

1. 选择开发工具并描述目标：

   ```text
   /art-start sakura-town --backend unity-blender HD-3D 日式小镇，先编写规格
   /art-start island --backend douyin-game-creator 可漫游海岛，先编写规格
   ```

   也可以自然语言说明“使用 Unity + Blender”或“使用造世界”。`--backend` 是 Agent 命令参数约定，不是可执行脚本。
2. 核实所选模式的环境，完成规格中的“开发模式与环境”；确认 G0 后按 [完整流程](workflow.md) 推进。
3. 用 `/art-status <scene-id>` 查询模式、任务和证据；用 `/art-start <scene-id>` 沿用已登记模式恢复。
4. 更换工具时使用 `/art-change <scene-id> 切换为 douyin-game-creator，先分析迁移影响`；先查看影响清单，再按受影响范围推进。

## 工具准备

| 模式 | 所需工具 | 实际交付 |
| --- | --- | --- |
| Unity + Blender | 当前可用的 `unity-skills`、Unity Editor；按资产任务需要 Blender；构建需要目标 Build Support | 可编辑源资产、导出、Unity 工程与入口 Scene、Player 和证据 |
| 抖音创作 | 当前可用的 `douyin-game-creator` 技能与 `douyin-world` CLI，目标项目及操作权限 | 实际源码或来源资源标识、Map/WPrefab 与实例映射、可取得的导出、运行入口与证据 |

图像能力按参考图和二维资产任务单独核实。专业技能名称不等于工具已经安装；执行前按 BCK-008 获取实际可用性。

Unity 配置采用 [Unity 契约](../.trae/rules/art-unity.md)。抖音生成模式、质量步骤和费用流程由执行时读取的外部技能负责，场景规格只记录实际选择和范围。

## 共用记录与工具差异

```mermaid
flowchart TD
    U[用户目标与开发模式] --> S[规格与参考]
    S --> P[资产规划与任务]
    P --> R[按模式选择角色技能]
    R --> UB[Unity + Blender 专业技能]
    R --> DY[抖音适配技能]
    DY --> CLI[douyin-game-creator / 公开 CLI]
    UB --> E[按模式采集运行与交付证据]
    CLI --> E
    E --> A[统一审核、交接与变更记录]
```

角色到技能的映射在 [.trae/agents/](../.trae/agents/) 维护，模式能力和五层验收映射在 [BCK](../.trae/rules/art-backends.md#验收映射) 维护。

例如一项房屋资产：Unity 路线记录 `.blend → FBX → Prefab → Scene`；抖音路线按实际制作方式记录源码或来源资源 ID、WPrefab/Map 和场景实例。两者共用同一个 AST 详情结构。

## 旧场景恢复

已有模式字段时直接沿用；旧 Unity 场景在规格和真实工程可唯一证明时由制作入口补登记，不移动已有工程。无法证明模式时先补齐信息。状态入口始终只读。

模式切换影响工程入口、资源格式、材质、输入与证据。迁移计划列出可直接复用的参考和资产、需要转换或重做的内容以及失效检查；不把旧模式的运行通过结论复制到新模式。

## 配置验收与制作验收

本仓库的流程配置检查只能证明文档、路由和契约一致。实际制作还需当前模式工具执行、目标入口启动、同镜头画面和设备性能证据。具体环境与未验证项记录在场景任务及审核报告。
