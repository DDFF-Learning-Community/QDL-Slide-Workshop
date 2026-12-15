# QDL Slide Workshop

[简体中文](README.md) · **English**

**Question-Driven Learning (QDL)** is a way to study with Codex and build a slide deck as you go. Start with a question, explore it with the agent, and decide what belongs on the slide. The agent creates each slide only after you approve it.

## How a session works

1. **Set the scope.** Tell the agent what you already know, where you get stuck, and what you want to be able to do.
2. **Map the concepts.** Build a knowledge tree together. Use it to order the prerequisites, group related questions into chapters, and choose a question for each slide.
3. **Discuss one slide.** Review the proposed outline. Ask for a concrete example, challenge an explanation, or split a complex question across two slides.
4. **Approve and generate.** Once you confirm the outline, the agent creates the slide, records your progress, and proposes the next question.

## A session in practice

Imagine building a chat interface. You want to show the answer as it arrives and let the user interrupt it. When would you use HTTP streaming, server-sent events (SSE), or WebSocket?

The illustrations below are English adaptations of the [original Chinese screenshots](README.md#实际使用). The conversation appears on the left and the completed slides on the right.

### Ask a follow-up before moving on

Slide 15 shows why one read from an HTTP stream can yield zero, one, or several SSE events. The agent has outlined slide 16 on two-way communication. This is a good time to ask, “If the user clicks Stop while the server is still sending text, how does the server find out?”

![Slide 15 compares HTTP streaming formats while the outline for slide 16 introduces two-way WebSocket messaging.](docs/images/page-discussion-en.png)

### Decide what the next slide should compare

With slide 18 complete, the agent proposes a comparison for slide 19. You can ask it to compare the options using the same chat example and show which direction each message travels.

![Course progress through slide 18, a preview of WebSocket frames, and the proposed comparison for slide 19.](docs/images/course-progress-en.png)

## Installation

You need a version of Codex that supports local plugins. To generate slides, your environment also needs a presentation tool that Codex can use.

Run these commands from the repository root.

```sh
codex plugin marketplace add ./learning-ppt-local
codex plugin add learning-ppt-workshop@learning-ppt-local
```

## Try it in Codex

> Use QDL to teach me how HTTP streaming, SSE, and WebSocket fit together. I know the basics of HTTP requests and responses. I want to choose an approach for a chat interface. Teach me in English. Agree on the scope with me first, then map the concepts. Discuss each slide with me and wait for my approval before creating it.

To explore a detail, try “Show me what happens when I cancel a response halfway through.” When the explanation makes sense, say “Go ahead and generate this slide.”

## Included skills

- [ppt-knowledge-scope](learning-ppt-local/learning-ppt-workshop/skills/ppt-knowledge-scope/SKILL.md) defines the learning goal, scope, and relationships between concepts.
- [ppt-knowledge-plan](learning-ppt-local/learning-ppt-workshop/skills/ppt-knowledge-plan/SKILL.md) turns the knowledge tree into a chapter and slide plan.
- [ppt-page-workshop](learning-ppt-local/learning-ppt-workshop/skills/ppt-page-workshop/SKILL.md) guides the discussion, collects approval, generates each slide, and tracks progress.

## Contributing

See the [contribution guide](CONTRIBUTING.md) for the branch workflow, checks, and release process. If you work with a coding agent, read [AGENTS.md](AGENTS.md) as well. The [changelog](CHANGELOG.md) lists version updates. These project documents are currently in Chinese.
