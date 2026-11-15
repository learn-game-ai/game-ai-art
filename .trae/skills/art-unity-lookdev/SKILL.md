---
name: art-unity-lookdev
description: 调校 Unity 场景整体视觉；在既定布局和镜头下调整材质、灯光、二维调色或后期时使用，单独处理黏土组件参数用 art-unity-clay-render-options
---

# 渲染与风格

仅用于 `unity-blender` 或独立 Unity 调校。先读取 [Unity 契约](../../rules/art-unity.md)，实际 Editor 操作按 UNI-001；抖音模式由角色路由到 `art-douyin-creation`。

公共入口：[rules.md](../../rules/rules.md)。专项使用按 CFG-012，以用户指定范围为输入；场景流程按 ART-101、ART-126–ART-129 核对前置、固定 TASK 及输入版本。

记录接入：读取当前 `spec.md`、`sources.md`、分配的 `tasks/<TASK-ID>.md` 及关联资产、参考、布局和检查详情。输出写入已分配工程路径，最终参数、同镜头对照和检查证据随 `handoffs/` 报告交付；按 ART-154–ART-170 提供版本、实际路径及来源/修订草案，由主 Agent 合并共享正式记录。

上述记录接入用于场景流程；专项使用读取用户指定的现有资料，并将产物及检查结果交付到授权位置。

## 输入

规格、G3 风格与 G8 已确认完整布局、固定镜头、场景工程、渲染器和设备预算。

## 执行

1. 保存同镜头调整前画面及当前参数，确认场景可运行且布局匹配。
2. **2D**：先调色板、层间明暗与视觉重心。URP 2D Renderer 需要受光时使用 Sprite-Lit 与 Light 2D；不受光图层使用 Sprite-Unlit，按需求配置 Shader Graph 或 Volume。像素资源核对 Point 过滤与缩放，分层模糊按明确方案实现。
3. **3D**：先 Lighting 环境与主 Directional Light，再阴影、曝光、色调映射，最后按当前管线启用烘焙 GI、探针、AO、Bloom 或景深。核实相机后期、Volume Layer Mask、Renderer Feature 与质量档位；Built-in/HDRP 使用各自支持方案。
4. 需要柔和黏土组件时，读取 `.trae/skills/art-unity-clay-render-options/SKILL.md`；组件材质参数与全局灯光分开调试。
5. 一轮只调整能归因的一组参数，保存前后对照和最终值。检查主体、轮廓、材质区分、窗灯和阴影，不只比较总体亮度。
6. 在 Game 视图和目标 Player 复查透明、投影、景深焦点与色彩空间，检查 Shader 变体、材质兼容性和性能，保留已确认布局。

## 输出

材质/灯光/环境/Shader 文件、参数记录、同镜头前后截图，以及实际启用效果和引擎支持依据。

## 专业检查

不同实例无串色；反复调参无累计偏差；关闭效果能恢复；主体清晰且没有过曝/黑块/透明排序问题；性能指标与规格对齐。
