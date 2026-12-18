# Verify

Use [`checklist.md`](checklist.md) before you merge. It helps you show that work is
complete.

## One command for all checks

[`justfile`](justfile) runs the linters, the tests, the spelling check, and the
secret check. People and agents use the same command: `just check`.

1. Install [just](https://just.systems/), [typos](https://github.com/crate-ci/typos),
   and [gitleaks](https://github.com/gitleaks/gitleaks).
2. Copy `justfile` to the root folder of your project.
3. On the `check:` line, put the languages that you use. The default is Python.
4. Add `just check` to `AGENTS.md`.

The secret check reads the Git history and the changes that Git knows about. Use
`git add` before you run it. If not, it does not check new files.
