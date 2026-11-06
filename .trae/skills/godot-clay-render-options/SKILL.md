---
name: godot-clay-render-options
description: 用于在 Godot 4 的场景组件或 tscn 模板中复用、迁移或调整 Soften Materials、Window Glow、Plate Tint、Facade Tint、Clay Sheen、Cast Model Shadows 六个自定义渲染选项，尤其是柔和黏土材质、建筑窗灯、外墙染色和贴图立牌。适用于组件材质处理，不用于全局灯光、天空或后期风格重做。
---

# Godot 组件渲染选项复用

在 art 场景任务中使用时，先读取共享规则：`.trae/rules/art-sdd.md`（路径以工作区根目录为准）。独立复用组件时直接执行本技能，以目标工程与用户指定范围为输入。

将六个检查器选项接入目标工程，保留实例隔离和可逆调参。这里的参数来自 HD-3D-test 的现有实现，不是 Godot 内建属性组合，也不依赖原工程仍在本机。

本项目副本来自 `references/教程资源/AI游戏美术/HD-3D游戏场景/godot-clay-render-options/`。保留原始源码快照，说明已适配 TRAE；目标工程的运行结果需要实际验证。

## 资源与接入方式

- 先读 [参数规则](references/render-options.md)，确定依赖、默认值、材质匹配和效果边界。
- 实施时读 [迁移与验证](references/porting.md)。目标已有组件脚本时，将渲染部分合入现有生命周期；目标需要完整模型／贴图组件时，可复制附带模板。
- [assets/godot](assets/godot/) 是可复制的源码快照：`templates/scene_element/scene_element.gd`、对应 `.tscn`，以及 `shaders/foliage_volume.gdshader`、`shaders/apartment_windows.gdshader`。源实现为 Godot 4.6.1；其他版本和渲染器以目标工程的导入、运行结果为准。
- `assets/godot/.gdignore` 防止技能中的源码副本被当前工程导入并产生重复 `class_name SceneElement`。部署时只复制其中的 `templates/` 和 `shaders/`，不要复制 `.gdignore`。

## 工作约定

1. 检查目标 `project.godot`、组件脚本、材质槽、UV2 和已有 ShaderMaterial。只移植用户需要的渲染能力；完整模板附带的碰撞、中心点、缩放不是渲染功能的必要条件。
2. 保持六个导出变量名和默认值。按目标模型建立外墙／玻璃／窗帘／灯板／植物的材质映射，不把原项目的文件名或命名规则视作通用标准。
3. 从原始材质复制，使用实例表面覆盖；每次由原始资源重新构建，或保存原始引用与数值再重算。重复修改颜色、法线和光泽不应累计。按节点／槽分配不同材质角色时，缓存键同时包含原材质与角色；检查整网格 `material_override` 是否遮盖表面覆盖。关闭柔化后恢复原始材质，模型投影仍由独立开关控制。
4. 已有 ShaderMaterial 使用单独适配器或保持原样。启用 AO 的 UV2 前，确认 AO 确实烘焙在第二套 UV；无 UV2 时保留原来的正确采样方式。
5. 普通建筑采用通用窗玻璃发光。仅在房间布局已适配时启用附带的公寓窗灯 Shader；它原本只匹配 `B01_Apartment.glb`。
6. 验证同资源的两个实例互不影响、连续调参无累积、开关可还原、模型和两种贴图模式分别生效。区分“导入通过”“行为检查通过”和“已看过实际渲染”。

## 调用示例

> 使用 godot-clay-render-options 技能，把六个渲染选项接入当前工程的建筑组件；保留已有模型加载和碰撞逻辑，适配本工程材质名。

## 搬到其他工程

把整个 `godot-clay-render-options` 文件夹复制到另一个 TRAE 工程的 `.trae/skills/`，包含 `SKILL.md`、`agents/`、`references/`、`assets/`。独立使用无需携带 art 场景流程；接入该流程时，再随流程配置携带共享规则和角色。若当前客户端没有自动发现项目技能，直接让内置 Agent 读取本文件。`agents/openai.yaml` 是保留的附带配置；在本项目场景流程中由 `.trae/agents/art-lookdev-artist.md` 使用此技能。
