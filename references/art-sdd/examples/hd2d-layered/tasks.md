# 示例：forest-path · 任务

规格版本：v1

当前阶段：规格

下一步：实际使用时核实环境并执行 TASK-001，提交 G0

依赖：未生成参考图，G0/G1/G2/G3/G3A/G4/G5 均未确认

本表是完整排期示例。路径均为预期；每项执行报告写入 `evidence/handoffs/<TASK-ID>-v1.md`，审阅报告写入 `evidence/reviews/`。这些路径包含在对应派发范围内。

| TASK | 阶段 / 任务 | REQ / AST | 前置任务 / 确认 | Agent | Skill | 可写路径 | 预期产物 | 验收条件 | 状态 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| TASK-001 | 规格 / 森林场景规格 | REQ-001、REQ-002、REQ-003、REQ-004、REQ-005、REQ-006 / 场景级 | 用户目标、工程约束 | art-planner | art-scene-spec | evidence/planning/ | 规格与初始检查草案 | CHK-001，主 Agent 合并并提交 G0 | 待开始 |
| TASK-002 | 参考图 / 森林参考 | REQ-001 / AST-001 | TASK-001、G0，已确认规格 v1 | art-image-artist | art-reference-design | references/AST-001* | 提示词、平面设计图与参考图 | G1 提示词审核 → G2 平面设计图生成与审核 → 参考图制作；CHK-002，提交 G3 | 待开始 |
| TASK-003 | 资产规划 / 清单与独立提示词 | REQ-002 / AST-002、AST-003、AST-004、AST-005 | TASK-002、G3 | art-planner | art-asset-breakdown | evidence/planning/ | AST 清单、独立提示词及 TASK/CHK 草案 | CHK-003，主 Agent 合并并提交 G3A | 待开始 |
| TASK-011 | 拆图任务 / 二维分层与元素输入 | REQ-002 / AST-002、AST-003、AST-004、AST-005 | TASK-003、G3A，AST 清单与独立提示词 v1 | art-image-artist | art-asset-breakdown | references/AST-002/、references/AST-003/、references/AST-004/、references/AST-005/ | 分层与元素输入图、映射表及预览 | CHK-016 | 待开始 |
| TASK-004 | 代表样件 / 图层与瓦片 | REQ-002 / AST-002、AST-003 | TASK-011 | art-image-artist | art-2d-assets | assets/AST-002/、assets/AST-003/ | 图层、瓦片与拼接预览 | CHK-004、CHK-005，提交 G4 | 待开始 |
| TASK-005 | 批量资产 / 摆件与角色 | REQ-002 / AST-004、AST-005 | TASK-004、G4 | art-image-artist | art-2d-assets | assets/AST-004/、assets/AST-005/ | 透明 PNG 与帧表 | CHK-006、CHK-007 | 待开始 |
| TASK-006 | 场景雏形 / 组件与小径 | REQ-003 / AST-002、AST-003、AST-005 | TASK-005、G4 | art-scene-builder | art-unity-assembly | unity/ | 工程、Prefab、Assets/Scenes/ForestPath.unity、LAY-001 v1 | CHK-008、CHK-009，提交 G5 | 待开始 |
| TASK-007 | 完整布局 / 扩展森林 | REQ-003 / AST-002、AST-003、AST-004 | TASK-006、G5 | art-scene-builder | art-unity-assembly | unity/Assets/Scenes/、unity/Assets/Prefabs/、unity/Assets/Art/ | 完整森林 Scene | CHK-010 | 待开始 |
| TASK-008 | 渲染 / 二维调色 | REQ-004 / AST-002 | TASK-007 | art-lookdev-artist | art-lookdev | unity/Assets/Scenes/、unity/Assets/Art/Materials/、unity/Assets/Settings/ | 调色与前后截图 | CHK-011 | 待开始 |
| TASK-009 | 交互 / 角色与相机 | REQ-005 / AST-005 | TASK-008 | art-interaction-builder | art-interaction | unity/Assets/Scenes/、unity/Assets/Scripts/、unity/Assets/Prefabs/、unity/Assets/Art/Animations/、unity/Assets/Settings/、unity/ProjectSettings/ | 角色、碰撞、Input Actions、Animator、Camera | CHK-012 | 待开始 |
| TASK-010 | 验收 / 构建与全量复查 | REQ-001、REQ-002、REQ-003、REQ-004、REQ-005、REQ-006 / 场景级 | TASK-009 | art-reviewer | art-scene-review | evidence/reviews/ | Player、构建/启动日志、最终报告及证据 | CHK-013、CHK-014、CHK-015，全部适用项通过 | 待开始 |

编号保持稳定，执行顺序以依赖为准。表中为预期排期，TASK-003 的草案由主 Agent 合并。阶段审阅由主 Agent 派发 art-reviewer，结果并入对应任务验收。工程资源可写范围包含相应 `.meta`；审阅副本中的 Player 通过后，由主 Agent 汇入 `builds/macos/ForestPath.app`。
