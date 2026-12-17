# Hints

## General

- The [Floating point numbers][ref-bbe-floating-point-numbers] and [Integers][ref-bbe-integers] examples show arithmetic on each type.
- `+` and `-` need both operands to have the same type, but `*`, `/` and `%` also accept an `int` as the second operand.
- The tests compare `float` results within a small tolerance, so a tiny rounding error, such as `0.09999999999999964` instead of `0.1`, still passes.

## 1. Estimate value after exchange

- The note in the instructions says how much of your currency buys one unit of the foreign currency.
  How many of those units does your whole budget buy?

## 2. Calculate currency left after an exchange

- The money exchanged is no longer in the budget.

## 3. Calculate value of bills

- Every bill has the same value.

## 4. Calculate number of bills

- Dividing one `int` by another discards the fractional part.
- `<int>` rounds a `float` to the *nearest* integer, so round the amount down first, with a function from the `float` module.

## 5. Calculate leftover after exchanging into bills

- The leftover is the remainder after dividing by the denomination.

## 6. Calculate value after exchange

- First work out the actual exchange rate, including the spread.
- To divide the spread by 100 and get a fraction, convert it to a `float` first: dividing two integers would give `0`.
- You can then reuse the functions from the earlier tasks.

[ref-bbe-floating-point-numbers]: https://ballerina.io/learn/by-example/floating-point-numbers/
[ref-bbe-integers]: https://ballerina.io/learn/by-example/integers/
