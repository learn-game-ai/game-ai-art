# game-art-sdd

面向 TRAE 的游戏美术场景制作流程，支持 HD-2D 与 HD-3D，覆盖规格、参考图、资产制作、Unity 场景组装、渲染、交互和最终验收。

## 阅读入口

| 入口 | 内容 |
| --- | --- |
| [文档导航](docs/README.md) | 流程说明、记录模板、填写范例与实验资料 |
| [完整流程](docs/workflow.md) | 制作顺序、阶段交付、审阅确认、交接与变更 |
| [配置导航](.trae/README.md) | 命令、角色、技能和共享规则的职责与入口 |

## 快速开始

1. 在 TRAE 中打开本仓库根目录，进入内置 Agent 会话。
2. 输入场景 ID 和制作目标，例如：

   ```text
   /art-start sakura-town 制作可漫游的 HD-3D 日式小镇，使用 Unity 2021 LTS 与 URP；先编写目标、镜头、设备预算和验收标准，确认规格后制作参考图。
   ```

   制作二维场景时，可将目标改为 HD-2D 森林小径，并说明二维分层、瓦片与四方向角色等需求。
3. 核实图像生成工具、Blender（制作三维模型时）、Unity Editor 和目标平台 Build Support，在规格中明确准确 Editor 版本、渲染管线、Renderer 与包版本，然后确认 G0 规格。
4. 按流程审阅并确认提示词、平面设计图、参考图、资产规划、拆图、成品资产、场景雏形和完整布局；G8 完整布局确认后进入渲染、交互与最终验收。各阶段材料见 [完整流程](docs/workflow.md)。
5. 查询进度时输入 `/art-status sakura-town`；继续制作时输入 `/art-start sakura-town`。

场景记录默认保存在 `scenes/<scene-id>/`，Unity 工程默认位于其 `unity/` 目录。模板和填写范例见 [文档导航](docs/README.md)，Unity 工程与 Player 在实际制作任务中生成。
