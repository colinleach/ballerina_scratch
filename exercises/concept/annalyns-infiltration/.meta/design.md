# Design

## Goal

Teach the `booleans` concept: the `boolean` type and its operators.

## Learning objectives

- Know the `boolean` type and its two values, `true` and `false`.
- Use `!`, `&&` and `||`.
- Combine several operators in one expression, using precedence or parentheses.
- Write functions with `boolean` parameters and a `boolean` result.

## Out of scope

- `if`, comparisons and `==` on booleans, which belong to the `conditionals` concept.
- Short-circuit evaluation, which `about.md` covers but no task needs.
- Converting booleans to and from strings.

## Concepts

- `booleans`: the `boolean` type, `!`, `&&` and `||`, and their precedence.

## Prerequisites

- `basics`: functions with typed parameters and results.

## Notes for maintainers

- The tests of tasks 2 to 4 are data-driven: a `dataProvider` function returns a map from a description of the characters' state, such as `"archer awake, no dog"`, to the arguments and the expected result.
  Each case is reported as its own test, named `<function>#<description>`, so a failing test says which state is wrong.
- The tables are those of the Julia tests, with the one spying case that Julia leaves out (knight and archer awake, prisoner asleep), so every combination is tested.
- The exemplar uses only boolean operators: `if` is not available, since `conditionals` is not a prerequisite.
