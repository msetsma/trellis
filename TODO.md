# To do

These are things that I want to add or look into.

## Finish the first version

- [ ] Rename my local folder to `trellis`.
- [ ] Test the two prompts in [`start/`](start/) on a new project.
- [ ] Read the draft [principles](principles/). Keep, change, or delete each one.
- [ ] Make sure that the stack table in the [README](README.md) is correct.

## Add

- [ ] A GitHub Actions template that runs `just check`.
- [ ] A `just check` command for Trellis itself, to check the docs.
- [ ] More Go linters in [`.golangci.yml`](guards/linters/.golangci.yml), when I write more Go.

## Look into

- [ ] A Git hook that runs gitleaks before each commit.
- [ ] The first opinionated [ast-grep](guards/ast-grep/) rules.
- A `just install` option that copies the linter configs and the `justfile`.

2. **Give each fact one home.** Rules, plan, open bugs, decisions and evidence each have one owning file. Status changes in only one place.
