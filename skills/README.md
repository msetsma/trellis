# Skills

A skill is a folder with a `SKILL.md` file. The file tells an agent how to do one
type of task. Many agents can read this [format](https://agentskills.io/).

To add a skill:

1. Copy [`_template/`](_template/) and give the folder a new name.
2. Write the `name` and the `description`. The agent uses the description to
   decide when to use the skill.
3. Write steps that any agent can do. Do not use the name of a tool that only
   one agent has.
4. Copy the folder to the skill folder of your agent. For Claude Code, this is
   `.claude/skills/`. For Codex, this is `.agents/skills/`.
