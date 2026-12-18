# Design

## Goal

Teach the `json` concept: reading fields of `json` values, converting JSON text to records, and writing JSON text.

## Learning objectives

- Read a field of a `json` value with a dot, and convert it to a narrower type with `check` and an assignment.
- Use optional field access, `?.`, and `is`, to read a field that may be missing without failing.
- Convert JSON text to a record with `fromJsonStringWithType()`, or with `fromJsonString()` and `cloneWithType()`.
- Write record types that fit JSON: optional fields, fields whose type includes nil, singleton unions, `map<T>` for objects with varying keys, and field names that match the keys.
- Build a `json` value with a mapping constructor, and turn it into text with `toJsonString()`.

## Out of scope

- `fromJsonWithType()`, `ensureType()`, numbers as `decimal`, open records with extra JSON fields, and quoted field names, which `about.md` covers.
- Reading or writing files, and HTTP.

## Concepts

- `json`: the `json` type, lax field access, conversion between JSON text, `json` values and records.

## Prerequisites

- `maps` and `errors`, and through them `records`, `nil`, `union-types`, `strings` and `arrays`.

## Notes for maintainers

- Adapted from `elm/githup-api`, which uses Elm's decoders and encoders; its story, JSON and task titles are kept.
  Elm's `decodeId`, `decodeName`, `decodeUser`, `decodePullRequestReviewId`, `decodeSide`, `decodeLinks` and `decodeComment(s)` become tasks 1 to 4, and `encodeComment` becomes task 5.
  In Ballerina, the record type does the work of most of Elm's decoders, so tasks 3 and 4 are about the types, and task 4 merges Elm's tasks 4 to 7.
- The stub declares `User` in full, and `Comment` with only `id`, `user` and `body`, so that the tests always compile.
  Task 4 asks the student to add the other three fields: until then, the closed `Comment` rejects the test comments' extra fields, so task 4's tests fail but compile.
  Task 4's tests compare `comment.toJson()` with the parsed text, so they do not name the fields the student adds.
- `return check comment.id;` in a function returning `int|error` is a compile error, so task 1 needs an `int` variable; the hints say so, and so does `about.md`.
- Task 5's tests parse the result and compare it with `==`, which ignores the order of keys, so any order passes.
- The tests use string templates for the JSON text, though that concept is not a prerequisite: students only read the tests.
