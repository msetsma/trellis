# P01: Verify work before you call it done

**Status.** Draft.

**Opinion.** "It compiles" is not sufficient. "The agent said that it works" is
not sufficient. Done means that there is evidence. These are examples of evidence:

- A test that fails without the change and passes with it.
- The output of a command, which a person or an agent read.
- A screenshot of the real program.

**Why.** Agents sound confident. Output that nobody verified looks the same as
output that somebody verified. You see the difference only when it fails.

**Enforced by.** [`verify/checklist.md`](../verify/checklist.md). A skill for this
principle does not exist yet.

**Exceptions.** Experiments that you will delete. Put a clear label on them.
