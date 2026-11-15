---
name: art-unity-clay-render-options
description: 在 Unity Prefab 中实现或调整柔化、窗灯、立牌染色、外墙染色、光泽与投影六个黏土材质选项；用于组件材质处理，全局灯光和后期使用 art-unity-lookdev
---

# Unity 黏土组件参数

仅用于 Unity 资源，采用 [Unity 契约](../../rules/art-unity.md) 和 UNI-001；不作为抖音模式的材质实现要求。

公共入口：[rules.md](../../rules/rules.md)。专项使用按 CFG-012，以目标工程、管线与用户指定范围为输入；场景流程按 ART-101、ART-126–ART-129 核对前置、固定 TASK 及输入版本。本技能提供制作规范，实施时在目标工程生成并验证组件。

记录接入：读取当前 `spec.md`、`sources.md`、分配的 `tasks/<TASK-ID>.md` 及关联资产、组件和检查详情。输出写入已分配工程路径，六项参数、材质角色映射、对照与证据随 `handoffs/` 报告交付；按 ART-154–ART-170 提供版本、实际路径及来源/修订草案，由主 Agent 合并共享正式记录。

上述记录接入用于场景流程；专项使用读取用户指定的现有资料，并将产物及检查结果交付到授权位置。

## 执行

1. 读取 [参数与验证](references/render-options.md)，核实目标 Shader 的属性、关键字、材质槽和贴图通道；先建立外墙、窗玻璃、灯板、植被和立牌的显式角色映射。
2. 按现有架构创建或扩展 C# MonoBehaviour，以序列化字段暴露六项参数；默认适配 URP Lit/Unlit，其他管线建立独立适配，不能直接套用同一属性表。
3. 保存原始材质引用与参数，每次从基准重算。颜色/浮点值可用 MaterialPropertyBlock，但先验证目标 Shader 和合批行为；Shader、关键字或透明模式变化使用受组件管理的独立材质实例，不改共享源材质。
4. 正确处理 OnEnable、参数刷新与 OnDisable/OnDestroy 的恢复和材质释放；编辑器预览遵守编辑模式对象生命周期，不因反复刷新累积材质实例。需要持久化的材质资源通过编辑器显式保存。
5. 在同一 Prefab 的两个实例上验证开关、连续调参、重开场景及 Play Mode 退出；记录适配 Shader、参数与限制。

## 输出

组件与 Prefab、必要材质/Shader、角色映射、参数说明和同镜头对照；分别报告静态、运行、画面与性能结果。
