# 示例：forest-path · 资产清单

规格 v1。全部为预期资源；当前没有实际交付。下列路径以未来工作单元为基准。

| AST | 名称 / 类型 | REQ | 实例数量 | 输入及版本 | 预期输出 | 尺寸 / 锚点 | 路线预算 | 负责人 | 版本 | 状态 | 检查结论 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| AST-001 | 森林参考 / 参考图 | REQ-001 | 1 | spec.md v1 | references/AST-001_forest_v1.png | 1280×720 | PNG RGB | art-image-artist | v1 | 待开始 | 未检查 |
| AST-002 | 远中景 / 图层 | REQ-002、REQ-004 | 2层各1 | AST-001 v1，待制作 | assets/AST-002/AST-002_far_v1.png、AST-002_mid_v1.png | 各2560×720，左上对齐 | 2张 RGBA，水平循环 | art-image-artist | v1 | 待开始 | 未检查 |
| AST-003 | 小径 / 瓦片 | REQ-002、REQ-003 | 最多800格 | AST-001 v1，待制作 | assets/AST-003/AST-003_path_v1.png | 256×256，32px单格 | 8×8，无边距间距 | art-image-artist | v1 | 待开始 | 未检查 |
| AST-004 | 树桩 / 摆件 | REQ-002 | 最多25 | AST-001 v1，待制作 | assets/AST-004/AST-004_stump_v1.png | 96×96，下边缘中心 | 透明 PNG | art-image-artist | v1 | 待开始 | 未检查 |
| AST-005 | 探索者 / 精灵 | REQ-002、REQ-005 | 1 | AST-001 v1，待制作 | assets/AST-005/AST-005_hero_v1.png、frames-v1.md | 192×256，脚底中心 | 3×4帧，单帧64px | art-image-artist | v1 | 待开始 | 未检查 |

代表样件为 AST-002 图层与 AST-003 瓦片：覆盖透明分层、色板、像素密度和循环接缝。G4 通过后制作树桩与角色。

## 独立提示词与拆图输入

G3 基准预期为 spec.md v1、AST-001 森林参考 v1 及固定正交镜头；预算见上表。TASK-003 由 art-planner 编写下列独立提示词，合并后提交 G3A。

| AST | 提示词版本 / 内容或链接 | 视图 / 分层要求 | 拆图预期输出 |
| --- | --- | --- | --- |
| AST-002 | 预期：远中景独立提示词 v1，待规划任务编写 | 远/中景各一层，2560×720，水平循环，补全遮挡背景 | references/AST-002/ |
| AST-003 | 预期：小径独立提示词 v1，待规划任务编写 | 地面与边缘元素输入，供32px瓦片制作 | references/AST-003/ |
| AST-004 | 预期：树桩独立提示词 v1，待规划任务编写 | 独立透明元素，96×96，下边缘中心 | references/AST-004/ |
| AST-005 | 预期：探索者独立提示词 v1，待规划任务编写 | 角色原视角与方向输入，供64px精灵帧制作 | references/AST-005/ |

## 导入与交付

实际交付索引：无。来源：示例计划为按规格原创生成；制作时记录实际工具、输入和使用范围。

预期导入映射：AST-002…AST-005 进入 `unity/Assets/Art/<AST-ID>/`，统一 PPU=32；图层/摆件为 Single，瓦片/角色为 Multiple。Prefab 位于 `unity/Assets/Prefabs/`，使用场景为 `unity/Assets/Scenes/ForestPath.unity`；全部尚未导入，`.meta` 待编辑器生成。
