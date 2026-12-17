# About

A *string template* builds a string from fixed text and the values of expressions.
It is written as the word `string`, then the text between backticks, with each expression inside `${` and `}`:

```ballerina
string name = "Christiane";
int age = 58;

string `Happy birthday ${name}! You are now ${age} years old!`
// => "Happy birthday Christiane! You are now 58 years old!"
```

Each `${...}` is an *interpolation*.
Its expression is evaluated, converted to a string, and put in its place.
The result is an ordinary `string`, like one built with `+` in the [Strings concept][concept-strings].

The [String templates][ref-bbe-string-templates] example gives a short tour, and the [language specification][ref-spec-string-template] has the details.

## Templates compared with `+`

A template does the same job as joining strings with `+`, but reads more like its result, and converts numbers for you:

```ballerina
"Happy birthday " + name + "! You are now " + age.toString() + " years old!"
string `Happy birthday ${name}! You are now ${age} years old!`
// both => "Happy birthday Christiane! You are now 58 years old!"
```

Ballerina's string templates are like JavaScript's template literals, which are also written between backticks with `${...}`, and like Python's f-strings, which write each expression as `{...}`, without the `$`.
Unlike JavaScript's, a Ballerina string template must start with the word `string`.
The word says what kind of template it is, since Ballerina also has XML templates and [raw templates][ref-bbe-raw-templates], which this syllabus does not cover.
Without it, a template between backticks is a raw template, not a string, so assigning it to a `string` variable is a compile error:

```ballerina
string s = `Hello`;
// compile error: invalid literal for type 'string': raw templates can only be assigned to ...
```

## What can be interpolated

The expression in `${...}` can be any expression, not only a variable, as long as its type is `int`, `float`, `decimal`, `string` or `boolean`:

```ballerina
int guests = 3;
string `${guests} guests, ${guests * 2} drinks` // => "3 guests, 6 drinks"
string `Has room: ${guests < 10}`               // => "Has room: true"
string `Size: ${guests < 10 ? "small" : "big"}` // => "Size: small"
```

Each value is converted as `toString()` would convert it:

```ballerina
float distance = 23.5;
string `${distance} meters` // => "23.5 meters"
string `${1.0}`             // => "1.0"
string `${0.1 + 0.2}`       // => "0.30000000000000004"
```

Any other type is a compile error, such as an array from the [Arrays concept][concept-arrays], a record from the [Records concept][concept-records], nil, or an optional type such as `int?`:

```ballerina
int[] tables = [1, 2];
string `Tables: ${tables}`
// compile error: incompatible types: expected '(int|float|decimal|string|boolean)', found 'int[]'
```

Convert such a value to a string yourself first, for example with `toString()`, or check that an optional value is not nil, as the [Nil concept][concept-nil] shows.
The `decimal` type is covered in the [Decimal concept][concept-decimal].

## Special characters

A template is written exactly as it should appear: backslash escapes such as `\n` do not work in it, and a backslash is an ordinary character.
This is unlike both JavaScript's template literals and Python's f-strings, where `\n` is a new line.
A new line in the template is a new line in the result:

```ballerina
string `a\nb` // => four characters: "a", a backslash, "n" and "b"

string `Line 1
Line 2`       // => "Line 1\nLine 2"
```

A double quote needs no escape in a template.
Only a backtick, and `${`, have a special meaning.
To put them in the result, interpolate them as strings:

```ballerina
string `She said "hi"`          // => "She said \"hi\""
string `Use ${"`"} for code`    // => "Use ` for code"
string `Write $${"{"}x} to fill` // => "Write ${x} to fill"
```

A `$` that is not followed by `{` is an ordinary character: `` string `Costs $5` `` is `"Costs $5"`.

## Formatting numbers

Interpolating a `float` gives every digit that `toString()` would give, which is rarely what a message needs.
`toFixedString` gives a fixed number of digits after the decimal point:

```ballerina
float distance = 23.7834298;
distance.toFixedString(1) // => "23.8"
distance.toFixedString(3) // => "23.783"
distance.toFixedString(0) // => "24"
1.0.toFixedString(2)      // => "1.00"
```

It returns a string, so it fits straight into a template:

```ballerina
string `exactly ${distance.toFixedString(1)} meters` // => "exactly 23.8 meters"
```

A few things to know about `toFixedString`:

- It rounds to the nearest value, and halfway cases to the even digit: `2.5.toFixedString(0)` is `"2"`, and `3.5.toFixedString(0)` is `"4"`.
  This is the same rule as the `<int>` conversion in the [Numbers concept][concept-numbers].
- A `float` holds most decimal fractions only approximately, so a value that looks halfway may not be: `0.15` is really a little less than 0.15, so `0.15.toFixedString(1)` is `"0.1"`.
- With `()` in place of the number of digits, as in `x.toFixedString(())`, it gives as many digits as needed, as `toString()` does.
  A negative number of digits panics.
- Infinity and NaN give `"Infinity"` and `"NaN"`.

`toExpString` is the same, but uses scientific notation: `12345.678.toExpString(2)` is `"1.23e+4"`.
For an `int`, `toString()`, or interpolating it directly, is all that is needed.

## Padding

Three `string` functions pad a string to a given length, for lining up columns or for a fixed number of digits.
`padStart` adds characters at the start, and `padEnd` at the end.
The padding is a space unless another character is given:

```ballerina
"7".padStart(3)        // => "  7"
"7".padEnd(3)          // => "7  "
"7".padStart(3, "*")   // => "**7"
"abc".padEnd(6, ".")   // => "abc..."
```

The padding character must be a single character: `"7".padStart(3, "ab")` is a compile error.

`padZero` pads with zeros, for numbers.
It puts the zeros after a leading `-` or `+`:

```ballerina
"7".padZero(3)  // => "007"
"-7".padZero(4) // => "-007"
```

These are `string` functions, so an `int` must be converted first:

```ballerina
int tableNumber = 7;
string `table ${tableNumber.toString().padZero(3)}` // => "table 007"
```

A string that is already long enough is returned as it is, never cut short:

```ballerina
"1234".padZero(3)    // => "1234"
"abcd".padStart(2)   // => "abcd"
```

The length counts characters, as `length()` does.

## Nesting

A template is an expression, so one template can appear inside another's `${...}`:

```ballerina
string inner = "x";
string `[${string `<${inner}>`}]` // => "[<x>]"
```

This is legal, but hard to read: a local variable is usually clearer.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-decimal]: https://exercism.org/tracks/ballerina/concepts/decimal
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-raw-templates]: https://ballerina.io/learn/by-example/raw-templates/
[ref-bbe-string-templates]: https://ballerina.io/learn/by-example/string-templates/
[ref-spec-string-template]: https://ballerina.io/spec/lang/2024R1/#section_6.6.1
