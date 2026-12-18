# Principles

**Status: draft.** I like these principles, but I did not commit to them yet. Do
not add a principle until I make a decision about these five.

| # | Principle | Status | What enforces it now |
| --- | --- | --- | --- |
| [P01](01-verify-before-done.md) | Verify work before you call it done | Draft | Checklist only |
| [P02](02-small-reviewable-diffs.md) | Make small diffs that a person can review | Draft | `AGENTS.md` template only |
| [P03](03-fundamentals-over-cleverness.md) | Use fundamentals, not clever code | Draft | Linters, in part |
| [P04](04-agents-get-context-not-vibes.md) | Give agents context | Draft | `AGENTS.md` template |
| [P05](05-rules-must-be-runnable.md) | Make rules that a tool can run | Draft | Nothing |

## Approve a principle

Use the principle in real work first. Then answer these questions:

1. Did it prevent a real problem? Give an example.
2. Did it slow you down? Was the cost acceptable?
3. Do you agree with each exception?

Change the status to "Approved", or delete the principle.

## Template

```md
# PNN: Title

**Status.** Draft.

**Opinion.** One or two sentences.

**Why.** The problem that occurs without it.

**Enforced by.** Links to the guard, skill, check, or template.

**Exceptions.** When you can ignore it.
```
