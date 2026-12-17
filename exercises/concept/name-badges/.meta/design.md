# Design

## Goal

Teach the `nil` concept: optional types, testing for nil, and the type narrowing that follows.

## Learning objectives

- Read and use optional types, such as `int?`, `string?` and `int?[]`.
- Test for nil with `is ()`, and use the narrowed type in each branch.
- Choose a default for nil with `?:`, or with a test.
- Pass nil as an argument, written `()`.

## Out of scope

- Union types in general, which the `union-types` concept teaches.
- Nil lifting, `toBalString()` and library functions that return optional types, which `about.md` covers but no task needs.

## Concepts

- `nil`: the nil value, optional types, testing and narrowing, and `?:`.

## Prerequisites

- `strings`, for building the badges.
- `loops`, for task 4.

## Notes for maintainers

- Adapted from `julia/name-badges`.
  Julia's `print_name_badge` is renamed `nameBadge`, since the function returns the label rather than printing it.
- Julia distinguishes `missing` (no ID yet) from `nothing` (no department, ever); Ballerina has only nil, so both are `()`.
- Tasks 1 to 3 extend the same function, so a solution to task 1 alone passes only the task 1 tests.
- Task 4 adds tests where no employee has an ID, and where there are no employees.
- `int:sum` cannot easily replace the loop in task 4, since the IDs and salaries are in separate arrays.
