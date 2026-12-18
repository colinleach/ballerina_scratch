# Design

## Goal

Teach the `object-types` concept: defining an object type, using it as a parameter and array member type, and classes that fit it, with and without inclusion.

## Learning objectives

- Declare methods in an object type, without bodies, with the right visibility.
- Call an object type's methods on any object that fits it.
- Implement a class that includes an object type with `*`, and let the compiler check it.
- Know that a class fits an object type structurally, without including it.
- Use an object type as the member type of an array.

## Out of scope

- `distinct` object types, object constructors, fields in object types, and object types that include other object types, which `about.md` covers.

## Concepts

- `object-types`: object type definitions, structural typing and inclusion with `*`.

## Prerequisites

- `objects`, for classes, methods and `new`, and through it `strings`, `loops` and `arrays`.

## Notes for maintainers

- Adapted from `go/airport-robot`, with its story, languages and greetings.
- The tests use `Greeter`, `Italian` and `Portuguese`, so the stub must declare them.
  It declares `Greeter` as an empty object type, which task 1 fills in, and the two classes with `*Greeter` and their methods, whose bodies tasks 2 and 3 fill in.
  An empty `Greeter` lets the stub compile, and since the classes already have the methods, they still fit once task 1 adds them to `Greeter`.
- The test file declares a class, `AirportTestGerman`, which fits `Greeter` without including it, to test task 1 and to show structural typing; its name is one no student is likely to use.
- Task 4, `sayHelloInEveryLanguage`, is new: it uses `Greeter` as an array's member type, with greeters of several classes.
- Visibility must match exactly between an object type and a class: since the classes' methods are `public`, so must `Greeter`'s be, and the instructions say so.
