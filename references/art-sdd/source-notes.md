# 来源与调整

## 本地来源

- 教程：[美术场景制作教程.md](../美术场景制作教程.md)。
- 配套资源：`references/教程资源/AI游戏美术/`，制作时按需引用。
- 原 Godot 黏土技能源：`references/教程资源/AI游戏美术/HD-3D游戏场景/godot-clay-render-options/`，源码原件完整保留；已移除活动技能副本。当前使用 [Unity 黏土参数规范](../../.trae/skills/unity-clay-render-options/SKILL.md)。
- 教程注明视频作者“西高君”，BVID 为 `BV1T8aD6qEeg`、`BV13Rnh6bEao`。流程依据本地教程整理，未重新核验视频的逐句表述。

## 转为 SDD 时的处理

| 教程内容 | 流程中的处理 |
| --- | --- |
| HD-2D / HD-3D | 保留路线标签，填写 Unity 2D/3D 组件体系与渲染管线，不视为行业唯一分类 |
| 先做参考与单个模型，再搭雏形 | 增加 G0 规格确认、G1 提示词人工审核与 G2 平面设计图人工审核，再依次执行 G3 参考图、G4 资产规划、G5 样件、G6 雏形确认 |
| 正交三视图 | 作为三维建模输入策略；按资产需要选正/侧/顶图，背景与地面无需机械套用 |
| 组件化建模、倒角与低面数 | 按资产类别填写 tris 预算，检查导出后三角面；不混用多边形数量 |
| 示例 6000 tris 等数值 | 仅作预算起点，结合镜头、实例数、设备实测 |
| 13×13 瓦片与生成图比例 | 明确列行、单格、间距及边距；总尺寸由网格计算，单格为正方形且无边距时整图必须为正方形 |
| 固定视角与完整可旋转模型 | 规格明确观察范围，按可见范围补全外部/内部结构 |
| 独立 GLB 文件夹 | 保留独立资产目录；Unity 默认使用 FBX 与外部贴图，GLB 需登记并验证导入包 |
| 中心点、碰撞与缩放 | 2D 用二维锚点及碰撞；3D 用三维包围盒基准与碰撞，按组件需求选择参数 |
| 灯光、天空球、GI、景深 | 按引擎版本、渲染器和设备选择；纯 2D 不套用三维环境 |
| 删除自动相机 | 检查并设置活动相机，保留现有工程中仍有用途的相机 |
| 粒子、角色与相机 | 规格化首帧预热、参数、精灵方向映射、缩放联动与通路测试 |
| 黏土技能 | 保留视觉用途，改写为 Unity 六参数实现与验证规范；原源码只作历史参考 |
| 模型版本、额度、免费政策 | 不固化为执行依赖，制作时核实工具与预算 |
| 并发制作 | 依工具能力和独立目录安排，共享工程与同一 Blender 会话串行 |

原教程的 Godot 节点、Shader 和工程命令不再作为当前执行步骤。Unity 专业技能定义对应的 Prefab、组件、材质与构建流程；这次调整为流程配置维护，没有生成或验证 Unity 工程。

## Unity 技术参考

执行时按规格中登记的 Editor 与包版本选择对应文档，具体版本与本机能力以实际核实为准：

- [Unity 2021 手册](https://docs.unity3d.com/2021.3/Documentation/Manual/UnityManual.html)：资产导入、Prefab、2D/3D 物理、构建与 Profiler。
- [Unity 包文档](https://docs.unity3d.com/Manual/PackagesList.html)：URP、Input System、Cinemachine 等实际安装版本。
- [BuildPipeline.BuildPlayer](https://docs.unity3d.com/6000.0/Documentation/ScriptReference/BuildPipeline.BuildPlayer.html)：自动构建入口与结果检查。

## TRAE 接入依据

- [官方文档索引](https://docs.trae.cn/llms.txt)
- [Subagent](https://docs.trae.cn/ide_subagents)
- [Command](https://docs.trae.cn/ide_slash-commands)
- [Rule](https://docs.trae.cn/ide_rules)

项目配置使用 `.trae/agents/`、`.trae/commands/`、`.trae/rules/` 与 `.trae/skills/`。Subagent 继承当前模型选择，不绑定未核实的工具名称；内置 Agent 负责调度。

## 首次接入验证记录（历史）

以下保留首次接入时登记的验证结果，对应整理前版本。当前目录与维护入口见 [配置导航](../../.trae/documents/README.md)。

2026-11-06 首次接入记录：

- 7 个 Agent、9 个 command、11 个 Skill 的配置与名称可解析，全部引用同一共享规则；本地文档链接与配置路径存在。
- 两份示例的 REQ/AST/TASK/CHK 定义和关联完整，任务无循环依赖；样件、批量、雏形与完整布局分别受对应确认约束。
- 二维示例包含6项需求、5项资产、9项任务、13项检查；三维示例包含6项需求、6项资产、11项任务、15项检查，均未标记制作完成或确认通过。
- 黏土包9个文件全部保留；除入口说明与附带提示词外，源码、参考文档和 `.gdignore` 与来源逐文件哈希一致，两个 Shader 的 preload 目标存在。
- 人工走查样件确认后批量制作，以及外墙改色后的局部变更传播；主场景写入顺序与角色目录边界一致。

验证范围为流程和配置；未测试新会话自动加载、实际生图、Blender 建模或 Godot 导入、运行与渲染。未新增制作脚本或实际场景。
