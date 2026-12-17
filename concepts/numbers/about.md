# About

Ballerina has three numeric types:

- `int`, for whole numbers;
- `float`, for [floating-point][wiki-double] numbers;
- `decimal`, for exact decimal fractions, which the [Decimal concept][concept-decimal] covers.

They are separate types, and Ballerina never converts one to another without being asked, except in the few cases described below.
The [Integers][ref-bbe-integers] and [Floating point numbers][ref-bbe-floating-point-numbers] examples show both types in use.

## Integers

An `int` is a 64-bit signed integer, from `int:MIN_VALUE` (-9,223,372,036,854,775,808) to `int:MAX_VALUE` (9,223,372,036,854,775,807).
Literals are written in decimal, as in `42`, or in hexadecimal, as in `0x1A` (26).

An `int` never silently overflows.
A result outside the range of `int` stops the program with an error, a *panic*, which the [Errors concept][concept-errors] describes:

```ballerina
int:MAX_VALUE + 1 // panics: int range overflow
```

This is unlike Java and Go, where integers wrap around silently, and unlike Python, whose integers have no limit.

## Floating-point numbers

A `float` is an [IEEE 754][wiki-ieee754] double-precision number, the same as `double` in C and Java, `float` in Python, and every number in JavaScript.
It holds about 15 to 17 significant decimal digits.

A `float` literal has a decimal point, an exponent, or both: `1.0`, `0.25`, `2.5e3` (2500.0) and `1e-3` (0.001).
A suffix `f`, as in `2f`, also makes a `float`.

### Floating-point numbers are approximate

Most decimal fractions, such as `0.1`, have no exact binary representation, so arithmetic on them can be slightly off:

```ballerina
0.1 + 0.2        // => 0.30000000000000004
0.1 + 0.2 == 0.3 // => false
```

This is true in every language that uses IEEE 754 numbers, as the page [0.30000000000000004.com][web-floating-point] shows.
Where exact decimal fractions matter, as with money, the [Decimal concept][concept-decimal] has a better type.

### Infinity and NaN

Unlike integer arithmetic, `float` arithmetic never panics.
Dividing by zero gives infinity, and a result with no meaning gives [NaN][wiki-nan], "not a number":

```ballerina
1.0 / 0.0  // => Infinity
-1.0 / 0.0 // => -Infinity
0.0 / 0.0  // => NaN
```

They are also available as `float:Infinity` and `float:NaN`.

## Arithmetic

The arithmetic operators are `+`, `-`, `*`, `/` and `%`, with `*`, `/` and `%` done before `+` and `-`.
The [Binary operators][ref-bbe-binary-operators] example lists them all.

### Integer division and remainder

`/` on two integers gives an integer, discarding any fractional part, so it rounds towards zero.
`%` gives the remainder, which has the same sign as the number divided, so that `(x / y) * y + x % y` is always `x`:

```ballerina
7 / 2   // => 3
-7 / 2  // => -3
7 % 3   // => 1
-7 % 3  // => -1
7 % -3  // => 1
```

`/` on integers truncates as in C and Java, and `%` gives the same results as in C, Java and JavaScript.
It differs from Python, where `//` rounds down and `%` takes the sign of the divisor: in Python, `-7 // 2` is `-4` and `-7 % 3` is `2`.

Dividing an integer by zero, with `/` or `%`, panics, as does `int:MIN_VALUE / -1`, whose result is too large for an `int`.

### Floating-point division and remainder

`/` on two floats gives a float, and `%` gives the remainder, again with the sign of the number divided:

```ballerina
7.0 / 2.0  // => 3.5
7.5 % 2.0  // => 1.5
-7.5 % 2.0 // => -1.5
```

## Mixing `int` and `float`

The rules for mixing the two types in one operation are [precise][ref-spec-multiplicative]:

- `+` and `-` need both operands to have the same type.
- `*`, `/` and `%` also accept an `int` as the second operand, which is converted to the type of the first.
- `*` also accepts an `int` as the first operand.

