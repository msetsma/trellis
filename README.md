![Trellis: a vine-covered pergola in a pixel-art night garden](assets/brand/banner.png)

# Trellis

I believe a trellis is a good analogy for how to work with agents. A trellis does
not grow the plant. It gives the plant a structure to climb.

Agents do the growing, and I build the structure. Without it, they do not reach
their potential. With it, we get better results.

This repo is where I organize that structure. The examples are mine, but the
concepts should apply broadly.

Trellis works with any coding agent. The examples use Claude Code most often,
but I also use other agents.

> [!WARNING]
> **This repo is a work in progress. It is not ready to use.** Some parts are
> missing or not tested, and anything can change without notice.

## Trellis project layout

| Folder | Contents |
| --- | --- |
| [`start/`](start/) | Two prompts that set up Git, pull requests, and the project files. Also the template for those files. |
| [`factory/`](factory/) | The software factory and [external issue tracking](factory/external-issue-tracking.md). |
| [`principles/`](principles/) | Draft opinions about how to build software with agents. |
| [`lexicon/`](lexicon/) | Terms and concepts by area, so you can tell an agent exactly what you want. |
| [`agents/`](agents/) | The `AGENTS.md` template, and adapters for specific agents. |
| [`skills/`](skills/) | A template for agent skills. |
| [`guards/`](guards/) | My linter configs, and a place for opinionated ast-grep rules. |
| [`verify/`](verify/) | A checklist, and one command that runs all checks. |
| [`case-studies/`](case-studies/) | How other engineers work with agents. So far: [poteto](case-studies/poteto-shift-left.md) and [Sergii Makarevych](case-studies/sermakarevich-llm-forest.md). |

## Where these opinions come from

I formed most of these opinions in the last 90 days. In that time I used about
22 billion tokens in 1,100 agent sessions, and those sessions started more than
8,000 subagents.

The work was in Python, Rust, and TypeScript. It included document parsing,
desktop apps, hardware protocols, a compiler, and tools for the agents
themselves. Some of it was new code, and some was a large refactor of old code.

The talks and the work of other engineers also shaped these opinions:

- **Ben Holmes**: the talk "Your AI Agent Is Hiding Its Mistakes From You".
- **[poteto](https://x.com/poteto)**: [pstack](https://github.com/cursor/plugins/tree/main/pstack),
  the source of my agent skills.
