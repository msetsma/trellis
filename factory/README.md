# Software factory

**Status: draft.** This page shows the direction of Trellis. Some parts do not
exist yet.

The goal is to write a lot of good code quickly. More agents do not give this
result if you must find each error yourself. The factory must find errors early
and learn from them.

## The line

| Step | Work | Trellis has |
| --- | --- | --- |
| 1. Plan | Write the task and the acceptance criteria. | [`start/`](../start/), [`verify/checklist.md`](../verify/checklist.md) |
| 2. Build | An agent does one task. Agents can do separate tasks at the same time. | [`agents/`](../agents/) |
| 3. Check | Tools reject bad code before a person reads it. | [`guards/`](../guards/): linter configs |
| 4. Review | A person reads a small diff and the evidence. | [`verify/checklist.md`](../verify/checklist.md) |
| 5. Learn | Find errors that occur again. Change the setup. | Not decided yet |
