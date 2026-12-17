# Design

## Goal

Teach the `maps` concept: creating, reading, updating and removing entries of a map, and looping over it.

## Learning objectives

- Create a map, starting from an empty mapping literal.
- Read a value with `m[key]`, and deal with the nil it gives for a missing key.
- Add and update entries by assigning to `m[key]`.
- Remove an entry with `removeIfHasKey`, or with `hasKey` and `remove`.
- Loop over a map's entries with `entries()`, in the map's order.

## Out of scope

- `get`, `keys()`, `toArray()` and `length()`, which the concept teaches but no task needs; a student may use them.
- Copying maps with `clone()`: the tests pass a new map to each call, so a solution may change the map it is given.
- Sorting, which Julia's task 5 does: it is taught in the `sorting` concept, which is not a prerequisite.

## Concepts

- `maps`: map types and literals, `m[key]`, `get`, `hasKey`, adding and updating, `remove` and `removeIfHasKey`, and looping.

## Prerequisites

- `nil`, for the `int?` that `m[key]` gives; it brings `loops`, `arrays` and `strings`.
- `tuples`, for `entries()` and the result of task 5.

## Notes for maintainers

- Adapted from `julia/inventory-management`, with its tasks and test values.
- Julia's `list_inventory` sorts its result alphabetically; here it keeps the map's order, which is the order in which items were first added, so the tests do not need sorting.
- The tests compare maps with `test:assertEquals`, which ignores the order of keys, so any order is accepted in tasks 1 to 4.
