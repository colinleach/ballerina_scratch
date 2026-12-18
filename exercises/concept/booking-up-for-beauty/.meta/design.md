# Design

## Goal

Teach the `dates-times` concept: reading, comparing, converting, describing and shifting dates and times with `ballerina/time`.

## Learning objectives

- Parse an RFC 3339 string into a `time:Civil` with `time:civilFromString`.
- Get the current moment with `time:utcNow`, and compare `time:Utc` values.
- Convert between `time:Civil` and `time:Utc` with `time:utcFromCivil` and `time:utcToCivil`, and handle the error when a `Civil` has no time zone.
- Read the fields of a `time:Civil`, including the optional `dayOfWeek`.
- Build a `time:Date`.
- Shift a moment with `time:utcAddSeconds`.

## Out of scope

- `time:utcDiffSeconds`, `time:utcFromString`, `time:utcToString`, `time:civilToString`, and time zones other than UTC, which `about.md` covers.

## Concepts

- `dates-times`: the `ballerina/time` module.

## Prerequisites

- `errors` and `string-templates`, and through them `records`, `arrays`, `nil`, `strings` and `union-types`.

## Notes for maintainers

- Adapted from `julia/booking-up-for-beauty`, whose five tasks are kept, with a new task 6, `reminderTime`, for `time:utcAddSeconds`.
- Julia's task 1 parses `"07/25/2023 13:45:00"`, but `ballerina/time` reads only RFC 3339, with a time zone, so task 1 uses `"2023-07-25T13:45:00Z"` (decided by the maintainer, 2026-12-18).
- Every appointment is in UTC, so that `description` gives the same hour whether or not a solution converts the time to UTC to fill in `dayOfWeek`.
- The tests compare fields, not whole `time:Civil` records, since a `Civil` from `time:utcToCivil` has extra fields, `dayOfWeek` and `timeAbbrev`, that a hand-built one lacks.
- The stub imports `ballerina/time`, since its signatures use its types.
  `Dependencies.toml` is still generated with the exemplar in place, as the `add-concept-exercise` skill says.
- Task 2's tests use the current moment, plus or minus a minute or a day, and the years 1999 and 2150; task 5's test takes this year from the current moment, so a test run just as the year changes in UTC could fail once.
