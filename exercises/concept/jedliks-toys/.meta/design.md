# Design

## Goal

Teach the `objects` concept: a class with private fields, an `init` method, and methods that use `self`, made with `new`.

## Learning objectives

- Declare fields in a class, with and without default values, and make them `private`.
- Give fields their values in `init`.
- Read and change fields through `self` in methods.
- Make an object with `new`, and call its methods.
- Return an error from a method, and from `init`, so that `new` gives the object or an error.

## Out of scope

- `final` fields, object types, object constructors and `===`, which `about.md` covers.
- Visibility across modules: the tests are in the same module, so they cannot check that fields are `private`.

## Concepts

- `objects`: classes, fields, `init`, `self`, methods, `new`, and visibility.

## Prerequisites

- `errors`, for the errors from `drive` and `init`, and `check`; through it, `records`, `strings` and `numbers`.

## Notes for maintainers

- Adapted from `go/jedliks-toys`, with its story, display texts and some of its test values.
- Go's tests build cars with any battery level; here the battery is private, so the tests drive a car to bring its battery down.
- Go's `NewCar` comes from the earlier exercise `need-for-speed`; here task 1 asks for the class's fields and `init`, which the stub leaves out, and the two display methods, so that the first tests can see the fields.
- Go's `Drive` does nothing when the battery is too low; here it returns an error, which practises the `errors` prerequisite, and task 4, rejecting impossible cars in `init`, is new.
- The stub declares `init` with `returns error?` from the start, so that the tests can use `check new` for every task, and task 4 changes no signature.
