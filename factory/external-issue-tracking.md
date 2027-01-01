# External issue tracking

Use a shared tracker when work spans agents, branches, or sessions. It shows
who owns each issue, what's blocked, and what's ready.

## The core loop

Record the priority and dependencies on each issue. Pick the highest-priority
issue that's ready and unassigned.

```mermaid
flowchart LR
    Record[Record issue] --> Pick[Pick ready work]
    Pick --> Claim[Claim issue]
    Claim --> Work[Make the change]
    Work --> Close[Close issue]
    Close --> Pick
```

