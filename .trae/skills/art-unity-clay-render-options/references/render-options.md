# Unity 黏土参数与验证

版本：1.0.0

公共入口：[rules.md](../../../rules/rules.md)。专项范围按 CFG-012；布局基准、参数交接和分层证据引用 ART-101、ART-158、ART-196。产物登记及交接由所属技能接入当前详情和索引。

六项均为本流程的自定义参数，不是 Unity 内建组件。以下是新组件的默认约定；目标工程已有配方时明确记录差异。

| 参数 | 默认 / 范围 | 行为 |
| --- | --- | --- |
| Soften Materials | false | 开启非金属材质柔化、外墙染色和窗灯处理；关闭时恢复原材质状态 |
| Window Glow | 1，0…2 | 柔化开启时，对窗玻璃/灯板角色设置基于原始配方的 HDR Emission 倍率；不控制真实 Light |
| Plate Tint | 白色 | 对立牌基色相乘，独立于柔化开关；需要无光照效果时选择匹配管线的 Unlit 材质 |
| Facade Tint | 白色 | 柔化开启时，对外墙原始基色相乘；保留基础贴图 |
| Clay Sheen | 0，0…1 | 柔化开启时调节非金属光泽，建议 smoothness = 1 − (clamp(原 roughness, 0.62, 0.82) − 0.15 × 参数) |
| Cast Model Shadows | true | 独立设置模型 Renderer 的 shadowCastingMode；不控制接收阴影、立牌投影或烘焙阴影 |

- URP Lit 常用 `_BaseColor`、`_Smoothness`、`_BumpScale`、`_EmissionColor`；先用 `Material.HasProperty` 核实。贴图参与时核对 smoothness 来源与通道，不能只改标量就认定有效。不同 Shader 的 roughness/smoothness 与镜面工作流分别适配。
- 柔化可降低原始法线强度，但不改变网格几何；金属保留原值。植被透光和树冠体积受光仅在规格需要时另做 Shader Graph/Shader，不自动替换所有透明材质。
- Emission 需匹配关键字与材质配置；Bloom、GI 和真实灯光由全局渲染任务决定。构建中验证变体未被剥离，窗灯发亮不代表已照亮周围对象。
- 外墙与窗灯用 Renderer/材质槽角色配置，不依赖教程模型文件名。三维灯照贴图和 Lightmap UV 不与材质 AO 通道混用。
- MaterialPropertyBlock 可能影响 SRP Batcher；实例材质也有内存与批次数成本。按实例数对比实际 Draw Call/SetPass 和内存，再确定实现方式。
- 检查双实例不串色、连续调参无累积、关闭恢复、Prefab 重载参数保留、无材质泄漏；保留明暗两种环境截图，并在目标 Player 检查透明、窗灯和阴影。
