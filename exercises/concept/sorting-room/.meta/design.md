# Design

## Goal

Teach the `union-types` concept: values that may have one of several types, and testing and narrowing them with `is`.

## Learning objectives

- Accept a union type, such as `int|float`, as a parameter, and narrow it with `is`.
- Handle a union returned by a library function, `int|error` from `int:fromString`, by narrowing it.
- Test an `anydata` value against several types, including a union and record types, and use the narrowed value.

## Out of scope

- Singleton types and naming unions, which the concept teaches but no task needs.
- Error handling beyond `is int`, which the `errors` concept teaches.
- `match`, which cannot test the type of a value except through binding patterns.

## Concepts

- `union-types`: union types, `is` and narrowing, singleton types, `anydata` and structural typing.

## Prerequisites

- `records`, which brings `nil` and every concept before it.

## Notes for maintainers

- Adapted from `go/sorting-room`, which relies on Go interfaces and type switches.
  Go's `NumberBox` interface becomes a record with an `int|float` field.
  Go's `FancyNumberBox` has two implementations with the same shape, which Go tells apart by type; Ballerina's types are structural, so they could not be told apart.
  Instead, a `FancyNumberBox` holds a string that may not be a number, which brings in `int|error`.
- The stub declares both record types, since defining records is not what this exercise practises.
- Tasks 1 and 2 can be solved without `is`, since `<float>number` converts an `int|float` directly; the hints suggest `is`, and tasks 3 and 5 cannot be solved without narrowing.
- `toFixedString` is not taught by any concept; the instructions name it, since formatting is not the point of the exercise.
- The test values avoid numbers whose second decimal digit is 5, since `toFixedString(1)` rounds the binary value, and `2.25` gives `"2.2"`.
