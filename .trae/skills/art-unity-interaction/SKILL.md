---
name: art-unity-interaction
description: 实现 Unity 场景交互；接入粒子、Animator、WASD 移动、碰撞或跟随相机时使用，检查首帧和缩放联动
---

# 粒子、角色与相机

仅用于 `unity-blender` 或独立 Unity 交互。先读取 [Unity 契约](../../rules/art-unity.md)，实际 Editor 操作按 UNI-001；抖音模式由角色路由到 `art-douyin-creation`。

公共入口：[rules.md](../../rules/rules.md)。专项使用按 CFG-012，以用户指定范围为输入；场景流程按 ART-101、ART-106、ART-113、ART-126–ART-129 核对前置、固定 TASK 及输入版本。

记录接入：读取当前 `spec.md`、`sources.md`、分配的 `tasks/<TASK-ID>.md` 及关联资产、布局和检查详情。输出写入已分配工程路径，组件参数、操作和检查证据随 `handoffs/` 报告交付；按 ART-154–ART-170 提供版本、实际路径及来源/修订草案，由主 Agent 合并共享正式记录。

上述记录接入用于场景流程；专项使用读取用户指定的现有资料，并将产物及检查结果交付到授权位置。

## 输入

交互规格、G8 已确认完整布局与场景接入对象、角色精灵方向/帧映射、粒子贴图、引擎版本、TASK 可写范围。

## 执行

1. 读取输入方案与当前包版本；Input System 使用 Input Actions、绑定和正确的启用/停用生命周期，已有 Input Manager 项目沿用轴映射，核对 Player Settings 的 Active Input Handling。
2. 使用 Particle System 的 Main、Emission、Shape、Velocity/Force over Lifetime、Renderer 模块，映射发射范围、速率/最大数量、速度、重力、大小、寿命与随机。注明 local/world 模拟空间、单位与材质，二维粒子核对排序，不能把最大数量当作稳定存活数。
3. 循环系统可用 Prewarm；需要准确预热时，在首次可见渲染前执行受控 Simulate，再 Play，避免重复预热。以发射速率×寿命估算稳定数量，实测首帧与稳定期、地面下残留。
4. 按帧表创建 AnimationClip 和 Animator Controller，SpriteRenderer 播放方向与动作；斜向取向有明确优先级，移动输入限制最大模长为1。需要模型骨骼动画时明确 Rig、Avatar 和 Root Motion 方案。
5. 2D 使用 Rigidbody2D 与 Collider2D，按俯视/侧视需求设置重力与约束，在 FixedUpdate 更新物理移动；3D 在 CharacterController.Move 或 Rigidbody 方案中择一，处理重力和接地，避免同时写 Transform 与物理位置。WASD 映射到规格平面与单位。
6. 参数控制 Visual 缩放及 Collider 的尺寸、中心，保持脚底基准；相应核对 CharacterController 的 stepOffset、skinWidth 或 Rigidbody 约束。测试建筑、边界和狭窄通路。
7. Camera 在 LateUpdate 跟随，或使用已登记版本的 Cinemachine；设置目标、偏移、阻尼、边界与活动相机。按可见视口限制相机位置，维持确认投影；检查物理插值与跟随抖动。

## 输出

粒子、角色和相机 Prefab、C# 脚本、Input Actions 或既有输入配置、动画资源及接入 Scene，参数与动作映射说明、首帧/操作/碰撞/镜头证据。

## 专业检查

测试首帧粒子、四方向/斜向移动、待机切换、最小/最大缩放、墙角和通路、相机边界；记录实际支持的平台与输入方式。缺少的方向帧交回图像制作任务。
