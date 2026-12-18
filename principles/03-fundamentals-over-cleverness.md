# P03: Use fundamentals, not clever code

**Status.** Draft.

**Opinion.** Simple, explicit code is best. Handle errors. Use clear names. Do not
use hidden global state. Do not catch all errors silently. Do not use `any`. Do
not use `unwrap()` in library code.

**Why.** Agents and people add errors to clever code, and they cannot see them.

**Enforced by.** The [linters](../guards/linters/) find some of these problems.
The default Clippy rules do not find `unwrap()`.

**Exceptions.** Code that must be fast. Show a benchmark, and explain it in a
comment.
