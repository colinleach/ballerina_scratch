# Design

## Goal

Teach the `errors` concept: returning error values, telling kinds of error apart, and passing errors on with `check`.

## Learning objectives

- Create and return an error with a message, from a function returning `error?`.
- Create errors of distinct error types, with details.
- Test a result with `is`, tell distinct error types apart, and read an error's details.
- Pass errors on to the caller with `check`.

## Out of scope

- `panic`, `trap` and `checkpanic`, which the concept teaches but no task needs.
- Error causes.
- Defining error types, which the stub does: the tests have to name them.

## Concepts

- `errors`: error values, `T|error` and `error?`, `is` and `check`, details, distinct error types, and panics.

## Prerequisites

- `union-types`, which brings `records`, `nil` and every concept before them.

## Notes for maintainers

- Adapted from `julia/factory-sensors`, which uses exceptions and logging.
  Ballerina has no exceptions, so the checks return errors; and the test framework cannot capture log output, so `monitorMachine` returns a `MachineError` whose `problems` detail holds the messages Julia logs.
- Julia's task 3, defining `MachineError`, is replaced by a stub that declares every error type, since the tests must name them.
- Task 4, `readHumidity`, is new, to practise `check` with both `int|error` and `error?`.
- The tests check that the humidity error's message includes the humidity, but not its exact wording, as in Julia.
