# Start here

The goal is 60% of the result for 10% of the effort... a good starting point.
You do not need hooks, type checks, skills or other fancy things.

## How it works: one agent

You decide what to build and check the result. The agent does the work between.
This loop is for one agent that does one task at a time. Start with this.

```mermaid
flowchart LR
    New["New task"] --> Plan --> Approve["You approve"] --> Build --> PR["Pull request"] --> Review["You review"] --> Merge["Merge PR"]
    Review -- "needs changes" --> Build
    Merge --> New
```

1. **Plan.** You give an idea. The agent divides it into small tasks, and shows
   you a plan for the first one.
2. **Branch.** You approve the plan. The agent creates a branch from `main`, so
   `main` does not change while it works.
3. **Build.** The agent builds and tests the task. Then it commits and pushes the
   branch.
4. **Review.** The agent opens a pull request. You look at the changes. If
   something is wrong, the agent fixes it on the same branch.
5. **Merge.** When you say so, the agent merges into `main` and deletes the
   branch.
6. **Repeat.** The files in `docs/` remember what is done and what is next, so
   you can start each task in a new chat.

## Before you start

You need a local project folder, a coding agent, and a
[GitHub](https://github.com/) account. The agent sets up the other things.

## 1. Set up Git and pull requests

With Git you can see and undo each change that an agent makes.
With a protected `main`, each change needs a pull request.

Open your agent in your project folder and paste this prompt:

```text
Set up Git, GitHub and pull requests for this project. Skip what is already
done. Do not change my code.

1. Make sure that git and the GitHub CLI (gh) are installed, that git has my name
   and email, and that gh is signed in. Ask before you install anything. I sign
   in myself with "gh auth login". Never ask for a password or a token.
2. Create the Git repository and a .gitignore if there is none. Keep passwords,
   keys and .env files out of Git. If there are no commits, show me the files,
   then make the first commit after I approve. Use "main" as the default branch.
   If the project uses another name, ask me before you rename it.
3. Create the GitHub repository if there is none. Ask me for the name, and public
   or private. A free personal account can protect only public repositories.
   Push the default branch.
4. Check that the default branch requires pull requests, and blocks force pushes
   and deletion. If a rule is missing, download
   https://raw.githubusercontent.com/msetsma/trellis/main/start/protect-main.json
   to a temporary folder and show it to me. Then run:
   gh api --method POST repos/{owner}/{repo}/rulesets --input <downloaded file>
   If GitHub refuses, give me the options. Do not make the repository public.
5. Show me the active rules: gh api repos/{owner}/{repo}/rules/branches/<branch>
```

[`protect-main.json`](protect-main.json) blocks direct pushes, force pushes, and
deletion, also for you. It requires no approval, because you cannot approve your
own pull request on GitHub.

## 2. Set up the project files

This setup gives your project these files:

| File | What it holds |
| --- | --- |
| `AGENTS.md` | The commands, the file map, and what to do for each request. The agent reads it in each session. |
| `CLAUDE.md` | One line that tells Claude Code to read `AGENTS.md`. |
| `docs/PLAN.md` | The goal, the one task now, and the next tasks. |
| `docs/FEATURES.md` | Feature ideas and shipped features. |
| `docs/BUGS.md` | Open bugs. |
| `docs/BUG_FIXES.md` | Fixed bugs, one line for each. |
| `docs/DECISIONS.md` | Choices that are hard to change, and the reasons. |
| `docs/TERMS.md` | The main words of the project. |

Open your agent in your project folder and paste this prompt:

```text
Set up this project with the Trellis starter files. Do not write code yet. Do
not install anything yet.

1. Create a branch from main for this setup. Do not commit to main. If the
   default branch has another name, use that name here and in AGENTS.md.
2. Copy all the files from this folder to the root folder of this project:
   https://github.com/msetsma/trellis/tree/main/start/template
   Keep the same folders. Download the exact files. Do not rewrite them.
3. If a file exists, do not replace it. Show me the parts that are missing, and
   add them after I approve.
4. Read AGENTS.md, the files in docs/, and the files in this project. Then ask me
   about the project, one question at a time: what it does, who uses it, and how
   to run, test and deploy it.
5. Replace each {{...}} placeholder, but do not change docs/PLAN.md. We make the
   plan later. Keep the HTML comments: they show the format of each entry. If you
   do not know a fact, write "Unknown". Do not guess. Do not add general coding
   advice.
6. If your tool does not read AGENTS.md or CLAUDE.md, also create the file that
   your tool reads. In that file, tell the tool to read AGENTS.md.

When you finish, show me what you changed. After I approve it, open a pull
request into main.
```

Review the pull request, then say `Merge`. Start a new chat for the plan.

## 3. Make a clear plan

Do not start to build if the plan is not clear. The agent will guess, and you
will get the wrong thing quickly. Time that you spend here saves the most work
later.

Your plan is clear when you can answer these questions:

- Who is it for, and what problem does it solve?
- What is the smallest version that is useful?
- What will it not do?
- How will you know that the first task is done?

Say `Make a plan`. The agent asks you about what is not clear.

If you already have notes or documents, give them to the agent:

1. Collect what you have: notes, documents, emails, screenshots, links, or old
   chats. It does not need to be tidy.
2. Put it in one folder outside the project, so that private files do not get
   into Git.
3. Paste this prompt:

```text
Make a plan from everything in <path to the folder>. Tell me what is missing and
what does not agree. Ask me about it, then show me the plan for approval.
```

Read the plan and correct it before you approve it. Then review the pull request
and say `Merge`.

## 4. Use these requests each day

`AGENTS.md` tells the agent what to do for each request. You do not need to name
the files. Most days you need only two: say `Start next`, approve the plan,
review the pull request, and say `Merge`.

| You want to | Say this |
| --- | --- |
| Make or change the plan | `Make a plan` |
| Build the next task | `Start next` |
| Add a feature | `Add a feature: <your idea>` |
| Plan a feature | `Plan F1` |
| Report a bug | `Report a bug: <what happened>` |
| Fix a bug | `Fix B1` |
| Record a decision | `Record a decision: <your choice and the reason>` |
| Stop early and save the work | `Stop` |
| Merge the pull request | `Merge` |
