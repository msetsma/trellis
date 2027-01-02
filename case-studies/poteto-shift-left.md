# How poteto runs a project with agents

**Status: first pass.** This covers one post and its slides. Lauren (poteto)
says more details are coming.

Sources, both from December 2026:

- [The project stats post](https://x.com/poteto/status/2137749795133354178), with 10 slides
- [The three skills post](https://x.com/poteto/status/2137630422595231887), which it quotes

## The main idea

> it's very light on skills and unstructured text. instead, there's a ton of
> mechanical enforcement and extreme Shift Lefts

"Shift left" means catching a problem earlier. Her slides split the work in two:

- **Code, types, and tests** enforce anything mechanical.
- **Skills** hold only judgment that lasts.

## How the work flows

Three Grok Build Projects work on one repo. The Coordinator handles strategy,
triage, and audits. The Feature Engine builds and fixes. The Performance Engine
works on build and runtime speed. She stays involved through the Coordinator,
and four other people work in the Projects too.

**Key:** purple with rounded corners is AI, blue is automated checks.

```mermaid
%%{init: {"flowchart": {"wrappingWidth": 420, "rankSpacing": 36, "nodeSpacing": 36}}}%%
flowchart TD
    Task(["<b>Task</b>"]) --> A("<b>Builder A</b>")
    Task --> B("<b>Builder B</b>")
    A --> R1("<b>Reviewer 1</b>")
    A --> R2("<b>Reviewer 2</b>")
    B --> R1
    B --> R2
    R1 --> Queue["<b>Merge queue</b><br/>Batches of 3 or fewer, core changes alone"]
    R2 --> Queue
    Queue --> Gate{"<b>All pass?</b><br/>Linux, macOS, Windows"}
    Gate -->|Yes| Main(["<b>main</b>"])
    Gate -->|No| Bisect["<b>Bisect</b><br/>Find the bad change"]
    Bisect -->|Good changes| Queue
    Bisect -->|Bad change| Back["<b>Sent back</b>"]

    classDef ai fill:#ddd6fe,stroke:#7c3aed,stroke-width:2px,color:#1f1147
    classDef code fill:#bfdbfe,stroke:#2563eb,stroke-width:2px,color:#0b2559
    classDef good fill:#bbf7d0,stroke:#16a34a,stroke-width:2px,color:#052e16
    classDef bad fill:#fecaca,stroke:#dc2626,stroke-width:2px,color:#450a0a
    class A,B,R1,R2 ai
    class Queue,Gate,Bisect code
    class Main good
    class Back bad
```

- **Blinded builders and reviewers.** Four independent models do the building
  and reviewing. No model reviews its own work.
- **Short reviews.** One or two rounds at most. A reviewer can block only with
  a live repro of the problem.
- **One writer to `main`.** There are no pull requests. Only the merge queue
  writes to `main`, in batches of three or fewer. Core changes go alone.
- **Exact-SHA checks.** CI tests the exact commit that will land.
- **Fail closed.** If a batch fails, nothing lands by default. A bisect finds
  the bad change, and the good ones can still land.

## What she moved earlier

| Problem | Check before merge |
| --- | --- |
| Edge cases in math and state | Formal proofs that cover every possible input |
| Weak tests that only raise coverage | Plant bugs on purpose. If the tests miss them, the commit is blocked. |
| Race conditions that are hard to repeat | Simulations with a seed, so any failure can be replayed exactly |
| Slow loss of speed or memory | Benchmarks that alternate old and new code (ABBA: old, new, new, old) |
| Broken `main` and skipped checks | A merge gate on three operating systems, with guards against checks that do no work |

## How she handles skills

| Job | Skills |
| --- | --- |
| Decide | Design principles, project goals, empirical research |
| Ship | Code review, performance analysis |
| Evolve | Create skill |

She thinks the three "Decide" skills may be the only ones you need in 2027. You
stay involved early on, while you work out the principles and goals and test them.

Each skill edit goes through a blinded A/B eval. If it does worse, it's dropped.
Rules that don't improve results get deleted, and scheduled audits look for more
to fix.

## The numbers

These are her figures for December 22 to 28. Nobody outside the project has
checked them, as far as I know.

| Measure | Result |
| --- | --- |
| Commits on `main` | 4,654 |
| Agents started | 67,223 |
| Reverts | 1 |
| Defects blocked before merge | 227 |
| Issues closed | 1,232 |
| Commits with tests | 69% overall, 91% after the repo was rewritten |

Read them with care:

- **"99.98% clean" matches one revert in 4,654 commits.** That doesn't mean
  99.98% had no bugs. A bug fixed by a later commit wouldn't count, and the
  slides list 952 bug and security fixes.
- **The repo was rewritten partway through.** The chart puts it late on
  December 24, after more than half of the commits had landed.
- **It takes a lot of agents.** That's about 14 agents started per commit. The
  post doesn't give the cost.

## Where this meets Trellis

- **Agrees with [P05](../principles/05-rules-must-be-runnable.md).** A tool
  should enforce a rule when it can. Prose is for judgment.
- **Speaks to an open [thought](../THOUGHTS.md).** Skills that helped one model
  can hurt the next. An A/B eval is a way to catch that.
- **Differs from [Start](../start/).** Trellis protects `main` with pull
  requests. She replaced them with a merge queue and automated checks.

## To dig into

- How is the winner picked when two builders do the same task?
- What does a blinded A/B eval for a skill look like, and how many runs does it need?
- Which checks are worth it for one person with a few agents?
- What did the week cost?
- What had to exist before it was safe to drop pull requests?
- What do the three "Decide" skills say?
