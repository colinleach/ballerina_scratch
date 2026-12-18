# Design

## Goal

Teach the `regular-expressions` concept: writing patterns as `re` literals, and matching, finding, replacing and capturing with the `lang.regexp` functions.

## Learning objectives

- Write a regular expression literal, `` re `...` ``, with escapes, character classes and quantifiers.
- Use a flag group, `(?i:...)`, to ignore case.
- Check a whole string with `isFullMatch`.
- Replace every match with `replaceAll`.
- Find every match with `findAll`, and get each match's text from its `regexp:Span` with `substring()`.
- Pick out parts of a match with capturing groups and `findGroups`, handling the nil results.
- Import `ballerina/lang.regexp` to name its types.

## Out of scope

- `split`, `replace`, `find`, `matchAt`, `findAllGroups`, `regexp:fromString`, interpolation into patterns, and replacement functions, which `about.md` covers.
  A student may still use `split` or `find` in a solution.

## Concepts

- `regular-expressions`: regular expression literals and the `lang.regexp` functions.

## Prerequisites

- `nil`, and through it `strings`, `arrays`, `loops`, `conditionals` and `booleans`.

## Notes for maintainers

- Adapted from `julia/regular-chatbot`, with its story and five tasks.
- The phone number format is strict: the Julia exemplar's pattern also accepts numbers without parentheses or separators, but its instructions give only one format, so the tests follow the instructions.
- Task 4's links follow the Julia exemplar's pattern, `(\w+\.)+\w+`, which the instructions describe in words.
- Task 5 adds a fallback for a name without a comma, so that the nil from `findGroups` must be handled.
  It also tests accented letters, which `\w` matches in Ballerina, unlike in JavaScript; a pattern with `[A-Za-z]` fails that test, as the instructions warn.
- The stub does not import `ballerina/lang.regexp`: an unused import is a compile error, which would fail every test until task 4.
- In Ballerina 2201.13, a group that takes no part in a match is left out of `Groups`, and later groups shift down; task 5's pattern has no optional groups, so this does not arise.
- The chatbot's reply uses "cannot", not Julia's "can't", since the track's docs avoid contractions.
