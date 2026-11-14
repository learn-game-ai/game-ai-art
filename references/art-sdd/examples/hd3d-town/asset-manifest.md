# 示例：sakura-town · 资产清单

规格 v1。资源均未制作，路径为未来工作单元内的预期位置。

| AST | 名称 / 类型 | REQ | 实例数量 | 输入及版本 | 预期输出 | 尺寸 / 锚点 | 路线预算 | 负责人 | 版本 | 状态 | 检查结论 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| AST-001 | 小镇 / 参考图 | REQ-001 | 1 | spec.md v1 | references/AST-001_town_v1.png | 1280×720 | 固定正交镜头 | art-image-artist | v1 | 待开始 | 未检查 |
| AST-002 | 房屋 / 模型 | REQ-002、REQ-003、REQ-004 | 4 | AST-001 v1；预期 references/AST-002/ 正交图v1 | assets/AST-002/AST-002_house_v1.blend、AST-002_house_v1.fbx及贴图 | 4×3×3m，下底面中心 | ≤6000tris、1024px、4材质槽 | art-modeler | v1 | 待开始 | 未检查 |
| AST-003 | 街道路面 / 模型 | REQ-002、REQ-003 | 1 | AST-001 v1；spec.md v1；预期 references/AST-003/ 俯视图v1 | assets/AST-003/AST-003_ground_v1.blend、AST-003_ground_v1.fbx及贴图 | 24×16m，表面y=0 | ≤200tris、1024px、1材质槽 | art-modeler | v1 | 待开始 | 未检查 |
| AST-004 | 樱花树 / 模型 | REQ-002、REQ-004 | 6 | AST-001 v1；预期 references/AST-004/ 正交图v1 | assets/AST-004/AST-004_tree_v1.blend、AST-004_tree_v1.fbx及贴图 | 高3m，下底面中心 | ≤2000tris、512px、2材质槽 | art-modeler | v1 | 待开始 | 未检查 |
| AST-005 | 角色 / 精灵 | REQ-002、REQ-005 | 1 | AST-001 v1；预期 references/AST-005/ 方向输入v1 | assets/AST-005/AST-005_hero_v1.png、frames-v1.md | 帧64×96px，显示高1.6m | 3×4帧，整图192×384 | art-image-artist | v1 | 待开始 | 未检查 |
| AST-006 | 花瓣 / 粒子贴图 | REQ-002、REQ-005 | 最多120粒子 | AST-001 v1；预期 references/AST-006/ 透明输入v1 | assets/AST-006/AST-006_petal_v1.png | 64×64px，显示0.06m | RGBA | art-image-artist | v1 | 待开始 | 未检查 |

关键项与 TASK 对应：AST-002/AST-004 涉及硬表面、窗灯与植被材质及360°结构，对应 P0 拆图 TASK-5.1.0 和资产制作 TASK-6.1.0；AST-005/AST-006 涉及方向帧、锚点与粒子透明组件，对应 P0 TASK-5.2.0/TASK-6.2.0；AST-003 为复用主色板的 P1 地面配套资产，对应 TASK-5.3.0/TASK-6.3.0。优先级与排序依据见 tasks.md。

## 独立提示词与拆图输入

G3 基准预期为 spec.md v1、AST-001 小镇参考 v1 及固定正交镜头；预算见上表。TASK-4.1.0 由 art-planner 编写下列独立提示词与含优先级的 TASK 清单，一并提交 G4；确认后 TASK-5.1.0/TASK-5.2.0、TASK-5.3.0 依次完成当前范围拆图并提交 G5。

| AST | 提示词版本 / 内容或链接 | 视图 / 分层要求 | 拆图预期输出 |
| --- | --- | --- | --- |
| AST-002 | 预期：房屋独立提示词 v1，待规划任务编写 | 原视角与正/侧/顶图，4×3×3m，门窗与屋顶一致 | references/AST-002/ |
| AST-003 | 预期：街道独立提示词 v1，待规划任务编写 | 地面俯视图，24×16m，标明道路边界与色板 | references/AST-003/ |
| AST-004 | 预期：樱花树独立提示词 v1，待规划任务编写 | 原视角与正/侧/顶图，高3m，树冠结构一致 | references/AST-004/ |
| AST-005 | 预期：角色独立提示词 v1，待规划任务编写 | 角色原视角与四方向输入，供64×96px精灵帧制作 | references/AST-005/ |
| AST-006 | 预期：花瓣独立提示词 v1，待规划任务编写 | 独立64×64px透明元素，供粒子贴图制作 | references/AST-006/ |

## 导入与交付

预期导入映射：AST-002…AST-006 进入 `unity/Assets/Art/<AST-ID>/`；模型FBX核对米制尺度与URP材质映射，角色Sprite PPU=60、脚底Pivot，花瓣为粒子贴图。Prefab位于 `unity/Assets/Prefabs/`，使用场景为 `unity/Assets/Scenes/SakuraTown.unity`；全部尚未导入，`.meta` 待编辑器生成。

实际交付索引：无。预期来源为按规格原创生成与建模；制作时登记真实工具、参考来源及使用范围。黏土组件实现复用项目 Skill，不作为已生成模型。
