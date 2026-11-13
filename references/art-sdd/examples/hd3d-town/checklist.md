# 示例：sakura-town · 验收清单

规格 v1。实测均为空，以下证据路径为预期。

| CHK | REQ / AST / TASK | 检查方式 | 预期与阈值 | 实测 / 环境 | 预期证据 | 结论 |
| --- | --- | --- | --- | --- | --- | --- |
| CHK-001 | REQ-001、REQ-002、REQ-003、REQ-004、REQ-005、REQ-006 / 场景级 / TASK-001 | 静态 | 范围、Unity环境、镜头、米制尺度、模型与设备预算、交互和各REQ验收标准齐全，待明确项说明影响 | 未测 | evidence/reviews/CHK-001-v1.md | 未检查 |
| CHK-002 | REQ-001 / AST-001 / TASK-002 | 画面对照 | 正交固定镜头下道路居中，4房屋与樱花层次可辨 | 未测 | evidence/reviews/CHK-002-v1.md | 未检查 |
| CHK-003 | REQ-002 / AST-002、AST-003、AST-004、AST-005、AST-006 / TASK-003 | 静态 | 资产预算、拆图输入、输出路径、角色与 TASK 优先级/排序依据/依赖齐全，拆图与制作优先级一致，逐项独立提示词可执行 | 未测 | evidence/reviews/CHK-003-v1.md | 未检查 |
| CHK-004 | REQ-002 / AST-002、AST-004 / TASK-004 | 静态与画面对照 | 原视角与正/侧/顶轮廓比例、门窗及树冠结构一致，尺寸与版本映射齐全，同镜头匹配 G3 | 未测 | evidence/reviews/CHK-004-v1.md | 未检查 |
| CHK-005 | REQ-002 / AST-002、AST-004 / TASK-005 | 静态 | 房屋≤6000tris且4×3×3m，树≤2000tris且高3m；贴图与材质槽满足预算，FBX回读尺度与轴向正确 | 未测 | evidence/reviews/CHK-005-v1.md | 未检查 |
| CHK-006 | REQ-002 / AST-002、AST-004 / TASK-005 | 画面对照 | 同镜头匹配参考，360°外部无缺面，比例和材质可辨 | 未测 | evidence/reviews/CHK-006-v1.md | 未检查 |
| CHK-007 | REQ-002 / AST-003、AST-005、AST-006 / TASK-006、TASK-007 | 静态 | 地面≤200tris，角色192×384且3×4帧，花瓣64×64 RGBA，贴图预算满足 | 未测 | evidence/reviews/CHK-007-v1.md | 未检查 |
| CHK-008 | REQ-002 / AST-003、AST-005、AST-006 / TASK-006、TASK-007 | 画面对照 | 地面色板匹配参考及已确认拆图，角色帧无结构跳变，花瓣透明边缘干净 | 未测 | evidence/reviews/CHK-008-v1.md | 未检查 |
| CHK-009 | REQ-002、REQ-003 / AST-002、AST-003、AST-004、AST-005、AST-006 / TASK-008 | 引擎运行 | 全部资产导入并逐项检查，Prefab及URP材质无缺失，Unity导入与C#编译无错误；Play Mode使用CharacterController测试胶囊，基准高1.6m、半径0.25m、center.y=0.8，按0.75/1/1.5倍缩放同步尺寸、中心与stepOffset，沿主通路及建筑和边界执行Move并处理接地，不穿透，主通路≥2m；报告参数与路线，交付场景无测试对象 | 未测 | evidence/reviews/CHK-009-v1.md | 未检查 |
| CHK-010 | REQ-003 / AST-002、AST-003、AST-004 / TASK-008 | 画面对照 | LAY-001 v1与参考比例一致，1.6m标尺合理 | 未测 | evidence/reviews/CHK-010-v1.md | 未检查 |
| CHK-011 | REQ-003 / AST-002、AST-003、AST-004、AST-005 / TASK-009 | 引擎运行与画面对照 | 按CHK-009测试参数与方法复测完整布局，4房屋6树1地面，24×16m范围内通路连续，实例尺寸正确；受控移动Camera检查规格边界处的可见范围；LAY-001 v2 地标、尺度、遮挡与碰撞符合规格及 G7 雏形基准，关键镜头截图、测试路线与渲染/交互接入对象齐全，交付场景无测试对象，形成 G8 材料 | 未测 | evidence/reviews/CHK-011-v1.md | 未检查 |
| CHK-012 | REQ-004 / AST-002、AST-004 / TASK-010 | 画面对照 | 固定镜头下外墙柔和，窗灯可辨，主体无过曝，布局保持；Game视图与Player效果一致 | 未测 | evidence/reviews/CHK-012-v1.md | 未检查 |
| CHK-013 | REQ-004 / AST-002、AST-004 / TASK-010 | 引擎运行 | 同模型双实例不串色，反复调参不累积，关闭柔化恢复原材质 | 未测 | evidence/reviews/CHK-013-v1.md | 未检查 |
| CHK-014 | REQ-005 / AST-005、AST-006 / TASK-011 | 引擎运行 | 四向/斜向3m/s，缩放0.75/1/1.5碰撞同步，相机投影不变；首帧有花瓣，地面下残留≤0.5m | 未测 | evidence/reviews/CHK-014-v1.md | 未检查 |
| CHK-015 | REQ-006 / 场景级 / TASK-012 | 构建启动 | macOS Apple Silicon构建成功，从SakuraTown入口启动，角色/花瓣/碰撞/相机正常，材质与Shader无缺失 | 未测 | evidence/reviews/CHK-015-v1.md | 未检查 |
| CHK-016 | REQ-006 / 场景级 / TASK-012 | 设备性能 | macOS Player，M1 8GB，1280×720，4房屋6树1地面1角色120粒子；预热10秒采样60秒P95≤16.7ms，纹理≤64MiB，可见tris≤40000 | 未测 | evidence/reviews/CHK-016-v1.md | 未检查 |
| CHK-017 | REQ-006 / 场景级 / TASK-012 | 静态 | blend/FBX/PNG、Unity工程Assets及.meta、Packages锁定文件、ProjectSettings、入口Scene、Player、操作说明和证据齐全，确认版本有效 | 未测 | evidence/reviews/CHK-017-v1.md | 未检查 |
| CHK-018 | REQ-002 / AST-005、AST-006 / TASK-013 | 静态与画面对照 | 角色四方向结构、64×96px画布与脚底锚点一致，花瓣64×64px且透明边缘干净，输入版本与映射齐全，同镜头匹配 G3 | 未测 | evidence/reviews/CHK-018-v1.md | 未检查 |
| CHK-019 | REQ-002 / AST-003 / TASK-014 | 静态与画面对照 | 地面俯视图对应24×16m，道路边界与色板符合规划，版本及映射齐全，同镜头匹配 G3；汇集当前范围拆图完成情况 | 未测 | evidence/reviews/CHK-019-v1.md | 未检查 |

修复项：未开展检查。建筑内部、二维瓦片、自由旋转镜头不适用，依据规格范围。
