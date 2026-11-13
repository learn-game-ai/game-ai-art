# 示例：forest-path · 验收清单

规格 v1。全部未检查；证据为预期路径，不能用于认定通过。

| CHK | REQ / AST / TASK | 检查方式 | 预期与阈值 | 实测 / 环境 | 预期证据 | 结论 |
| --- | --- | --- | --- | --- | --- | --- |
| CHK-001 | REQ-001、REQ-002、REQ-003、REQ-004、REQ-005、REQ-006 / 场景级 / TASK-001 | 静态 | 范围、Unity环境、镜头、PPU、资源与设备预算、交互和各REQ验收标准齐全，待明确项说明影响 | 未测 | evidence/reviews/CHK-001-v1.md | 未检查 |
| CHK-002 | REQ-001 / AST-001 / TASK-002 | 画面对照 | 固定镜头下远景与小径位置符合规格，角色可辨 | 未测 | evidence/reviews/CHK-002-v1.md | 未检查 |
| CHK-003 | REQ-002 / AST-002、AST-003、AST-004、AST-005 / TASK-003 | 静态 | 资产尺寸、输入输出、负责角色与 TASK 优先级/排序依据/依赖齐全，拆图与制作优先级一致，逐项独立提示词可执行 | 未测 | evidence/reviews/CHK-003-v1.md | 未检查 |
| CHK-004 | REQ-002 / AST-002、AST-003 / TASK-004 | 静态 | 图层2560×720，瓦片256×256且8×8，Alpha正确 | 未测 | evidence/reviews/CHK-004-v1.md | 未检查 |
| CHK-005 | REQ-002 / AST-002、AST-003 / TASK-004 | 画面对照 | 深浅底无白边，2×2拼接无断边，资产配色与参考及已确认拆图一致 | 未测 | evidence/reviews/CHK-005-v1.md | 未检查 |
| CHK-006 | REQ-002 / AST-004、AST-005 / TASK-005、TASK-013 | 静态 | 摆件96×96，精灵192×256且3×4帧，方向表完整；各任务分别报告对应资产 | 未测 | evidence/reviews/CHK-006-v1.md | 未检查 |
| CHK-007 | REQ-002 / AST-004、AST-005 / TASK-005、TASK-013 | 画面对照 | Alpha边缘干净，帧脚底漂移≤1px，色板匹配参考及已确认拆图；各任务分别报告对应资产 | 未测 | evidence/reviews/CHK-007-v1.md | 未检查 |
| CHK-008 | REQ-002、REQ-003 / AST-002、AST-003、AST-004、AST-005 / TASK-006 | 引擎运行 | 全部资产导入并逐项检查，Prefab/Tile无丢失引用，Unity导入与C#编译无错误；Play Mode使用Rigidbody2D与BoxCollider2D测试对象，基准尺寸0.625×0.375单位、offset.y=0.1875，按0.75/1/1.5倍缩放沿主通路及障碍和边界受控物理移动，不穿透，净通路≥96px=3单位；报告参数与路线，交付场景无测试对象 | 未测 | evidence/reviews/CHK-008-v1.md | 未检查 |
| CHK-009 | REQ-003 / AST-002、AST-003 / TASK-006 | 画面对照 | LAY-001 v1比例正确，视差滚动无空边 | 未测 | evidence/reviews/CHK-009-v1.md | 未检查 |
| CHK-010 | REQ-003 / AST-002、AST-003、AST-004、AST-005 / TASK-007 | 引擎运行与画面对照 | 按CHK-008测试参数与方法复测完整布局，全程2560px可通行，最大25摆件不封路；受控移动Camera至中心X=20及60，视差边缘连续；LAY-001 v2 地标、尺度、遮挡与碰撞符合规格及 G7 雏形基准，关键镜头截图、测试路线与渲染/交互接入对象齐全，交付场景无测试对象，形成 G8 材料 | 未测 | evidence/reviews/CHK-010-v1.md | 未检查 |
| CHK-011 | REQ-004 / AST-002 / TASK-008 | 画面对照 | 三层明暗关系符合参考，Point过滤清晰，Game视图与Player相同镜头效果一致 | 未测 | evidence/reviews/CHK-011-v1.md | 未检查 |
| CHK-012 | REQ-005 / AST-005 / TASK-009 | 引擎运行 | 四方向与斜向160px/s=5单位/s，0.75/1/1.5倍缩放碰撞同步，相机中心X限于20…60且不露空边 | 未测 | evidence/reviews/CHK-012-v1.md | 未检查 |
| CHK-013 | REQ-006 / 场景级 / TASK-010 | 构建启动 | macOS Apple Silicon构建成功，从ForestPath入口启动，WASD/碰撞/相机正常，无脚本或资源错误 | 未测 | evidence/reviews/CHK-013-v1.md | 未检查 |
| CHK-014 | REQ-006 / 场景级 / TASK-010 | 设备性能 | macOS Player，M1 8GB、1280×720、800瓦片+25摆件+1角色，预热10秒采样60秒，P95≤16.7ms，纹理≤32MiB | 未测 | evidence/reviews/CHK-014-v1.md | 未检查 |
| CHK-015 | REQ-006 / 场景级 / TASK-010 | 静态 | Unity工程Assets及.meta、Packages锁定文件、ProjectSettings、入口Scene、Player、操作说明和证据齐全，确认版本有效 | 未测 | evidence/reviews/CHK-015-v1.md | 未检查 |
| CHK-016 | REQ-002 / AST-002、AST-003、AST-005 / TASK-011 | 静态与画面对照 | 分层、瓦片与角色输入符合已确认 AST 和独立提示词，透明区域正确，遮挡补全覆盖镜头范围，尺寸及方向映射齐全，同镜头匹配 G3 | 未测 | evidence/reviews/CHK-016-v1.md | 未检查 |
| CHK-017 | REQ-002 / AST-004 / TASK-012 | 静态与画面对照 | 树桩输入96×96，透明区域与脚底锚点符合规划，版本及映射齐全，同镜头匹配 G3；汇集当前范围拆图完成情况 | 未测 | evidence/reviews/CHK-017-v1.md | 未检查 |

修复项：尚无实际检查，不预填缺陷。粒子和3D检查不适用，依据规格明确排除范围。
