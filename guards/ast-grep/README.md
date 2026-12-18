# ast-grep

[ast-grep](https://ast-grep.github.io/) finds code by its structure, not by its
text. Use it for opinionated rules that a linter does not have.

| Path | Contents |
| --- | --- |
| `sgconfig.yml` | The project file. It tells ast-grep where to find the rules and the tests. |
| `rules/<language>/` | One YAML file for each rule. |
| `rule-tests/` | One test file for each rule. |

ast-grep looks for `sgconfig.yml` when it starts. To use the file from a different
folder, add `--config path/to/sgconfig.yml`.

## Add a rule

1. Make sure that your linter cannot find the problem.
2. Find a real example of the problem in your code.
3. Create `rules/<language>/<rule-id>.yml`.
4. Create `rule-tests/<rule-id>-test.yml`. Add bad code that the rule must find.
   Add good code that looks almost the same.
5. Run `ast-grep test --skip-snapshot-tests` in this folder.
6. Run the rule on a real project. Read each result.

The ast-grep site explains [rules](https://ast-grep.github.io/guide/rule-config.html)
and [tests](https://ast-grep.github.io/guide/test-rule.html).
