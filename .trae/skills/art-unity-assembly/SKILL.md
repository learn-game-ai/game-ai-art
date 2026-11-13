---
name: art-unity-assembly
description: 将资产组装为 Unity 场景；导入资源、制作 Prefab、搭建雏形或扩展布局时使用，包含二维视差瓦片和三维模型碰撞
---

# Unity 组装

先读取共享规则：`.trae/rules/art-sdd.md`（路径以工作区根目录为准）。

## 输入

规格、资产清单与实际文件、布局参考、组件参数、现有 Unity 工程、TASK 可写范围。

## 执行

1. 按共享规则核对 Editor、管线、Renderer、包与工程目录。新工程用已安装的匹配模板初始化；通过编辑器或已验证的 Editor 脚本创建资源，不手写未验证的 Scene/Prefab YAML。
2. 根据组件体系读取 [二维组装](references/2d.md) 或 [三维组装](references/3d.md)；混合场景分别配置。将代表资源导入 `Assets/Art/<AST-ID>/`，检查 Importer、材质、尺度和 Console。
3. 为代表资产建立 Prefab 根对象、Visual 子对象和碰撞组件，验证换资源、缩放、Pivot 与实例独立参数。模型 Prefab 外包可编辑 Prefab，差异用 Variant 或明确的实例 Override。
4. 放置地面、主要地标、角色尺度标尺与活动 Camera，保存入口 Scene。登记对象路径、关键 Transform、布局版本与用户手动调整；保持重开场景后结果一致。
5. 在 Play Mode 检查比例、遮挡、通路、碰撞与 Game 视图截图，形成 G7 材料；完整布局按已确认雏形扩展 Prefab 实例，保存完整布局版本，复查地标、尺度、遮挡、通路与碰撞，收集关键镜头截图及规格与雏形对照，形成 G8 材料。
6. 为渲染和交互标明接入 GameObject、组件与序列化字段，配置入口场景的构建列表或 Build Profile；准备后续 Player 构建所需配置。

## 输出与检查

输出 Prefab、Scene、Importer 设置及 `.meta`、布局记录、截图和导入/Play Mode 结果。验证无 Missing Script、Missing Reference 或材质丢失，重导入不丢引用，Prefab 实例参数独立，缩放后视觉与碰撞同步，相机与布局基准一致。
