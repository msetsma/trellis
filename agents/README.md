# Agents

[`AGENTS.md.template`](AGENTS.md.template) is the one source of instructions for
all agents. Many agents read `AGENTS.md`. The [agents.md](https://agents.md/)
site has a list.

Some agents read a different file. An adapter tells such an agent to read
`AGENTS.md`. An adapter must not contain project rules.

| Adapter | Files | Effect |
| --- | --- | --- |
| [`claude`](adapters/claude/) | `CLAUDE.md`, `.claude/settings.json` | Imports `AGENTS.md`. Also prevents access to `.env` and `secrets/`. |
| [`gemini`](adapters/gemini/) | `.gemini/settings.json` | Makes `AGENTS.md` the context file. |

Only the `claude` adapter prevents access to secret files. For other agents, set
this in the agent.

## Add an adapter

1. Create the folder `adapters/<name>/`.
2. Put the files in it. Use the same paths that the target repo needs.

Keep `AGENTS.md` short. An agent reads all of it in each session.
