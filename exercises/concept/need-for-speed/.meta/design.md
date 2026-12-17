# Design

## Goal

Teach the `records` concept: defining record types, and creating, reading and changing records.

## Learning objectives

- Define a closed record type with fields.
- Give a field a default value (optional: a literal with every field also works).
- Create records with record literals, including the shorthand `{distance}`.
- Read and update fields with `.`.
- Know that a record passed to a function is shared, so the function's changes are seen by the caller.

## Out of scope

- Open records, optional fields, `?.`, `clone()`, `===` and destructuring, which `about.md` covers but no task needs.

## Concepts

- `records`: record types, literals, field access and update, defaults and optional fields.

## Prerequisites

- `nil`, which brings `strings`, `loops`, `arrays`, `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `go/need-for-speed`, with its tasks and test values, plus a test that drives a new car twice, and the instructions' example for task 4.
- As in Go, the student defines the fields of `Car` and `Track`.
  The stub declares both types with no fields, so that its function signatures compile.
- The tests never name a field, so that they compile whatever fields the student's types have:
  - they compare results with map literals, which `assertEquals` finds equal to a record with the same fields;
  - they build cars in a given state with the test helper `testCar`, which converts a map to a `Car` with `cloneWithType` at run time, and panics, failing only its own test, if the fields do not match.
  `testCar` is a top-level name in the test file, which a student is unlikely to choose.
- Go's `Drive` returns a changed copy; here `drive` changes the car it is given and returns it, since records are shared.
  The tests check only the result, so returning a changed copy also passes.