```ballerina
int bills = 4;
float price = 2.5;

price * bills // => 10.0
bills * price // => 10.0
price / bills // => 0.625
price % bills // => 2.5
price + bills // compile error: operator '+' not defined for 'float' and 'int'
bills / price // compile error: operator '/' not defined for 'int'(dividend) and 'float'(divisor)
```

A variable is never converted on assignment, so `float total = bills;` is a compile error.

A numeric literal is different: its type comes from where it is used.
So `float half = 1;` is allowed, and `2.5 * 2` is a `float`, since `2` is read as `2.0`.

## Conversion

A [type cast][ref-spec-type-cast], written with the target type in angle brackets, converts between the numeric types:

```ballerina
<float>4    // => 4.0
<int>2.7    // => 3
<int>-2.7   // => -3
<int>2.5    // => 2
<int>3.5    // => 4
```

`<int>` rounds to the nearest integer.
When the fractional part is exactly 0.5, it rounds to the even neighbour, a rule called [round half to even][wiki-rounding-half-even], or banker's rounding.
This is unlike C, Java and Python, whose casts and `int()` simply drop the fractional part.

`<int>` panics if the `float` is NaN, infinite, or outside the range of `int`.

To drop the fractional part, or round in a particular direction, round the `float` first, as below, then convert it.

## Library functions

Each numeric type has a module of functions in Ballerina's language library: `int` for integers, and `float` for floats.
A function can be called with the module's prefix, or as a *method* on the value, with a dot; the two forms mean the same:

```ballerina
float:floor(2.7) // => 2.0
2.7.floor()      // => 2.0
```

The [Langlib functions][ref-bbe-langlib-functions] example shows how this works.

### Rounding

These functions take a `float` and return a `float`:

```ballerina
float:floor(2.7)     // => 2.0, rounded down
float:floor(-2.7)    // => -3.0
float:ceiling(2.1)   // => 3.0, rounded up
float:round(2.7)     // => 3.0, rounded to the nearest
float:round(2.5)     // => 2.0, half to even, as with <int>
float:round(2.567, 2) // => 2.57, to 2 decimal places
```

So `<int>float:floor(x)` drops the fractional part of a positive `x`.

### Other functions

```ballerina
int:abs(-5)          // => 5
float:abs(-2.5)      // => 2.5
int:max(3, 9, 4)     // => 9
int:min(3, 9)        // => 3
float:sqrt(16.0)     // => 4.0
float:pow(2.0, 10.0) // => 1024.0
```

`int:max`, `int:min`, `float:max` and `float:min` accept any number of arguments.
The `float` module also has the constants `float:PI` and `float:E`, and functions such as `float:log`, `float:exp` and `float:sin`.

[concept-decimal]: https://exercism.org/tracks/ballerina/concepts/decimal
[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[ref-bbe-integers]: https://ballerina.io/learn/by-example/integers/
[ref-bbe-floating-point-numbers]: https://ballerina.io/learn/by-example/floating-point-numbers/
[ref-bbe-binary-operators]: https://ballerina.io/learn/by-example/binary-operators/
[ref-bbe-langlib-functions]: https://ballerina.io/learn/by-example/langlib-functions/
[ref-spec-multiplicative]: https://ballerina.io/spec/lang/2024R1/#section_6.23
[ref-spec-type-cast]: https://ballerina.io/spec/lang/2024R1/#section_6.20
[wiki-double]: https://en.wikipedia.org/wiki/Double-precision_floating-point_format
[wiki-ieee754]: https://en.wikipedia.org/wiki/IEEE_754
[wiki-nan]: https://en.wikipedia.org/wiki/NaN
[wiki-rounding-half-even]: https://en.wikipedia.org/wiki/Rounding#Rounding_half_to_even
[web-floating-point]: https://0.30000000000000004.com/
