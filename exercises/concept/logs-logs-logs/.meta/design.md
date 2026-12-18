# Design

## Goal

Teach the `enums` concept: enum members as string constants with explicit values, an enum as a union type, and `match` over an enum.

## Learning objectives

- Give enum members explicit string values.
- Know that a member without an explicit value has its name as its value: taught in task 1, but not tested, since `UNKNOWN` already has its name in the stub.
- Test whether a string is one of an enum's values with `is`, and use the narrowed value as the enum.
- Use enum members by name, as constants.
- Match on enum members, and handle the compiler's lack of a coverage check.

## Out of scope

- Writing the enum declaration from scratch: the stub declares `LogLevel`, since the tests use its members, and task 1 changes its values.
- Type casts to an enum, such as `<LogLevel>code`, which `about.md` covers: they panic on unknown codes.
- Duplicate values, and members with constant expressions as values.

## Concepts

- `enums`: enum declarations, explicit values, enums as unions of singleton types, and `match` over an enum.

## Prerequisites

- `match`, for matching on members, and through it `strings`, for `substring`.
- `union-types`, for `is` and singleton types.

## Notes for maintainers

- Adapted from `csharp/logs-logs-logs`, with its log levels, codes and test values.
- C#'s task 1 defines the enum, and task 2 adds an `Unknown` member.
  Here the stub declares the whole enum, since the tests use its members and a stub without them would not compile; task 1 instead gives the members their codes as values, which Ballerina's string-valued enums make natural.
  C#'s task 2 becomes task 3, which needs no change to the enum.
- C#'s `ParseLogLevel` and `OutputForShortLog` become `parseLogLevel` and `outputForShortLog`.
- The task 4 numbers come from C#: there is no 3, and fatal is 42.
- Tests were added for a lowercase code and a near-miss code, which must both give `UNKNOWN`.
