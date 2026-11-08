# 示例：forest-path · 任务

规格版本：v1  
当前阶段：规格与参考  
下一步：实际使用时核实环境并执行 TASK-001  
依赖：未生成参考图，G1/G2/G3 均未确认

本表是完整排期示例。路径均为预期；每项执行报告写入 `evidence/handoffs/<TASK-ID>-v1.md`，审阅报告写入 `evidence/reviews/`。这些路径包含在对应派发范围内。

| TASK | 阶段 / 任务 | REQ / AST | 前置任务 / 确认 | Agent | Skill | 可写路径 | 预期产物 | 验收条件 | 状态 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| TASK-001 | 规格与参考 / 森林参考 | REQ-001 / AST-001 | 规格草案 v1 | art-image-artist | art-reference-design | references/AST-001* | 参考与提示词 | CHK-001，提交 G1 | 待开始 |
| TASK-009 | 资产规划 / 拆解与排期 | REQ-002 / AST-002、AST-003、AST-004、AST-005 | TASK-001、G1 | art-planner | art-asset-breakdown | evidence/planning/ | AST/TASK/CHK草案 | CHK-013，主 Agent 合并 | 待开始 |
| TASK-002 | 代表样件 / 图层与瓦片 | REQ-002 / AST-002、AST-003 | TASK-009、G1 | art-image-artist | art-asset-breakdown、art-2d-assets | references/AST-002*、references/AST-003*、assets/AST-002/、assets/AST-003/ | 分层、瓦片与拼接预览 | CHK-002、CHK-003，提交 G2 | 待开始 |
| TASK-003 | 批量资产 / 摆件与角色 | REQ-002 / AST-004、AST-005 | TASK-002、G2 | art-image-artist | art-2d-assets | assets/AST-004/、assets/AST-005/ | 透明 PNG 与帧表 | CHK-004、CHK-005 | 待开始 |
| TASK-004 | 场景雏形 / 组件与小径 | REQ-003 / AST-002、AST-003、AST-005 | TASK-003、G2 | art-scene-builder | art-unity-assembly | unity/ | 工程、Prefab、Assets/Scenes/ForestPath.unity、LAY-001 v1 | CHK-006、CHK-007，提交 G3 | 待开始 |
| TASK-005 | 完整布局 / 扩展森林 | REQ-003 / AST-002、AST-003、AST-004 | TASK-004、G3 | art-scene-builder | art-unity-assembly | unity/Assets/Scenes/、unity/Assets/Prefabs/、unity/Assets/Art/ | 完整森林 Scene | CHK-008 | 待开始 |
| TASK-006 | 渲染 / 二维调色 | REQ-004 / AST-002 | TASK-005 | art-lookdev-artist | art-lookdev | unity/Assets/Scenes/、unity/Assets/Art/Materials/、unity/Assets/Settings/ | 调色与前后截图 | CHK-009 | 待开始 |
| TASK-007 | 交互 / 角色与相机 | REQ-005 / AST-005 | TASK-006 | art-interaction-builder | art-interaction | unity/Assets/Scenes/、unity/Assets/Scripts/、unity/Assets/Prefabs/、unity/Assets/Art/Animations/、unity/Assets/Settings/、unity/ProjectSettings/ | 角色、碰撞、Input Actions、Animator、Camera | CHK-010 | 待开始 |
| TASK-008 | 验收 / 构建与全量复查 | REQ-001、REQ-002、REQ-003、REQ-004、REQ-005、REQ-006 / 场景级 | TASK-007 | art-reviewer | art-scene-review | evidence/reviews/ | Player、构建/启动日志、最终报告及证据 | CHK-011、CHK-012、CHK-014，全部适用项通过 | 待开始 |

编号保持稳定，执行顺序以依赖为准。表中为预期排期，TASK-009 的草案由主 Agent 合并。阶段审阅由主 Agent 派发 art-reviewer，结果并入对应任务验收。工程资源可写范围包含相应 `.meta`；审阅副本中的 Player 通过后，由主 Agent 汇入 `builds/macos/ForestPath.app`。
