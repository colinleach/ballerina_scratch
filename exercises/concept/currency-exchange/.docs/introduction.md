# Introduction

## Numbers

Ballerina has two main types of number: `int` for whole numbers, and `float` for numbers with a fractional part.

### Integers and floats

An `int` is a whole number, such as `42` or `-7`, stored in 64 bits.

A `float` is a [floating-point number][wiki-double], such as `1.5` or `-0.25`, stored in 64 bits, like `double` in C and Java, and every number in JavaScript.
A `float` literal has a decimal point, an exponent, or both, as in `1.0`, `2.5e3` (2500) and `1e-3` (0.001).

Floating-point numbers are approximate, since most decimal fractions cannot be stored exactly in binary:

```ballerina
0.1 + 0.2 // => 0.30000000000000004
```

### Arithmetic

`+`, `-`, `*` and `/` work on both types, and `%` gives the remainder of a division.

Dividing two integers gives an integer: the fractional part is discarded, so the result is rounded towards zero.
The remainder has the same sign as the number divided.

```ballerina
7 / 2     // => 3
-7 / 2    // => -3
7 % 3     // => 1
-7 % 3    // => -1
7.0 / 2.0 // => 3.5
7.5 % 2.0 // => 1.5
```

Dividing an integer by zero, or a result too large for an `int`, stops the program with an error.

### Mixing `int` and `float`

An `int` is never converted to a `float`, or the other way round, without your asking, except by `*`, `/` and `%`:

- `+` and `-` need both operands to have the same type.
- `*`, `/` and `%` also accept an `int` as the second operand, and `*` accepts one as either operand.
  The `int` is converted to a `float` first.

```ballerina
int bills = 4;
float price = 2.5;

price * bills // => 10.0
price / bills // => 0.625
price + bills // compile error: operator '+' not defined for 'float' and 'int'
```

A number written directly in the code, such as `2`, becomes a `float` wherever a `float` is expected, as in `float half = 1;`.

### Conversion

`<float>` converts an `int` to a `float`, and `<int>` converts a `float` to an `int`:

```ballerina
<float>bills // => 4.0
<int>2.7     // => 3
<int>-2.7    // => -3
```

`<int>` rounds to the *nearest* integer: it does not just drop the fractional part.

### Rounding

These functions of the `float` module round a `float`, and return a `float`:

```ballerina
float:floor(2.7)    // => 2.0, rounded down
float:ceiling(2.1)  // => 3.0, rounded up
float:round(2.7)    // => 3.0, rounded to the nearest
```

The `float:` prefix names the module of functions for `float` values.
Each of these functions can also be called on the value itself, as in `price.floor()`, which means the same as `float:floor(price)`.

[wiki-double]: https://en.wikipedia.org/wiki/Double-precision_floating-point_format
