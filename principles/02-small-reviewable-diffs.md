# P02: Make small diffs that a person can review

**Status.** Draft.

**Opinion.** Make one change for one purpose. If I cannot review it in one
session, it is too large. Put a refactor and a behavior change in different
commits.

**Why.** An agent can easily make a diff of 2,000 lines. Nobody reviews such a
diff fully.

**Enforced by.** [`agents/AGENTS.md.template`](../agents/AGENTS.md.template) tells
the agent to stop and divide the work. No tool checks this.

**Exceptions.** Generated code, lockfiles, and simple renames. Write this in the
commit message.
