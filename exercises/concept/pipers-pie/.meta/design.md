# Design

## Goal

Teach the `recursion` concept: functions that call themselves, with a base case and a recursive case.

## Learning objectives

- Write a recursive function with a base case and a recursive case.
- Make sure the recursion reaches a base case for every valid input, odd and even.
- Combine recursive functions, calling one from another.
- Know that values that grow quickly overflow an `int`, and keep the inputs small enough.

## Out of scope

- Tail calls and accumulator parameters, mutual recursion, multiple recursive calls, `trap` for `StackOverflow`, and recursion on strings and arrays, which `about.md` covers.

## Concepts

- `recursion`: recursive functions, base cases and recursive cases.

## Prerequisites

- `conditionals`, and through it `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `elm/pipers-pie`, through the Scheme and Fortran versions of this track's syllabus; the story and the three tasks are kept.
- Scheme's version asks for tail recursion, but Ballerina does not optimize tail calls, so this one asks only for recursion.
  Nothing checks that the solution has no loop: the instructions ask for recursion, and a mentor can check.
- Elm's parameter `limit` is a reserved word in Ballerina, from query expressions, so it is `maxTerm` here.
- `int` overflows above `20!` and `33!!`, so the tests stop there, and `pipersPi` is tested up to a `maxTerm` of 16.
- Task 3 is compared with a tolerance of `1.0e-12`, since adding the terms in a different order changes the last digits.
