# QDL Slide Workshop

**简体中文** · [English](README.en.md)

**Question-Driven Learning · 和 Agent 一边追问、一边做课件。**

QDL Slide Workshop 是一组 Codex 插件技能。你从一个想弄懂的问题出发，Agent 和你讨论概念、梳理知识树，再把每个已经确认的问题做成一页教学幻灯片。最后得到一份沿着你实际学习路径展开的课件。

## QDL 怎么运作

1. **界定问题。** 先说你想学什么、已经懂什么、哪里最困惑。和 Agent 一起确定范围与关键概念的关系。
2. **安排学习顺序。** 用整体知识树串起先修概念、章节和每页的核心问题。
3. **讨论当前页。** Agent 展示当前页的知识树并解释关键关系。你可以继续追问、要求举例、调整范围，或把一个复杂问题拆成两页。
4. **确认后生成。** 你明确确认后，Agent 生成当前页，更新进度，再给出下一页的问题和知识树。

**每页循环**　提出问题 → 展开知识树 → 讲解和追问 → 确认 → 生成一页

## 实际使用

下面是一次关于 HTTP 流式响应、SSE 和 WebSocket 的学习。左侧是与 Agent 的讨论，右侧是已经生成的课件。

![P15 展示 HTTP 流式响应与 SSE 的关系，左侧列出待讨论的 P16 WebSocket 知识树](docs/images/page-discussion.jpg)

生成 P15 后，Agent 提出 P16 的知识树。你可以先追问客户端和服务端为什么都能主动发送消息，再确认这一页怎么讲。

![左侧展示课程进度及 P19 的知识树，右侧预览已生成的 P18](docs/images/course-progress.png)

学到 P19 时，可以回看全章进度，并在出页前调整 HTTP、SSE 与 WebSocket 的比较维度。

## 安装

需要支持本地插件的 Codex。生成幻灯片还需要当前环境可用的演示文稿工具。

从本仓库根目录执行：

```sh
codex plugin marketplace add ./learning-ppt-local
codex plugin add learning-ppt-workshop@learning-ppt-local
```

装好后，在 Codex 中发起一次学习对话，例如：

> 用 QDL 带我弄懂 HTTP 流式响应、SSE 和 WebSocket。我懂基本的 HTTP 请求和响应，想知道三个概念怎么联系，以及做 Agent 界面时怎么选。先跟我确认学习范围，再规划知识树。每一页先讲解并等我确认，然后再生成幻灯片。

讨论到某一页时，可以说「这里为什么需要双向通信？用一个停止生成的例子讲一下」。准备好后就说「可以，生成当前页」。

## 包含的技能

- [ppt-knowledge-scope](learning-ppt-local/learning-ppt-workshop/skills/ppt-knowledge-scope/SKILL.md) 确认学习目标、范围和概念关系。
- [ppt-knowledge-plan](learning-ppt-local/learning-ppt-workshop/skills/ppt-knowledge-plan/SKILL.md) 把整体知识树转换成章节和页面计划。
- [ppt-page-workshop](learning-ppt-local/learning-ppt-workshop/skills/ppt-page-workshop/SKILL.md) 逐页讨论、确认、生成和记录进度。

## 参与开发

从 [贡献指南](CONTRIBUTING.md) 了解个人分支、验证和发布流程。使用 Agent 开发时请阅读 [AGENTS.md](AGENTS.md)。版本变化见 [更新记录](CHANGELOG.md)。
