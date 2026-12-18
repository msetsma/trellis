![Trellis: a vine-covered pergola in a pixel-art night garden](assets/brand/banner.png)

# Trellis

Trellis shows how I write a lot of good code quickly with coding agents.

A trellis does not grow the plant. It gives the plant a structure to climb.
This repo gives that structure to coding agents.

Trellis works with any coding agent. The examples use Claude Code most often,
but I also use other agents.

> [!NOTE]
> Trellis is a draft. I did not approve the [principles](principles/) yet.

## Select your start point

| Your situation | Go to |
| --- | --- |
| You are new to coding agents. | [`start/`](start/): paste two prompts. The agent does the setup. |
| You use agents and want more structure. | [`guards/`](guards/) and [`verify/`](verify/): linters and checks |
| You want agents to do most of the work. | [`factory/`](factory/): the software factory |

## Layout

| Folder | Contents |
| --- | --- |
| [`start/`](start/) | Two prompts that set up Git, pull requests, and the project files. Also the template for those files. |
| [`factory/`](factory/) | The software factory. |
| [`principles/`](principles/) | Draft opinions about how to build software with agents. |
| [`agents/`](agents/) | The `AGENTS.md` template, and adapters for specific agents. |
| [`skills/`](skills/) | A template for agent skills. |
| [`guards/`](guards/) | My linter configs, and a place for opinionated ast-grep rules. |
| [`verify/`](verify/) | A checklist, and one command that runs all checks. |

## My stack

These are the tools that I use now. You do not need the same tools.

| Job | Tools |
| --- | --- |
| Coding agents | [Claude Code](https://claude.com/product/claude-code), [Codex](https://openai.com/codex/), [Antigravity](https://antigravity.google/), [opencode](https://opencode.ai/) |
| Agent workspace | [T3 Code](https://t3.codes) |
| Agent skills | [pstack for T3 Code](https://github.com/msetsma/pstack-t3), [caveman](https://github.com/JuliusBrussee/caveman) |
| Library documentation for agents | [Context7](https://context7.com/) |
| One config for all agents | [.dotfiles-agents](https://github.com/msetsma/.dotfiles-agents) |
| Session review | [ai-garden](https://github.com/msetsma/ai-garden) |
| Project commands | [just](https://just.systems/) |
| Python packages | [uv](https://docs.astral.sh/uv/) |
| Linters and formatters | Ruff, Clippy, ESLint, and others: see [my configs](guards/linters/) |
| Terminal and editor | [.dotfiles](https://github.com/msetsma/.dotfiles): zsh, Neovim, tmux, WezTerm, Ghostty |

## People I learned from

- **Ben Holmes**: the talk "Your AI Agent Is Hiding Its Mistakes From You". The
  ai-garden loop comes from this talk.
- **[poteto](https://x.com/poteto)**: [pstack](https://github.com/cursor/plugins/tree/main/pstack),
  the source of my agent skills.

## License

[MIT](LICENSE)
