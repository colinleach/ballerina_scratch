# Design

## Goal

Teach the `conditionals` concept: comparisons, and choosing among several cases with `if`, `else if` and `else`.

## Learning objectives

- Compare integers with `==`, `<=` and the other comparison operators.
- Choose among several results with an `if` statement with `else if` and `else` branches.
- Know that a function must return on every path.
- Reuse earlier functions, and the `int` and `float` arithmetic of the `numbers` concept.

## Out of scope

- The conditional expression `? :`, which the concept teaches but no task needs.
- The `match` statement, which has its own concept.
- Comparing `float` values.

## Concepts

- `conditionals`: comparison operators, the `if` statement and the conditional expression.

## Prerequisites

- `numbers`, which brings `booleans` and `basics`.

## Notes for maintainers

- Adapted from `julia/cars-assemble`, with Julia's test values, plus speed 8 for task 1 and speed 6 for task 3, so that both ends of each range and every instruction example are tested.
- `float` results are compared within 1e-6 in the tests, since `assertEquals` compares floats exactly, and correct solutions can differ in the last bits.
- In task 3, the case for speed 1 (221 cars an hour, 3.68 a minute) catches a solution that uses `<int>` without rounding down.
