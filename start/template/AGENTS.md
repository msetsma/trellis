# {{PROJECT_NAME}}

{{One or two sentences: what this project does and who uses it.}}

## Commands

- Install: `{{install}}`
- Run: `{{run}}`
- Build: `{{build}}`
- Test: `{{test}}`
- Lint and type check: `{{lint}}`
- Deploy: `{{deploy}}`

## Where things live

| File | What it holds | Use it when |
| --- | --- | --- |
| `docs/PLAN.md` | The goal, the task now, and the next tasks | You choose, start, or finish work |
| `docs/FEATURES.md` | Feature ideas and shipped features | You add, plan, or ship a feature |
| `docs/BUGS.md` | Open bugs | You find or fix a bug |
| `docs/BUG_FIXES.md` | Fixed bugs, with cause and test | A bug looks familiar, or you fixed one |
| `docs/DECISIONS.md` | Lasting choices, reasons, and open questions | You change the design, the data, or a dependency |
| `docs/TERMS.md` | The main words of the project | You name something, or add a new concept |

## Requests

| Request | Do this |
| --- | --- |
| Make a plan | Read all the notes and documents that the user gives. Say where they do not agree. Ask the user one question at a time until the goal, the users, the first useful version, and what it does not do are clear. Give options and a recommendation. Show the plan and wait for approval. Then write the goal and the first tasks in `docs/PLAN.md`, other ideas in `docs/FEATURES.md`, and choices in `docs/DECISIONS.md`. Do not write code. |
| Start next | Take the "Now" task in `docs/PLAN.md`. If it is empty, move up the first task in "Next" that waits on nothing. If there is no task, make a plan first. Show your plan and wait for approval. Then build and test it, and open a pull request. |
| Add a feature | Add it to "Ideas" in `docs/FEATURES.md`. Ask about what is not clear. Do not write code. |
| Plan a feature | Ask about what is not clear. Divide it into tasks in `docs/PLAN.md`. Do not write code. |
| Report a bug | Find the steps to see it again. Add it to `docs/BUGS.md`. Do not fix it. |
| Fix a bug | Search `docs/BUG_FIXES.md` for the same bug. Show the bug, fix it, and show the result. Move it to `docs/BUG_FIXES.md`. Open a pull request. |
| Record a decision | Add it to `docs/DECISIONS.md`. Update the tasks that waited for it. |
| Stop | Update `docs/`. Commit, push, and open or update the pull request. Report what is done, what is not tested, and what is next. |
| Merge | Check that the pull request has no conflicts and no failed checks. Merge it. Delete its branch and worktree. Update `main`. |

## Git

- `main` is protected. Make each change on a new branch from `main`, also a
  change to `docs/`. Examples: `feat/F1-export`, `fix/B1-last-row`.
- If more than one agent works at the same time, use a separate worktree for
  each branch.
- When the work is complete, commit, push, and open a pull request into `main`.
  This includes work that changes only `docs/`. Merge only when the user asks.

## Rules for these files

- Update `docs/` in the same change as the code. Write each fact in one file. In
  other files, use its ID (`F1`, `B1`). Do not use an ID again.
- Do not build an idea from `docs/FEATURES.md` until it has a task in
  `docs/PLAN.md`.
- If you find a bug that is not part of the task, add it to `docs/BUGS.md`. Do
  not fix it.
