# About

Ballerina has three numeric types: `int`, `float` and `decimal`.
The [Numbers concept][concept-numbers] covers the first two.
A `decimal` holds a decimal number exactly, digit for digit, which makes it the right type for money and other quantities that people write in decimal.
The [Decimal type][ref-bbe-decimal-type] example gives a short tour, and the [language specification][ref-spec-decimal] has the details.

## Why not `float`?

A `float` is stored in binary, and most decimal fractions, such as 0.1, have no exact binary form, so arithmetic on them is slightly off:

```ballerina
0.1 + 0.2   // => 0.30000000000000004, a float
0.1d + 0.2d // => 0.3, a decimal
```

A `decimal` stores the decimal digits themselves, so `0.1d` is exactly one tenth, and sums, differences and products of decimals are exact, as long as they fit in 34 significant digits.

This is like `BigDecimal` in Java, `decimal` in C# and Python's `decimal` module, though Ballerina's `decimal` is a built-in type, with the usual operators.
It has a fixed precision of 34 significant digits, following the [IEEE 754 decimal128][wiki-decimal128] format.
C#'s `decimal` has 28 or 29 digits, while Java's `BigDecimal` and Python's `decimal` module let the program choose the precision.

## Literals

A decimal literal ends in `d` or `D`:

```ballerina
decimal price = 19.99d;
decimal rate = 0.5d;
decimal big = 1.5e3d; // => 1.5E+3, which is 1500
```

Where the compiler expects a `decimal`, such as in a declaration or as an argument, a literal without the `d` is a `decimal` too: `decimal price = 19.99;` is the same as the line above.
Elsewhere, such as in `price + 1.0`, a literal without the suffix is a `float` or an `int`.

## Arithmetic

`+`, `-`, `*`, `/` and `%` work on decimals as on the other numeric types:

```ballerina
decimal balance = 200.75d;

balance * 0.5d / 100d // => 1.00375
10d % 3d              // => 1
```

The same rules for mixing types apply as for `float`, in the Numbers concept:

- `+` and `-` need both operands to be `decimal`: `balance + 1` is a compile error, `operator '+' not defined for 'decimal' and 'int'`.
  Write `balance + 1d` instead.
- `*`, `/` and `%` also accept an `int` as the second operand, and `*` accepts one as either operand, so `balance * 3` and `balance / 100` are fine.
- A `decimal` and a `float` never mix, whatever the operator.

Comparisons with `<`, `<=`, `>` and `>=` need both operands to be `decimal`: `balance < 1000` is a compile error, `operator '<' not defined for 'decimal' and 'int'`, so write `balance < 1000d`.
`==` and `!=` also need two decimals, so `balance == 1000` is a compile error too.

Division is exact when the result fits in 34 digits; otherwise the result is rounded to 34 digits:

```ballerina
1d / 3d // => 0.3333333333333333333333333333333333
```

Unlike `float`, `decimal` has no infinity and no NaN.
Dividing by zero panics, as does a result too large for the type, which is about 10 to the power 6145.

## Trailing zeros

A decimal remembers how many digits it was written with, so `1.10d` prints as `1.10`, and `1.0d` as `1.0`.
Arithmetic can add digits: `19.99d * 3` is `59.970`, and `1000.0d * 1.01621d` is `1016.210000`.
`==` compares values, not digits: `1.10d == 1.1d` is `true`.

## Conversion

`<decimal>` converts an `int` or a `float` to a `decimal`, as `<float>` and `<int>` do in the Numbers concept:

```ballerina
<decimal>3   // => 3
<decimal>0.5 // => 0.5
```

A `float` is converted to the shortest decimal that gives the same `float` back, which is the number that `toString()` shows.
So `<decimal>0.1` is exactly `0.1`, but a `float` that is already off stays off:

```ballerina
float sum = 0.1 + 0.2;
<decimal>sum // => 0.30000000000000004
```

Converting infinity or NaN panics.

`<float>` and `<int>` convert the other way.
`<int>` rounds to the nearest integer, with halves to even, as it does for a `float`: `<int>2.5d` is `2`.

`decimal:fromString("12.50")` reads a decimal from a string, and returns `decimal|error`, as `int:fromString` does in the [Strings concept][concept-strings].

## Rounding

The `decimal` module has the same rounding functions as the `float` module, called as methods:

```ballerina
decimal x = 2.345d;

x.round(2)     // => 2.34
x.floor()      // => 2
x.ceiling()    // => 3
(-x).abs()     // => 2.345
```

`round(n)` rounds to `n` digits after the decimal point, or to a whole number without an argument.
It rounds halves to the even digit, a rule called [round half to even][wiki-round-half-even], or banker's rounding, which banks use because it does not drift upwards over many roundings:

```ballerina
(2.345d).round(2) // => 2.34, since 4 is even
(2.355d).round(2) // => 2.36, since 6 is even
(2.5d).round()    // => 2
(3.5d).round()    // => 4
```

Since a decimal is exact, a value such as `2.345d` really is halfway, unlike the `float` `2.345`, whose binary value is slightly off.

`quantize` rounds a decimal to the same number of digits as another: `(1.2345d).quantize(0.01d)` is `1.23`.

## When to use `decimal`

Use `decimal` for money, prices, rates and anything else that must add up exactly as it would on paper.
Use `float` for measurements and scientific calculations, where tiny errors do not matter, and where its speed and its functions, such as `sqrt` and `pow`, do.
The `decimal` module has no square roots, powers or trigonometry.

[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-decimal-type]: https://ballerina.io/learn/by-example/decimal-type/
[ref-spec-decimal]: https://ballerina.io/spec/lang/2024R1/#section_5.2.4.2
[wiki-decimal128]: https://en.wikipedia.org/wiki/Decimal128_floating-point_format
[wiki-round-half-even]: https://en.wikipedia.org/wiki/Rounding#Rounding_half_to_even
