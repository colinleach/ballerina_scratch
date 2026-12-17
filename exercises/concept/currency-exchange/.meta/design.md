# Design

## Goal

Teach the `numbers` concept: arithmetic on `int` and `float`, and converting and rounding between them.

## Learning objectives

- Use `+`, `-`, `*`, `/` and `%` on `int` and `float` values.
- Know that dividing two integers discards the fractional part.
- Know which operators accept a mix of `int` and `float`.
- Convert between the types with `<float>` and `<int>`, and know that `<int>` rounds to the nearest integer.
- Round a `float` down with `float:floor`.

## Out of scope

- Comparisons and `if`, which belong to the `conditionals` concept.
- `decimal`, which has its own concept.
- Overflow, NaN and infinity, which `about.md` covers but no task needs.
- Formatting numbers as strings.

## Concepts

- `numbers`: `int` and `float`, their arithmetic, conversion and rounding.

## Prerequisites

- `booleans`, which brings `basics`.

## Notes for maintainers

- Adapted from `julia/currency-exchange`, keeping its six tasks and most of its test cases.
  The parameter types are fixed: amounts and rates are `float`, while denominations, numbers of bills and the spread are `int`.
- No task may need a comparison or `if`, since `conditionals` is not a prerequisite.
- `float` results are compared within 1e-6 in the tests, since `assertEquals` compares floats exactly, and correct solutions can differ in the last bits; for example, `10.1 % 10` gives `0.09999999999999964`.
- In task 4, the case `29.9` in bills of 10 catches a solution that uses `<int>` without rounding down: `<int>29.9` is `30`.
- In task 6, the expected values were checked against three ways of applying the spread, which all agree.
