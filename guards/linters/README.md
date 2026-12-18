# Linters

These are the linters and formatters that I like. This folder keeps my configs.

## Linters

| Language | Tool | Config | Command |
| --- | --- | --- | --- |
| Python | [Ruff](https://docs.astral.sh/ruff/) | [`ruff.toml`](ruff.toml) | `ruff check .` |
| Rust | [Clippy](https://doc.rust-lang.org/clippy/) | Default rules | `cargo clippy --all-targets -- -D warnings` |
| TypeScript, Svelte | [ESLint](https://eslint.org/) | [`eslint.config.mjs`](eslint.config.mjs) | `npx eslint --max-warnings 0 .` |
| Shell | [ShellCheck](https://www.shellcheck.net/) | [`.shellcheckrc`](.shellcheckrc) | `shellcheck path/to/*.sh` |
| Go | [golangci-lint](https://golangci-lint.run/) | [`.golangci.yml`](.golangci.yml) | `golangci-lint run` |
| GitHub Actions | [actionlint](https://github.com/rhysd/actionlint) | Default rules | `actionlint` |

For Python types, I also use [ty](https://docs.astral.sh/ty/): `uvx ty check`.

The `.shellcheckrc`, `.golangci.yml`, `.gitleaks.toml`, and `.typos.toml` files use
the default rules now. If I change a rule, I will put the change there.

## Checks for all languages

| Job | Tool | Config | Command |
| --- | --- | --- | --- |
| Find passwords and keys | [gitleaks](https://github.com/gitleaks/gitleaks) | [`.gitleaks.toml`](.gitleaks.toml) | `gitleaks git` |
| Find spelling errors | [typos](https://github.com/crate-ci/typos) | [`.typos.toml`](.typos.toml) | `typos` |

To run all the checks with one command, use the [`justfile`](../../verify/justfile).

## Formatters

| Language | Tool | Config | Command |
| --- | --- | --- | --- |
| Python | Ruff | [`ruff.toml`](ruff.toml) | `ruff format .` |
| Rust | [rustfmt](https://rust-lang.github.io/rustfmt/) | Default rules | `cargo fmt --all` |
| TypeScript, Svelte | [Prettier](https://prettier.io/) | [`.prettierrc.json`](.prettierrc.json) | `npx prettier --write .` |
| Go | golangci-lint | [`.golangci.yml`](.golangci.yml) | `golangci-lint fmt` |
| Lua | [StyLua](https://github.com/JohnnyMorganz/StyLua) | [`stylua.toml`](stylua.toml) | `stylua .` |

## Use a config

1. Copy the config file to the root folder of your project.
2. For ESLint and Prettier, install the packages:

   ```sh
   npm install --save-dev eslint @eslint/js typescript typescript-eslint globals svelte eslint-plugin-svelte prettier prettier-plugin-svelte
   ```

3. Add the commands to `AGENTS.md`, so that each agent uses them.

If you do not use Svelte, remove the Svelte parts from the ESLint and Prettier
configs.

## Keep the configs the same

`ruff.toml` and `stylua.toml` are copies from my
[.dotfiles](https://github.com/msetsma/.dotfiles/tree/main/common/linters). Change
them there first. Then copy them here.
