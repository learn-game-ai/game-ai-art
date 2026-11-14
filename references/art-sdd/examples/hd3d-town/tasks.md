# 示例：sakura-town · 任务

文档版本：v2

规格版本：v1

当前阶段：规格

下一步：实际使用时核实环境并执行 TASK-0.1.0，提交 G0

依赖：工具待核实，参考未生成，G0/G1/G2/G3/G4/G5/G6/G7/G8 未确认

表内输出全部为预期。规划草案与交接报告写入 `planning/`，制作执行报告写入 `handoffs/<TASK-ID>.md`，预览写入任务分配的 `handoffs/` 子路径，审阅报告兼作交接，写入 `reviews/`。报告路径与修订遵循 [共享规则](../../../../.trae/rules/art-sdd.md#职责与写入)，这些路径包含在对应派发范围内。实际使用时先建立 `tasks/<TASK-ID>.md`，再将表中编号链接到执行文档。

| TASK | 阶段 / 任务 | 优先级 | 排序依据 | REQ / AST | 前置任务 / 确认 | Agent | Skill | 可写路径 | 预期产物 | 验收条件 | 状态 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| TASK-0.1.0 | 规格 / 小镇场景规格 | 不适用 | 阶段依赖 | REQ-001、REQ-002、REQ-003、REQ-004、REQ-005、REQ-006 / 场景级 | 用户目标、工程约束 | art-planner | art-scene-spec | planning/ | 规格与初始检查草案 | CHK-001，主 Agent 合并并提交 G0 | 待开始 |
| TASK-1.1.0 | 参考图 / 编写提示词 | 不适用 | 阶段依赖 | REQ-001 / AST-001 | TASK-0.1.0、G0，已确认规格 v1 | art-image-artist | art-reference-design | references/AST-001* | 小镇平面设计图与场景参考图提示词 v1 | CHK-020，提交 G1 | 待开始 |
| TASK-2.1.0 | 参考图 / 生成平面设计图 | 不适用 | 阶段依赖 | REQ-001 / AST-001 | TASK-1.1.0、G1，已确认提示词 v1 | art-image-artist | art-reference-design | references/AST-001* | 小镇俯视平面设计图、地标与通路标注 | CHK-021，提交 G2 | 待开始 |
| TASK-3.1.0 | 参考图 / 制作小镇构图 | 不适用 | 阶段依赖 | REQ-001 / AST-001 | TASK-2.1.0、G2，已确认平面设计图 v1 | art-image-artist | art-reference-design | references/AST-001* | 场景参考图、同镜头视觉对照 | CHK-002，提交 G3 | 待开始 |
| TASK-4.1.0 | 资产规划 / 清单与独立提示词 | 不适用 | 阶段依赖 | REQ-002 / AST-002、AST-003、AST-004、AST-005、AST-006 | TASK-3.1.0、G3 | art-planner | art-asset-breakdown | planning/ | AST 清单、独立提示词及含优先级的 TASK/CHK 草案 | CHK-003，主 Agent 合并并提交 G4 | 待开始 |
| TASK-5.1.0 | 拆图任务 / 房屋与树正交图 | P0 | 关键硬表面、360°结构、窗灯与植被材质 | REQ-002 / AST-002、AST-004 | TASK-4.1.0、G4，AST 清单与独立提示词 v1、tasks.md v2 | art-image-artist | art-asset-breakdown | references/AST-002/、references/AST-004/ | 原视角与正/侧/顶图 | CHK-004 | 待开始 |
| TASK-5.2.0 | 拆图任务 / 角色与花瓣输入 | P0 | 关键方向帧、锚点与粒子透明组件 | REQ-002 / AST-005、AST-006 | TASK-4.1.0、G4，AST 清单与独立提示词 v1、tasks.md v2 | art-image-artist | art-asset-breakdown | references/AST-005/、references/AST-006/ | 角色与花瓣输入图、映射表和预览 | CHK-018 | 待开始 |
| TASK-5.3.0 | 拆图任务 / 地面输入 | P1 | 复用主色板的地面配套资产 | REQ-002 / AST-003 | TASK-5.1.0、TASK-5.2.0、G4，AST 清单与独立提示词 v1、tasks.md v2 | art-image-artist | art-asset-breakdown | references/AST-003/ | 地面俯视图、映射表与预览 | CHK-019；汇集 CHK-004/CHK-018/CHK-019 与 G3 同镜头对照，提交 G5 | 待开始 |
| TASK-6.1.0 | 资产制作 / 房屋与树 | P0 | 关键硬表面、360°结构、窗灯与植被材质 | REQ-002 / AST-002、AST-004 | TASK-5.1.0、TASK-5.2.0、TASK-5.3.0、G5，拆图成果 v1 | art-modeler | art-3d-modeling | assets/AST-002/、assets/AST-004/ | blend、FBX、贴图、预览与指标 | CHK-005、CHK-006 | 待开始 |
| TASK-6.2.0 | 资产制作 / 角色与花瓣 | P0 | 关键方向帧、锚点与粒子透明组件 | REQ-002 / AST-005、AST-006 | TASK-5.1.0、TASK-5.2.0、TASK-5.3.0、G5，拆图成果 v1 | art-image-artist | art-2d-assets | assets/AST-005/、assets/AST-006/ | 精灵、花瓣和帧表 | CHK-007、CHK-008中图像项 | 待开始 |
| TASK-6.3.0 | 资产制作 / 地面 | P1 | 复用主色板的地面配套资产 | REQ-002 / AST-003 | TASK-6.1.0、TASK-6.2.0、TASK-5.3.0、G5，拆图成果 v1 | art-modeler | art-3d-modeling | assets/AST-003/ | 地面FBX与blend | CHK-007、CHK-008中地面项 | 待开始 |
| TASK-7.1.0 | 场景雏形 / 组件与比例 | 不适用 | 阶段依赖 | REQ-002、REQ-003 / AST-002、AST-003、AST-004、AST-005、AST-006 | TASK-6.1.0、TASK-6.3.0、TASK-6.2.0、G5、G6（全部资产 AST-002…AST-006） | art-scene-builder | art-unity-assembly | unity/ | 工程、全部资产导入映射、Prefab/粒子材质、测试对象与脚本、Assets/Scenes/SakuraTown.unity、LAY-001 v1、测试证据 | CHK-009、CHK-010，提交 G7 | 待开始 |
| TASK-8.1.0 | 完整布局 / 街道实例 | 不适用 | 阶段依赖 | REQ-003 / AST-002、AST-003、AST-004、AST-005 | TASK-7.1.0、G7、G6（AST-002…AST-005） | art-scene-builder | art-unity-assembly | unity/Assets/Scenes/、unity/Assets/Prefabs/、unity/Assets/Art/、unity/Assets/Scripts/Tests/ | 4房屋、6树、完整街道、LAY-001 v2、通路测试证据、关键镜头截图与接入对象 | CHK-011，提交 G8 | 待开始 |
| TASK-8.2.0 | 渲染 / 黏土与光照 | 不适用 | 阶段依赖 | REQ-004 / AST-002、AST-004 | TASK-8.1.0、G8 | art-lookdev-artist | art-lookdev、unity-clay-render-options | unity/Assets/Scenes/、unity/Assets/Art/Materials/、unity/Assets/Art/Shaders/、unity/Assets/Scripts/Rendering/、unity/Assets/Prefabs/、unity/Assets/Settings/ | 黏土组件、材质与灯光参数、对照图 | CHK-012、CHK-013 | 待开始 |
| TASK-8.3.0 | 交互 / 角色、花瓣、相机 | 不适用 | 阶段依赖 | REQ-005 / AST-005、AST-006 | TASK-8.2.0、G8 | art-interaction-builder | art-interaction | unity/Assets/Scenes/、unity/Assets/Scripts/、unity/Assets/Prefabs/、unity/Assets/Art/Animations/、unity/Assets/Art/AST-006/、unity/Assets/Settings/、unity/ProjectSettings/ | 输入与Animator、Particle System、操作场景与首帧证据 | CHK-014 | 待开始 |
| TASK-8.4.0 | 验收 / 构建与全量复查 | 不适用 | 阶段依赖 | REQ-001、REQ-002、REQ-003、REQ-004、REQ-005、REQ-006 / 场景级 | TASK-8.3.0、G8 | art-reviewer | art-scene-review | reviews/ | Player、构建/启动日志、最终报告 | CHK-015、CHK-016、CHK-017，全部适用项通过 | 待开始 |

编号与修订见 [共享规则](../../../../.trae/rules/art-sdd.md#task-编号与修订)，优先级与执行顺序见其对应章节。拆图为 TASK-5.1.0/TASK-5.2.0 → TASK-5.3.0 → G5；资产制作为 TASK-6.1.0/TASK-6.2.0 → TASK-6.3.0 → G6。G6 在全部资产制作完成后统一提交，确认后按关联 TASK 优先级导入资产并制作、检查 Prefab，再搭建雏形。同级独立任务可按工具能力并行，主 Agent 收齐 TASK-6.3.0/TASK-6.2.0 的检查结果后汇总 CHK-007/CHK-008。本表为预期排期，TASK-4.1.0 的草案由主 Agent 合并并随 G4 审核。独立阶段审阅由主 Agent 按共享规则另行编号并派发 art-reviewer，结果关联被审阅的制作任务与 CHK。工程资源可写范围包含相应 `.meta`；审阅副本中的 Player 通过后，由主 Agent 汇入 `builds/macos/SakuraTown.app`。
