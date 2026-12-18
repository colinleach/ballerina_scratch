# Design

## Goal

Teach the `randomness` concept: importing `ballerina/random`, and using `createDecimal` and `createIntInRange` to make random values and choices.

## Learning objectives

- Import `ballerina/random`.
- Scale `random:createDecimal()` to a range of `float`s.
- Use `random:createIntInRange`, with its end excluded, and handle its `int|random:Error` result with `check`.
- Pick a random member of an array with a random index.
- Make a random value with a fixed number of decimal places from a random `int`.
- Pick several different members of an array, without changing it.

## Out of scope

- Seeding, which `ballerina/random` does not offer, and random numbers for security.

## Concepts

- `randomness`: the `ballerina/random` module.

## Prerequisites

- `string-templates` and `errors`, and through them `arrays`, `loops`, `strings`, `numbers` and `union-types`.

## Notes for maintainers

- Adapted from `julia/captains-log`, whose five tasks are kept; Julia's planet classes are characters, which are one-letter strings here.
- The tests are statistical, since `ballerina/random` cannot be seeded: each calls a function 200 or 1000 times, and checks every result, and that the results cover the range.
  The chance of a correct solution failing any of them is far below one in a billion.
- The tests cannot check that the included ends of a range can be reached, 9999 in task 2 and 42000.0 in task 4, since each has about a 1 in 10,000 chance per call; a solution that leaves one out passes, so the instructions and hints stress them, and a mentor can check.
- The stub does not import `ballerina/random`, since an unused import is a compile error.
- `Dependencies.toml` must be generated with the **exemplar** in place, not the stub, so that it lists `random` and `time`.
  A `Dependencies.toml` generated from the stub does not, and then `bal test --offline` fails on any solution that imports `random`, with `cannot resolve module ballerina/time:2.7.0`.
  Running `bal test` on the stub in the exercise directory rewrites the file, so run it only on a copy.
  `practice/dnd-character` has a `Dependencies.toml` with the same entries.
- Task 5's test that the list is unchanged needs the student to copy the array; the hints say why.
- `distinct` and `limit` are reserved words in Ballerina, which matters when naming variables in the tests.
