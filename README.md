# game-art-sdd

面向 TRAE 的游戏美术场景制作 SDD，支持按场景选择 **Unity + Blender** 或 **douyin-game-creator**。两种工具模式共用规格、参考、资产规划、G0–G8 确认、任务、审核与交接，分别执行资产制作、组装、渲染、交互和运行验收。

## 阅读入口

| 入口 | 内容 |
| --- | --- |
| [文档导航](docs/README.md) | 流程说明、记录模板、填写范例与实验资料 |
| [完整流程](docs/workflow.md) | 制作顺序、阶段交付、审阅确认、交接与变更 |
| [配置导航](.trae/README.md) | 命令、角色、技能和共享规则的职责与入口 |
| [开发模式](docs/backends.md) | 工具选择、环境准备、旧场景恢复和模式切换 |

## 快速开始

1. 在 TRAE 中打开本仓库根目录，进入内置 Agent 会话。
2. 输入场景 ID 和制作目标，例如：

   ```text
   /art-start sakura-town --backend unity-blender 使用 Unity 2021 LTS 与 URP 渲染管线，制作可漫游的 HD-3D 日式小镇，先编写规格后。
   /art-start island --backend douyin-game-creator HD-3D 参考王者荣耀农场玩法，制作农场小岛，先编写规格。模型使用Tripo模式。项目路径：/Users/bytedance/Library/Application\ Support/AI\ World\ Creator/projects/project-ba91aa84-3079-4715-a108-f16061d1870d
   ```

   制作二维场景时，可将目标改为 HD-2D 森林小径，并说明二维分层、瓦片与四方向角色等需求。
3. 按 [开发模式指南](docs/backends.md#工具准备) 核实本次所需工具，在规格中登记模式、实际环境和运行入口，然后确认 G0。
4. 按流程审阅并确认提示词、平面设计图、参考图、资产规划、拆图、成品资产、场景雏形和完整布局；G8 完整布局确认后进入渲染、交互与最终验收。各阶段材料见 [完整流程](docs/workflow.md)。
5. 查询进度时输入 `/art-status sakura-town`；继续制作时输入 `/art-start sakura-town`。

场景记录保存在 `scenes/<scene-id>/`；工程与平台工作目录由 [模式契约](.trae/rules/art-backends.md#模式登记) 定义。实际工程、资源和运行证据在制作任务中生成；模板文件不代表成品。
