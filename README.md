# game-art-sdd

面向 TRAE 的游戏美术场景制作流程，覆盖 HD-2D 与 HD-3D，从规格、参考图到资产、Unity 场景、构建与验收。

- [开始使用](references/art-sdd/README.md)：命令、流程和示例。
- [配置导航](.trae/documents/README.md)：commands、agents、skills、rules、documents 的分工。
- [完整流程](references/art-sdd/workflow.md) · [记录模板](references/art-sdd/templates/)。

在 TRAE 打开本仓库，输入：

```text
/art-start sakura-town 使用 Unity 2021 LTS 与 URP 制作 HD-3D 日式小镇，先编写规格，确认后制作参考图
/art-start hamlet-farm 使用 Unity 2021 LTS 与 URP 渲染；参考王者荣耀农场玩法，制作 Q 版卡通农场，先编写规格，确认后制作参考图
```

流程先编写规格并提交用户确认（G0），再编写参考图提示词并提交人工审核（G1），审核通过后生成平面设计图并提交人工审核（G2），再依次确认场景参考图（G3）、资产规划与独立提示词（G4）、拆图成果（G5）、逐项成品资产（G6）和场景雏形（G7）。

新场景保存在 `scenes/<scene-id>/`，Unity 工程默认位于其 `unity/` 目录；教程、模板与填写示例位于 `references/`。
