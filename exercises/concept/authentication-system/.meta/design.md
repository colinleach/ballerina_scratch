# Design

## Goal

Teach the `readonly` concept: read-only values and intersection types such as `Identity & readonly`, `cloneReadOnly()`, the test `is readonly`, and why changing a read-only value is a compile error or a panic.

## Learning objectives

- Build a read-only record and map by giving a literal a read-only type, such as a return type.
- Know that everything inside a read-only value is read-only too.
- Make a read-only copy with `cloneReadOnly()`, which leaves the original changeable.
- Test whether a value is read-only with `is readonly`.
- Know that changing a read-only value through a plain type panics, and avoid it by building a new record.
- Know that a value of a plain type, such as `Identity`, can be read-only.

## Out of scope

- `final` variables and `const`: taught in the introduction, but a test cannot tell whether a solution uses them.
- `readonly` record fields, which the Tables concept uses, and which `about.md` covers.
- The deprecated `isReadOnly()` function, which `about.md` mentions; using it gives a compiler warning.

## Concepts

- `readonly`: `final`, `const`, read-only values and types, `cloneReadOnly()` and `is readonly`.

## Prerequisites

- `records`, for the `Identity` record.
- `maps`, for the map of developers, and through it `nil`, for type tests with `is`.

## Notes for maintainers

- Adapted from `csharp/authentication-system`, with its identities and story.
- C#'s tasks are refactorings (adding `const`, `readonly` and private setters), which tests cannot check.
  Here each task is a function whose result the tests can check: an admin and a map of developers that cannot be tampered with, as in C#'s tasks 4 and 5, and three new tasks, `freeze`, `canEdit` and `withEmail`.
- A first design had one task, `updateEmail`, which changed a changeable identity in place and copied a read-only one.
  Its natural solution reads a field after `identity is readonly` has narrowed the variable, which crashes the compiler in Ballerina 2201.13 (`Compilation failed due to an unhandled exception`), so it was split into `canEdit` and `withEmail`, neither of which needs a field after narrowing.
- The test `changingAdminPanics` needs a helper function, `updateAuthTestEmail`, to change an identity through the plain type; its name is one no student is likely to use.
