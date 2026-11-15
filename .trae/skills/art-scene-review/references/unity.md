# Unity 审阅方法

适用：`unity-blender`。使用 [Unity 契约](../../../rules/art-unity.md)，Editor 操作按 UNI-001 执行；报告与 CHK 由 [场景审阅技能](../SKILL.md) 汇总。

1. **静态**：核对尺寸、通道、tris、材质槽、Prefab 依赖、`.meta`/GUID、包锁文件、入口场景和构建配置，报告计数方法和工具。
2. **引擎导入/运行**：用登记的 Editor 在审阅副本导入、编译 C#、打开入口 Scene 并进入 Play Mode；检查 Console、Missing Script/Reference、资源重导入与当前阶段组件。G7/G8 复用组装报告的参数与路线验证通路、碰撞、相机范围及全部资产导入映射，核对入口场景测试对象已移除；G8 后验证正式角色、粒子与跟随相机。
3. **目标平台构建/启动**：按规格的 Build Profile 或构建场景列表生成 Player，保存 BuildReport/日志，在目标环境启动并操作。自动构建使用项目实际存在的静态 Editor 方法（BuildPipeline.BuildPlayer），核对结果与退出码；batchmode 编译通过不等于构建成功。
4. **实际画面对照**：同镜头比较参考、拆图、制作资产、布局基准与 Player；使用截图/录屏定位差异，核对 Game 视图与 Player 一致性。
5. **目标平台性能**：在目标 Player 按平台、分辨率、实例数量、预热和采样时长测量帧耗时、内存与预算，必要时用 Profiler/Frame Debugger 定位。注明 Development Build、VSync、目标帧率和分析器开销；无法取得平台时保持未检查。
