# Design

## Goal

Teach the `code-points` concept: characters as strings of length 1, looping over a string, and working with Unicode code points.

## Learning objectives

- Use the type `string:Char` for a single character, and compare it with `==`.
- Loop over a string's characters with `foreach`, and build a new string from them.
- Get a character's code point with `toCodePointInt`, and test whether it is in a range.
- Turn a code point back into a character with `string:fromCodePointInt`, using `checkpanic` on its result.
- Do arithmetic on code points, to convert a capital letter to lowercase.

## Out of scope

- `toCodePointInts` and `string:fromCodePointInts`, which the introduction and `about.md` cover, but no task needs.
- Error values, and `checkpanic` beyond the one use that the introduction explains: the `errors` concept teaches them.
- Unicode categories beyond the ranges given in the instructions, such as other scripts' letters and digits, and combining characters.

## Concepts

- `code-points`: `string:Char`, `foreach` over a string, and converting between characters and code points.

## Prerequisites

- `strings`, for string literals, escapes, `==` and `+`.
- `loops`, for `foreach` and `+=`.

## Notes for maintainers

- Adapted from `julia/squeaky-clean`, with its tasks and most of its test values.
- Ballerina has no `isspace`, `isdigit`, `isuppercase` or Unicode `lowercase`, so the instructions define each class of character: whitespace is a space, tab or new line; capitals are `A` to `Z` and `Α` to `Ω`; digits are `0` to `9`.
  Lowercasing a capital is code point arithmetic, adding 32, which works for both alphabets; it practises `string:fromCodePointInt`.
- Julia's `Đ` in the last test of `clean` becomes the Greek `Δ`, since its lowercase is not 32 code points away.
- `string:fromCodePointInt` returns `string:Char|error`, but `errors` is not a prerequisite, so the introduction explains `checkpanic` in a sentence, as `basics` explains the stub's `panic`.
- Tests were added for an underscore, an emoji, a tab, a new line, more letters at the ends of each range, identifiers with hyphens and camelCase, and punctuation next to the ranges, which catches an off-by-one range test.
