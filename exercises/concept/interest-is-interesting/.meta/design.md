# Design

## Goal

Teach the `decimal` concept: exact decimal arithmetic for money, mixing `decimal` with `int` and `float`, conversion with `<decimal>`, and rounding.

## Learning objectives

- Write `decimal` literals with the `d` suffix, and compare decimals.
- Do exact arithmetic with decimals, including dividing a `decimal` by an `int`.
- Convert a `float` to a `decimal` with `<decimal>`, since they never mix.
- Round a `decimal` to a number of digits with `round`, which rounds halves to even.

## Out of scope

- `quantize`, `floor`, `ceiling`, `abs` and `decimal:fromString`, which `about.md` covers.
- Division that cannot be exact, overflow and division by zero.
- Trailing zeros: the tests compare values with `==`, so `1016.2100` and `1016.21` are equal.

## Concepts

- `decimal`: the `decimal` type, literals, arithmetic, conversion and rounding.

## Prerequisites

- `loops`, for the `while` loop in task 4, and through it `conditionals` and `numbers`.

## Notes for maintainers

- Adapted from `csharp/interest-is-interesting`, with its four tasks and all its test values.
- As in C#, `interestRate` returns a `float`, so `interest` must convert it with `<decimal>`; this practises conversion.
  `<decimal>` gives the shortest decimal for a `float`, so `<decimal>1.621` is exactly `1.621`, and every result is exact.
- C# compares some results with a tolerance; here every expected value is the exact decimal result, and matches C#'s expected values.
- Task 5, `statementBalance`, is new: C#'s version has no rounding, which the roadmap lists for this concept.
- The function names follow C#'s, in camelCase.
