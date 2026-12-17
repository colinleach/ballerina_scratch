# Design

## Goal

Teach the `arrays` concept: reading and changing the members of an array, and adding and removing members at either end or at an index.

## Learning objectives

- Read and assign array members by index, counting from 0.
- Add members with `push` and `unshift`, and remove them with `pop`, `shift` and `remove`.
- Discard an unwanted result with `_ =`.
- Get an array's size with `length()`.
- Know that an array passed to a function is shared, so the function's changes are seen by the caller.

## Out of scope

- `slice`, fixed-length arrays, nested arrays, `clone()` and `===`, which `about.md` covers but no task needs.
- Loops over arrays, which the `loops` concept teaches.

## Concepts

- `arrays`: array types and literals, indexing, length, and the functions that add and remove members.

## Prerequisites

- `conditionals`, which brings `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `julia/elyses-enchantments`, with its tasks and test values, but with positions counted from 0 rather than 1.
- The top of the stack is the end of the array, and the bottom is the start, as in Julia's version.
- Each changing function changes the array it is given, then returns it, as Julia's `!` functions do.
  Most tests check only the result, but `setItemChangesTheStackItWasGiven` checks that the caller's array changed, so a solution that returns a changed copy fails that one test.
- Tests for adding to an empty stack, and removing the only card by position, were added.
