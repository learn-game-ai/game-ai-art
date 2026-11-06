# 六个参数的行为规格

以下是附带源码的实际行为。将“当前实现”和“迁移时的适配建议”分开处理；改变参数依赖时要明确说明。

## 参数速查

| 检查器名称／变量 | 默认值／范围 | 作用与条件 |
| --- | --- | --- |
| Soften Materials / `soften_materials` | `false` | 模型材质柔化总开关；也控制贴图平面的特定处理。不是屏幕模糊。 |
| Window Glow / `window_glow` | `1.0`，`0～2`，步长 `0.01` | 柔化开启时，控制匹配材质的发光倍率，不修改实际 Light3D。 |
| Plate Tint / `plate_tint` | `Color.WHITE` | 仅用于模板生成的贴图平面。立牌始终应用；地面仅在柔化开启时应用。 |
| Facade Tint / `facade_tint` | `Color.WHITE` | 柔化开启时，对匹配外墙材质的基础颜色做乘法。 |
| Clay Sheen / `clay_sheen` | `0.0`，`0～1`，步长 `0.01` | 柔化开启时，降低普通非金属材质粗糙度并提高镜面强度。 |
| Cast Model Shadows / `cast_model_shadows` | `true` | 独立设置导入模型中所有 MeshInstance3D 的投影开关；不控制接收阴影。 |

范围来自 `@export_range`，主要约束检查器输入；外部脚本写入时，原 setter 没有强制 clamp。

## 模型材质柔化

源函数为 `_refine_materials()`、`_refine_mesh()`。遍历模型所有 MeshInstance3D，每个实例内以原材质为键缓存副本，使用 `set_surface_override_material()`；不同组件不共用这些副本。

只有 `BaseMaterial3D` 且开启 `soften_materials` 才进入材质处理；原有 `ShaderMaterial` 跳过。处理顺序：

1. 贴图过滤设为线性、mipmap、各向异性。
2. 法线贴图启用时：`normal_scale = min(original_normal_scale, 1.0) * 0.35`。这是材质凹凸减弱，不是模型几何平滑。
3. `metallic < 0.5` 时：

   ```gdscript
   roughness = clampf(original_roughness, 0.62, 0.82) - 0.15 * clay_sheen
   metallic_specular = 0.32 + 0.2 * clay_sheen
   ```

   `clay_sheen = 1` 时，此公式的粗糙度范围为 `0.47～0.67`、镜面强度 `0.52`。不改变 metallic，也不生成倒角。
4. 外墙染色、AO、窗灯和植物规则依次应用。
5. 特定公寓窗户或植物再替换成 ShaderMaterial；该 Shader 的粗糙度／镜面值会覆盖前面的通用处理，因此 Clay Sheen 不会继续控制它们。

原代码在柔化和投影都开启时设置 `gi_mode = GI_MODE_STATIC`。这只是实例标记，不会为目标工程自动配置 GI 系统。

## 外墙染色的识别范围

材质名使用 `resource_name.to_lower()`，不是节点名。需满足：

- `albedo_color.a >= 0.85`；这不等价于检测贴图所有像素是否不透明。
- 名称不包含 `interior`。
- 名称含下列任一关键词：

  ```text
  plaster, stucco, concrete, limestone, ivory, m_wall,
  m01_wallconcrete, m04_coping, m_trim, porcelain trim, warm_coping
  ```

公式为 `original_albedo_color * facade_tint`，贴图仍保留。白色倍率不改变原色；低于 1 的通道会压低对应颜色分量。识别条件与 `metallic < 0.5` 是独立分支，原实现没有给外墙染色加非金属限制。跨工程需扩展映射，如 `WallSurface` 不会自动匹配。

## Window Glow 的匹配与系数

