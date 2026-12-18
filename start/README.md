# Start here

This page is for people who are new to coding agents but familiar with development and code. 
The goal is 60% of the result for 10% of the effort.

You do not need hooks, type checks, skills or other fancy things.

## Before you start

You need:

- A project folder and a coding agent.
- A [GitHub](https://github.com/) account.
- [Git](https://git-scm.com/downloads), with your name and email set.
- The [GitHub CLI](https://cli.github.com/) (`gh`), signed in.

Set your name and email, and sign in. You do this one time on each computer:

```sh
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
gh auth login
gh auth setup-git
```

Sign in yourself. Do not give a password or a token to the agent. To check that
you are ready, run `git --version` and `gh auth status`.

> [!IMPORTANT]
> On a free personal account, GitHub protects `main` only in public
> repositories. For a private repository, you need GitHub Pro.

## 1. Set up Git and protect main

Agents change many files quickly. With Git you can see each change and undo it.
With a protected `main`, nothing gets in without a pull request.

Open your agent in your project folder and paste this prompt:

```text
Set up Git and GitHub for this project. Do not change my code. If a step is
already done, skip it. If a step fails, stop and tell me.

1. Check that git and gh are installed, that git has my name and email, and that
   "gh auth status" shows that I am signed in. If not, tell me what to run. Do
   not ask me for a password or a token.
2. If this folder is not a Git repository, create one with the branch "main". If
   it is one, keep its history and its default branch.
3. Add a .gitignore for this project if there is none. Look for passwords, keys
   and .env files. They must not be in a commit.
4. If there are no commits, show me the files for the first commit and wait for
   my approval. If the folder is empty, use a short README.md.
5. If there is no GitHub repository, ask me for the name, and if it must be
   public or private. Tell me that a free personal account can protect main only
   in a public repository. Then create it and push the default branch.
6. Show me the existing rulesets: gh api repos/{owner}/{repo}/rulesets
   If none protects the default branch, save this JSON in a temporary file
   outside the project:

{
  "name": "Protect main",
  "target": "branch",
  "enforcement": "active",
  "conditions": {
    "ref_name": { "include": ["~DEFAULT_BRANCH"], "exclude": [] }
  },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 0,
        "dismiss_stale_reviews_on_push": false,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_review_thread_resolution": false
      }
    }
  ]
}

   Then run:
   gh api --method POST repos/{owner}/{repo}/rulesets --input <the file>
   If GitHub says that I must upgrade, do not make the repository public. Give
   me the options and wait.
7. Read the rules for the default branch from GitHub and show them to me:
   gh api repos/{owner}/{repo}/rules/branches/<default branch>
   Do not test them with a push to the default branch.

When you finish, show me the link to the repository and what you changed.
```

The rules block direct pushes, force pushes, and deletion of `main`. They apply
to you and to the agent. They do not require an approval, because GitHub does
not let you approve your own pull request. If you work with a team, change
`required_approving_review_count` to `1`.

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

1. Create a branch from main for this setup. Do not commit to main.
2. Clone https://github.com/msetsma/trellis into a temporary folder outside this
   project. Copy everything in its start/template/ folder to the root folder of
   this project. Then delete the temporary folder.
3. If a file exists, do not replace it. Show me the parts that are missing, and
   add them after I approve.
4. Read AGENTS.md, the files in docs/, and the files in this project. Then ask me
   about the project, one question at a time: what it does, who uses it, where
   it is now, how to run, test and deploy it, and what the goal is.
5. Replace each {{...}} placeholder. Keep the HTML comments: they show the format
   of each entry. Put the first task in docs/PLAN.md. If you do not know a fact,
   write "Unknown". Do not guess. Do not add general coding advice.
6. If your tool does not read AGENTS.md or CLAUDE.md, also create the file that
   your tool reads. In that file, tell the tool to read AGENTS.md.

When you finish, show me what you changed. After I approve it, open a pull
request into main.
```

You can also copy the files in [`template/`](template/) yourself. Then use the
same prompt without step 2.

## 3. Use these requests each day

`AGENTS.md` tells the agent what to do for each request. You do not need to name
the files.

| You want to | Say this |
| --- | --- |
| Start work | `Start next` |
| Add a feature | `Add a feature: <your idea>` |
| Plan a feature | `Plan F1` |
| Report a bug | `Report a bug: <what happened>` |
| Fix a bug | `Fix B1` |
| Record a decision | `Record a decision: <your choice and the reason>` |
| Stop work and open a pull request | `Stop` |
| Merge the pull request | `Merge` |

## 4. Do these four things

1. Give the agent one small task at a time.
2. Look at the result and the pull request yourself. Do not trust the word "done".
3. Use one branch and one pull request for each task. Start with one agent. Use
   worktrees only when you have more than one agent at the same time.
4. Start a new chat for each new task. The files in `docs/` keep the history.
