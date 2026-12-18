# Guards

A guard is a tool that finds bad code automatically.

Use the guards in this order:

1. **Linters.** Use a [linter](linters/) for each language. Other people write and
   test the rules.
2. **ast-grep.** Use [ast-grep](ast-grep/) only for problems that the linters
   cannot find. Its strength is opinionated rules: how I want code to look in my
   projects.

Do not use ast-grep as a full linter. The linters already have most of the general
rules.
