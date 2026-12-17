# Design

## Goal

Teach the `basics` concept: enough Ballerina to understand the structure of an Exercism exercise, and to complete its functions.

## Learning objectives

- Read a function definition: `public`, typed parameters, the `returns` type and `return`.
- Write a function body that returns the result of an expression.
- Use `+`, `-` and `*` on `int` values.
- Define a module-level constant with `const`, and use it in a function.
- Call a function, including from inside another function.
- Replace a `panic` placeholder with working code.

## Out of scope

- Division, remainders, `float` and `decimal`, which belong to the `numbers` and `decimal` concepts.
- Conditionals and booleans.
- Strings, beyond the placeholder's message.
- `import`, `main`, `var` and `final`, which `about.md` covers but no task needs.

## Concepts

- `basics`: functions, `int` values, constants and simple arithmetic.

## Prerequisites

There are no prerequisites.

## Notes for maintainers

- The stub declares the constant with the wrong value, `-1`, and every function with a `panic` placeholder.
  A missing constant or function would be a compile error, which fails every test at once.
  Writing a function from scratch is left to later exercises.
- Each task's tests are in a group, `task-N`, so one task can be run with `bal test --groups task-N`.
- The exemplar adds a constant of its own, `MINUTES_PER_LAYER`; the tests declare nothing, so a student's own names cannot clash with them.
