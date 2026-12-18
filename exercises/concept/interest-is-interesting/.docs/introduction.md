# Introduction

## Decimal

A `float`, from the [Numbers concept][concept-numbers], is stored in binary, and most decimal fractions, such as 0.1, have no exact binary form, so arithmetic on them is slightly off.
A `decimal` stores decimal digits exactly, which makes it the right type for money:

```ballerina
0.1 + 0.2   // => 0.30000000000000004, a float
0.1d + 0.2d // => 0.3, a decimal
```

### Literals

A decimal literal ends in `d`, as in `19.99d`.
Where the compiler expects a `decimal`, such as in a declaration, a literal without the `d` is a `decimal` too, so `decimal price = 19.99;` works.

### Arithmetic

`+`, `-`, `*`, `/` and `%` work on decimals, with the same rules for mixing types as for `float`:

- `+` and `-` need both operands to be `decimal`, so write `balance + 1d`, not `balance + 1`.
- `*`, `/` and `%` also accept an `int` as the second operand, and `*` accepts one as either operand, so `balance / 100` is fine.
- A `decimal` and a `float` never mix.

Comparisons, such as `<` and `>=`, need both operands to be `decimal` too, so write `balance < 1000d`, not `balance < 1000`.

Decimal arithmetic is exact, as long as the result fits in 34 significant digits:

```ballerina
decimal price = 19.99d;
price * 3       // => 59.970
price / 4       // => 4.9975
price - 0.99d   // => 19.00
```

A decimal keeps the digits it was written with, or that arithmetic gave it, so `1.10d` prints as `1.10`, and `price * 3` as `59.970`.
But `==` compares values: `1.10d == 1.1d` is `true`.

### Conversion

`<decimal>` converts an `int` or a `float` to a `decimal`, and `<float>` and `<int>` convert the other way:

```ballerina
<decimal>0.5 // => 0.5
<float>2.5d  // => 2.5
```

A `float` converts to the decimal with the digits it would print as, so `<decimal>0.5` is exactly `0.5`.

### Rounding

`round` rounds a decimal to a number of digits after the decimal point, or to a whole number without an argument.
When a value is exactly halfway, it rounds to the even digit, a rule called *banker's rounding*:

```ballerina
(2.345d).round(2) // => 2.34
(2.355d).round(2) // => 2.36
(2.5d).round()    // => 2
```

`floor` and `ceiling` work as they do for a `float`, and `abs` gives the absolute value, the number without its sign.

[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
