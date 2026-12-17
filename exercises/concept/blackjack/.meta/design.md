# Design

## Goal

Teach the `match` statement: constant patterns, alternatives, the wildcard and match guards.

## Learning objectives

- Choose a result for each of several string values with a `match` statement.
- Match any of several values with `|`.
- Handle every other value with `_`.
- Add a condition to a clause with a match guard, and bind the matched value with `var`.
- Know that clauses are tried in order, and only the first that matches runs.

## Out of scope

- Binding patterns that take apart lists, records or maps, which need later concepts.
- Aces counting as 1.

## Concepts

- `match`: the `match` statement with constant patterns, `|`, `_` and match guards.

## Prerequisites

- `strings`, which brings `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `r/blackjack`, with its tests, plus an empty string in task 1, and a score of 11, a blackjack with a ten for the dealer, and every example from the instructions in task 2.
- The test cases come from R's test file, keeping its test names as the data-provider keys.
- `firstTurn` can equally be written with `if` and `else if`; the tests cannot require `match`, but the introduction and hints lead to it.
