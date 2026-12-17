# Hints

## General

- There are three [boolean operators][ref-bbe-boolean]: `&&`, `||` and `!`.
- Several operators can be combined in a single expression.
- Each function can return a single boolean expression.

## 1. Check if the 'Fast Attack' option should be shown

- Which operator turns `true` into `false`, and `false` into `true`?

## 2. Check if the 'Spy' option should be shown

- Which operator gives `true` when *either* of its operands is `true`?
- An operator can be used more than once in an expression.

## 3. Check if the 'Signal Prisoner' option should be shown

- Two things must both be true, and one of them is about someone *not* being awake.

## 4. Check if the 'Free Prisoner' option should be shown

- Write one expression for each of the two ways of freeing the prisoner, then combine them.
- `!` is applied first, then `&&`, then `||`.
  Parentheses make the meaning of a long expression clearer.

[ref-bbe-boolean]: https://ballerina.io/learn/by-example/boolean/
