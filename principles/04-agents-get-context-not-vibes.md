# P04: Give agents context

**Status.** Draft.

**Opinion.** Each repo has an `AGENTS.md` file. The file tells the agent how to
build, test, and verify the project. It also contains the project rules. A good
prompt names the files, the commands, and the acceptance criteria.

**Why.** Most bad output comes from bad context, not from a bad model.

**Enforced by.** The templates in [`agents/`](../agents/). The
[`justfile`](../justfile) installs them.

**Exceptions.** None.
