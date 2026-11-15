---
description: unity-blender 模式的 Unity 工程和 Blender 资产契约，适用于该模式的命令、角色、技能与场景记录
alwaysApply: false
---

# Unity 与 Blender 契约

适用对象：`unity-blender` 模式的执行与记录。模式选择采用 [BCK](art-backends.md)，场景共同要求采用 [ART](art-sdd.md)。以下条款保留原 ART 编号。

## 路径

- **ART-004｜工程路径基准**：`Assets/`、`Packages/`、`ProjectSettings/` 以登记的 Unity 工程为基准。
- **ART-005｜新工程位置**：新建 Unity 工程使用工作单元 `unity/`。

## Unity 工程契约

- **ART-010｜新工程默认**：新工程默认采用 Unity 2021 LTS 与 URP。
- **ART-011｜Editor 核实**：制作前核实可用 Unity Editor 的准确补丁版本。
- **ART-012｜已有工程环境**：已有工程沿用其当前 Editor 版本与渲染管线。
- **ART-013｜环境规格**：规格登记 Editor 补丁版本、URP/HDRP/Built-in、Renderer、图形 API、色彩空间、目标平台及包版本。
- **ART-014｜环境升级**：引擎、管线或包升级按 [变更传播](art-sdd.md#变更传播) 处理。
- **ART-015｜工程交付范围**：工程交付包含 `Assets/` 及其 `.meta`、`Packages/manifest.json`、`Packages/packages-lock.json` 和 `ProjectSettings/`。
- **ART-016｜GUID 保留**：资源移动与重导入保持已有 GUID。
- **ART-017｜编辑器移动**：已导入 Unity 资源优先通过 Unity 编辑器移动。
- **ART-018｜文件系统移动**：通过文件系统移动已导入资源时一并移动其 `.meta`。
- **ART-019｜缓存边界**：`Library/`、`Temp/`、`Logs/`、`obj/` 不作为源资产交付。
- **ART-020｜新内容目录**：新工程内容按 `Assets/Art/`、`Assets/Prefabs/`、`Assets/Scenes/`、`Assets/Scripts/`、`Assets/Settings/` 组织。
- **ART-021｜已有工程结构**：已有工程的新内容沿用既有目录结构。
- **ART-022｜工程入口**：规格登记入口 `.unity` 场景、构建场景列表或 Build Profile、启动方式及构建产物路径。
- **ART-023｜共享文件授权**：共享 Scene、Prefab、包清单及 ProjectSettings 的修改纳入 TASK 可写范围。
- **ART-024｜三维单位**：三维资产采用米制和 Y 向上坐标。
- **ART-025｜模型正面**：三维资产规格明确模型正面与 Unity Z 轴的对应关系。
- **ART-026｜二维换算**：二维使用 XY 平面及统一 PPU，通过 `像素 / PPU` 换算尺寸、速度、碰撞与相机范围。
- **ART-027｜根对象缩放**：场景物理根对象保持单位缩放。
- **ART-028｜缩放联动**：视觉缩放与物理尺寸的联动由组件实现。
- **ART-029｜默认模型交付**：模型默认交付可编辑 `.blend`、`.fbx` 及独立贴图。
- **ART-030｜模型源位置**：`.blend` 保存在工作单元资产目录。
- **ART-031｜运行资源**：运行工程引用模型导出文件。
- **ART-032｜GLB 导入**：采用 `.glb/.gltf` 前验证兼容导入包、版本、材质转换和目标平台支持。
- **ART-033｜两类重导入**：模型源工具的重新导入与 Unity 导入分别记录。
- **ART-034｜输入方案**：规格选择 Input System 或既有 Input Manager。
- **ART-035｜包登记**：使用 Cinemachine、2D Tilemap、glTF 等包时登记实际包 ID 与锁定版本。
- **ART-036｜工具实况**：工具名称及自动化命令以当前实际可用能力为准。

## 操作

- **UNI-001｜Editor 操作**：实际操作 Unity Editor 时加载当前可用的 `unity-skills` 并遵循其操作协议。
- **UNI-002｜工具预检**：按本次阶段核实图像能力、Blender、Unity Editor、目标平台 Build Support 及自动化能力。
- **UNI-003｜Player 交付**：最终交付提供规格目标平台的 Player 构建及启动证据。
- **UNI-004｜验证分层**：Editor Play Mode 不替代 Player 构建、启动及目标平台验证。
