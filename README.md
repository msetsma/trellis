![Trellis: a vine-covered pergola in a pixel-art night garden](assets/brand/banner.png)

# Trellis

A trellis does not grow the plant. It gives the plant a structure to climb.

That is how I think about working with agents. They do the growing, and I build
the structure. Without it, they do not reach their potential. With it, we get
better results.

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
| [`factory/`](factory/) | The software factory. |
| [`principles/`](principles/) | Draft opinions about how to build software with agents. |
| [`agents/`](agents/) | The `AGENTS.md` template, and adapters for specific agents. |
| [`skills/`](skills/) | A template for agent skills. |
| [`guards/`](guards/) | My linter configs, and a place for opinionated ast-grep rules. |
| [`verify/`](verify/) | A checklist, and one command that runs all checks. |

## People I learned from

- **Ben Holmes**: the talk "Your AI Agent Is Hiding Its Mistakes From You".
- **[poteto](https://x.com/poteto)**: [pstack](https://github.com/cursor/plugins/tree/main/pstack),
  the source of my agent skills.

## License

[MIT](LICENSE)
