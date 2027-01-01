# Lessions I am learning

## Misstakes 
Avoid: writing down what an agent can learn from the code.
Avoid: tracking the same status in two files.
Avoid: starting parallel work before the shared interfaces are settled. Separate files aren't enough.
Avoid: both a gate on every task and one giant final check. Do a short live check per milestone.
Avoid: keeping anything durable outside the repo, or finishing a round without cleanup.

## What Worked Well
- Dependency graph and file claims that let agents work in parallel
- Batch human work don't 


# Thoughts
- Rules in text or prose are going to fail - this should be last line of defense
- Investigate using an external work tracker for agents so work tasks are tracked externally and not in prose. 
- Investigating how to use a TERMS.md file, the main nouns, how they nest, and words to avoid. Agree on core nouns early and fix bad names before it hurts to change.
- Explore a config or another way to set up Beads in a project, plus skills to go with it.
- Make a list of skills, including skills for ast-grep. Harden them with real examples from each language I use.
- Write up the problems I ran into using several local worktrees at once. What files get created? How do I give each worktree its own runtime? What slows down? How do I clean up finished worktrees?
- Think through how much setup each level needs. What changes as I move from one level to the next?
  1. One person, one agent
  2. One person, multiple agents
  3. One person, multiple agents across multiple machines
  4. A team with multiple agents
- Write about having to adapt this whole system and workflow as models and tech change. Example: a recent model performs worse with the skills that made the previous model better, so I'm having to modify them.
- Figure out how to fix project structure. My first thought for a tool is ls-lint, which turns "please keep the repo organized" into a rule that passes or fails.
  - Most linters check the code inside files. ls-lint checks how files are named, where they sit, and how many pile up in one folder, in any language.
  - An agent that dumps everything into a flat folder gets a failed check at commit or in CI, instead of me finding the mess and cleaning it up later.
  - It won't decide on a good structure for me. I define the layout, and it catches anything that breaks it.
- Figure out how to prevent agents from writing comments in the code. In my opinion, only about 1-2% are actually worthwhile. Comments go stale, code doesn't (as fast).
- Use data validators for data entry, like Pydantic for Python, with errors the agent can understand when something is wrong.
  - JSON Schema export: generated from those models, for when I want to hand an agent the data shape in a prompt or tool definition.
