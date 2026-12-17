# Design

## Goal

Teach the `strings` concept: taking strings apart with their library functions, comparing them, and building new ones.

## Learning objectives

- Call string library functions as methods, such as `length()`, `substring()`, `startsWith()` and `toLowerAscii()`.
- Take part of a string with `substring`, knowing that positions start at 0 and that the end is excluded.
- Join strings with `+`.
- Compare strings with `==`.
- Convert an `int` to a string with `toString()`.

## Out of scope

- `indexOf`, which returns `int?`, and `int:fromString`, which returns `int|error`: their types belong to the `nil`, `union-types` and `errors` concepts.
- String templates, which have their own concept.
- Characters outside ASCII, and case-insensitive comparison.

## Concepts

- `strings`: string literals, joining, library functions, comparison and conversion.

## Prerequisites

- `conditionals`, which brings `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `julia/log-levels`, as on the Scheme track, whose tasks and test values it keeps.
  Julia's version finds the message with `split` and `findfirst`; this one avoids both, since `indexOf` returns `int?`.
- The level is found by comparing the start of the line; the case "message naming another level" catches a solution that uses `includes`.
- The case "message with spaces at the end" catches a solution that uses `trim`.
- In task 5, a solution may parse the digit with `int:fromString` and `check`, but nothing needs it: comparing the first character with `"1"`, `"2"` and `"3"` is enough.
- Task 4 practises `toString()` through a helper, `codeForLevel`, that maps each level to an `int`; returning the string `"1"` directly also passes.
