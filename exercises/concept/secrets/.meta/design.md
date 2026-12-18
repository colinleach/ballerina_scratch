# Design

## Goal

Teach the `bitwise-operations` concept: the bitwise operators, masks and shifts on `int` values.

## Learning objectives

- Shift bits with `>>>`, and know how it differs from `>>` for negative values.
- Set, flip and clear bits with a mask, using `|`, `^`, and `&` with `~`.
- Make a single-bit mask with `1 << n`, and test a bit with `&`.
- Use parentheses around a bitwise expression in a comparison, because of precedence.
- Read and write bit patterns as hexadecimal literals.

## Out of scope

- `toHexString` and `int:fromHexString`, shifts by 64 or more, and the `byte` type, which `about.md` covers.

## Concepts

- `bitwise-operations`: `&`, `|`, `^`, `~`, `<<`, `>>`, `>>>` and hexadecimal literals.

## Prerequisites

- `numbers`, and through it `booleans` and `basics`.

## Notes for maintainers

- Adapted from `julia/secrets`, whose four tasks are kept; Julia's binary literals become hexadecimal, with the bits in comments, since Ballerina has no binary literals.
- Task 5, `isBitSet`, is new: it practises `1 << n` and the precedence of `&` below `!=`.
  Its test of the sign bit fails a solution that compares with `> 0`.
- Task 1's tests include negative values, so a solution with `>>` instead of `>>>` fails two of them.
- The amounts and positions are from 0 to 63, since Ballerina uses only the lowest 6 bits of a shift amount.