| 小写材质名规则 | 处理 |
| --- | --- |
| 精确匹配 `window glass`、`m_windowglass`、`08_blue_glass`、`06_opaque_blue_frosted_glass`、`07 \| blue reflected glass` | 启用暖橙色 emission，能量为 `1.4 * window_glow`；有 albedo 贴图时也作为 emission 贴图；透明材质的颜色 alpha 最低提升到 `0.28`。 |
| 精确匹配 `curtain linen` | 启用薄材质透光和暖色 emission，能量为 `0.1 * window_glow`。 |
| 名称包含 `lightpanel` | 设置暖色 emission 和 `1.6 * window_glow`；**源代码没有主动设置 `emission_enabled = true`**，依赖原材质已开启发光。迁移需要自动点亮时，明确增加这一设置。 |

`window_glow = 0` 只归零这些分支的新增发光；不会关闭模型中所有发光，也不会关闭实际灯光。是否出现光晕、照亮邻物，取决于目标工程的后期与 GI；六个参数不负责自动开启它们。

公寓特例：模型文件名为 `B01_Apartment.glb`、原材质名为 `window glass` 时，改用 `apartment_windows.gdshader`。其窗灯能量为 `1.6 * glow`，并随 glow 改变亮窗底色；楼层高度 `3.1`、偏移 `0.3`、左右房间与入住分布均为原模型定制。坐标由 `building_from_mesh` 转到组件模型内容空间，不能改成世界坐标来随意套用。其他楼宇先用通用玻璃分支。

## AO 与植物

- `albedo_color.a < 0.85` 时关闭 AO。其他已开启 AO 的材质改为 `ao_light_affect = 0.35`、`ao_on_uv2 = true`。这是原工程使用 UV2 烘焙 AO 的约定；目标工程必须检查自己的烘焙 UV。
- 名称含 `leaf`、`leaves`、`blossom` 或 `jasmine`：使用包裹漫反射、薄叶透光，粗糙度设 `0.85`，裁切透明时启用 alpha-to-coverage。
- 有 albedo 贴图、使用 alpha scissor，且名称含 `blossom` 或 `leaves`：进一步改用 `foliage_volume.gdshader`，按树冠中心／尺寸调整法线，使卡片获得树冠体积受光；同时做粉彩提色、顶部到底部亮度渐变和薄叶透光。该 Shader 固定粗糙度 `0.9`、镜面 `0.1`，不接收 Clay Sheen。

## 贴图平面与投影

`_build_texture_plane()` 只在没有设置模型且提供 texture 时使用；模型优先。

| 模式 | 颜色与受光 | 投影 |
| --- | --- | --- |
| UPRIGHT 立牌 | 始终 `albedo_color = plate_tint`；柔化开启时改为 unshaded，使手绘远景不被二次照明；双面。 | 固定关闭，不受 Cast Model Shadows 控制。 |
| FLOOR 地面 | 柔化开启时 `albedo_color = Color(0.88, 0.84, 0.79) * plate_tint`，镜面 `0.25`，GI 标记 static；关闭柔化时保持默认白色倍率，不应用 Plate Tint。 | 使用生成网格的默认设置，不受 Cast Model Shadows 控制。 |

两种模式均使用线性 mipmap 各向异性过滤，粗糙度 `0.9`；从图像数据检测 alpha，选择深度预通道混合或 alpha scissor。不要只依赖压缩纹理的 `has_alpha()`。

模型投影开关将所有模型网格设置为 ON 或 OFF，不保存模型原有的逐网格投影设置；不会消除已烘焙的 AO 或贴图阴影。

## 场景配方与默认值分离

原白天场景大量使用：`soften_materials = true`、`window_glow = 0.12`、`facade_tint = Color(1, 0.94, 0.88, 1)`、`clay_sheen = 0.3`。可作为起点，不能保证在别的曝光、灯光或模型下得到相同画面。

原晚霞场景开启柔化，Window Glow 沿用默认 `1.0`；其余色调来自场景灯光、天空和后期，不应归因于这六个选项。
