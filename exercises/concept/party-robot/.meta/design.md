# Design

## Goal

Teach the `string-templates` concept: building strings with string templates, and formatting numbers to put in them.

## Learning objectives

- Write a string template, starting with the word `string`, with one or more `${...}` interpolations.
- Interpolate `string` and `int` values directly, without converting them.
- Know that escapes such as `\n` do not work inside a template, and put new lines in another way.
- Format a `float` with a fixed number of digits after the decimal point with `toFixedString`.
- Pad a number with leading zeros with `padZero`, after converting it with `toString()`.

## Out of scope

- `padStart` and `padEnd`, which the introduction and `about.md` cover, but no task needs.
- Interpolating `boolean` and `decimal` values, which `about.md` covers.
- `toExpString`, nested templates, and putting a backtick or `${` into a template.
- Raw and XML templates.

## Concepts

- `string-templates`: string templates, and formatting values for them with `toFixedString` and `padZero`.

## Prerequisites

- `strings`, for string literals, the `\n` escape, `+` and `toString()`.

## Notes for maintainers

- Adapted from `go/party-robot`, with its tasks and test values.
  Go's functions `Welcome`, `HappyBirthday` and `AssignTable` become `welcome`, `happyBirthday` and `assignTable`.
- Go uses `%03d` and `%.1f`; here they are `toString().padZero(3)` and `toFixedString(1)`.
- The introduction says that `\n` does not work inside a template, since task 3 needs new lines; a student who writes `\n` inside a template gets a backslash and an `n` instead.
- Tests were added for a long name, an age of 100, and distances that round to `0.0` and up to `10.0`.
