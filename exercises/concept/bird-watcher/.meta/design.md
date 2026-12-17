# Design

## Goal

Teach the `loops` concept: going through an array with `foreach`, through a range of integers, and with `while`.

## Learning objectives

- Go through the members of an array with `foreach`.
- Go through a range of indexes with `a ..< b`.
- Use `while` for a loop that steps by more than one.
- Leave a loop early, with `return`.
- Accumulate a result with `+=`.

## Out of scope

- `break` and `continue`, which the concept teaches, but which no task needs: task 3 is clearest with an early `return`, though a `break` also works.
- `enumerate()`, which needs tuples.
- Library functions such as `int:sum`, which would replace the loops the exercise practises.

## Concepts

- `loops`: `foreach` over arrays and ranges, `while`, `break`, `continue`, and compound assignment.

## Prerequisites

- `arrays`, which brings `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `go/bird-watcher`, with its three tasks and test values, plus task 3, `hasDayWithoutBirds`, from the JavaScript and C# versions of the story, to practise leaving a loop early.
- Tests for an empty log, a single day and an odd number of days were added.
- As in `elyses-enchantments`, `fixBirdCountLog` changes the array it is given; `fixBirdCountLogChangesTheLogItWasGiven` checks this.
- `int:sum(...birdsPerDay)` also solves task 1; the concept's `about.md` mentions it, but the introduction does not.
