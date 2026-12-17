# Introduction

## String Templates

A *string template* builds a string from fixed text and the values of expressions.
It is written as the word `string`, then the text between backticks, with each expression inside `${` and `}`:

```ballerina
string name = "Christiane";
int age = 58;

string `Happy birthday ${name}! You are now ${age} years old!`
// => "Happy birthday Christiane! You are now 58 years old!"
```

The result is an ordinary `string`, the same as joining the pieces with `+`, as in the [Strings concept][concept-strings], but easier to read.

The expression in `${...}` can be any expression whose type is `int`, `float`, `string` or `boolean`, not only a variable.
Numbers are converted for you, as `toString()` would convert them:

```ballerina
int guests = 3;
string `${guests} guests, ${guests * 2} drinks` // => "3 guests, 6 drinks"
```

Do not forget the word `string` before the backticks: without it, the template is not a string, and assigning it to a `string` is a compile error.

A template keeps its text exactly as written, so escapes such as `\n` do not work in it: `` string `a\nb` `` has a backslash and an `n` in the middle, not a new line.
To put a new line in a string, join an ordinary string literal such as `"\n"` with `+`, or interpolate it, as in `${"\n"}`.

### Formatting numbers

Interpolating a `float` gives all its digits, as `toString()` does.
`toFixedString` gives a fixed number of digits after the decimal point, rounding the last one:

```ballerina
float distance = 23.7834298;
distance.toFixedString(1) // => "23.8"
distance.toFixedString(3) // => "23.783"

string `exactly ${distance.toFixedString(2)} meters` // => "exactly 23.78 meters"
```

### Padding

These `string` functions pad a string to a given length.
`padStart` adds spaces at the start, and `padEnd` at the end; a single character given as a second argument is used instead of a space.
`padZero` adds zeros at the start:

```ballerina
"7".padStart(3)      // => "  7"
"7".padEnd(3, ".")   // => "7.."
"42".padZero(5)      // => "00042"
"12345".padZero(3)   // => "12345", already long enough
```

They work on strings, so convert a number with `toString()` first.

[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
