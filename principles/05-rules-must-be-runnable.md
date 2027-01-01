# P05: Make rules that a tool can run

**Status.** Draft.

**Opinion.** If a rule has a clear pass or fail answer, make the check
deterministic. The same inputs should give the same answer every time.
Build the check into the action so it runs even if the model never sees
the skill or the instructions. Test the check in CI.

**Why.** Suppose an agent follows a rule 95% of the time. In 100 attempts,
that's five misses on average. If one miss sends two agents to work on the
same issue, you have to spot the duplicate work, compare the changes, and
decide what to keep. The time you lose can wipe out the time you saved.

Even a perfect reader can follow stale instructions. A command changes,
but the old steps stay in a skill. Someone closes a bug, but the plan still
lists it as open. That's how documents rot.

**Example.** When starting work on an issue,
have the tracker pick and claim a ready issue in one operation. If it returns
no issue, the code that starts the task stops there.

**Enforced by.** Trellis doesn't enforce this across projects. For each
rule, ask what would stop the action if the agent skipped the instructions.
If the answer is "nothing," the rule still depends on the agent.

**Exceptions.** Use judgment where the answer depends on the goal. A tracker
can check whether an issue has an owner. You decide whether the feature is
worth building.
