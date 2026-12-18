# About

A `string` is an immutable sequence of [Unicode][wiki-unicode] characters.
The [Strings][ref-bbe-strings] example gives a short tour.

## String literals

A string literal is written between double quotes: `"Hello"`.
Single quotes do not make a string: in Ballerina, `'` starts a quoted identifier, as in `'from`, which the [Basics concept][concept-basics] shows.

### Escapes

Inside the quotes, a backslash starts an *escape*:

| Escape      | Character                                  |
| ----------- | ------------------------------------------ |
| `\"`        | double quote                               |
| `\\`        | backslash                                  |
| `\n`        | new line                                   |
| `\t`        | tab                                        |
| `\r`        | carriage return                            |
| `\u{1F600}` | the character with code point U+1F600, 😀 |

A string can also be written as a *string template*, between backticks, which the [String Templates concept][concept-string-templates] covers.

## Joining strings

`+` joins two strings into a new string:

```ballerina
"Hello" + ", " + "World" // => "Hello, World"
```

`+=` appends to a string variable:

```ballerina
string path = "home";
path += "/user"; // path is now "home/user"
```

Unlike in Java and JavaScript, `+` never converts a number to a string: `"Speed " + 4` is a compile error, `operator '+' not defined for 'string' and 'int'`.
Convert the number first with `toString()`, a method that every value has:

```ballerina
int speed = 4;
"Speed " + speed.toString() // => "Speed 4"
2.5.toString()              // => "2.5"
true.toString()             // => "true"
```

For anything longer than joining two or three pieces, a string template is clearer.

## Library functions

The functions for strings are in the `string` module of the language library.
As with the `int` and `float` modules in the [Numbers concept][concept-numbers], each can be called with the module's prefix or as a method:

```ballerina
string greeting = "Hello, World";

string:length(greeting) // => 12
greeting.length()       // => 12
```

The method form is the usual one.

Strings never change.
Every function that seems to change a string returns a new one, and leaves the original as it was.

### Length and position

`length()` gives the number of characters.
It counts Unicode code points, so `"héllo".length()` is `5`, and `"😀".length()` is `1`, unlike in Java and JavaScript, where 😀 has length 2.
The [Code Points concept][concept-code-points] says more about characters.

The characters of a string are numbered from 0.
Indexing a string gives the character at a position, itself as a string of length 1:

```ballerina
greeting[0] // => "H"
greeting[7] // => "W"
```

### Substrings

`substring(start, end)` gives the characters from `start` up to, but not including, `end`.
Without `end`, it gives everything from `start` to the end of the string:

```ballerina
greeting.substring(0, 5) // => "Hello"
greeting.substring(7)    // => "World"
greeting.substring(3, 3) // => ""
```

So `s.substring(0, n)` is the first `n` characters of `s`, and `s.substring(n)` is everything after them.

A position below 0 or beyond the end of the string, or an `end` before `start`, panics:

```ballerina
"abc".substring(2, 9) // panics: string index out of range ...
greeting[20]          // panics: string index out of range ...
```

### Searching

These functions test a string's contents, and return a `boolean`:

```ballerina
greeting.startsWith("Hello") // => true
greeting.endsWith("!")       // => false
greeting.includes("lo, W")   // => true
```

`indexOf` and `lastIndexOf` give the position of a substring:

```ballerina
greeting.indexOf("o")     // => 4
greeting.lastIndexOf("o") // => 8
```

When the substring is not found, they return nil, `()`, so their result has the type `int?`, which the [Nil concept][concept-nil] explains.

### Changing case and trimming

```ballerina
greeting.toUpperAscii()             // => "HELLO, WORLD"
greeting.toLowerAscii()             // => "hello, world"
"ab".equalsIgnoreCaseAscii("AB")    // => true
"  spaced out  ".trim()             // => "spaced out"
```

The library documents `toUpperAscii`, `toLowerAscii` and `equalsIgnoreCaseAscii` as dealing only with the [ASCII][wiki-ascii] letters A to Z.
`equalsIgnoreCaseAscii` keeps to this, so `"é".equalsIgnoreCaseAscii("É")` is `false`.
But in the current distribution `toUpperAscii` and `toLowerAscii` change other letters too: `"é".toUpperAscii()` gives `"É"`, and `"ß".toUpperAscii()` gives `"SS"`.
Use them on ASCII text, where both agree, and do not rely on what they do to other letters.

`trim()` removes whitespace from both ends of a string.

## Comparing strings

The comparison operators of the [Conditionals concept][concept-conditionals] work on strings.
`==` and `!=` compare the characters of two strings, as in Python and JavaScript, rather than whether they are the same object, as `==` does in Java.

`<`, `<=`, `>` and `>=` compare strings character by character, by their Unicode code points.
For lowercase letters alone, this is alphabetical order, but every uppercase letter comes before every lowercase one:

```ballerina
"apple" < "banana" // => true
"Zebra" < "apple"  // => true
"abc" < "abd"      // => true
"" < "a"           // => true
```

To compare without regard to case, convert both strings to the same case first.

## Converting strings to numbers

`int:fromString` and `float:fromString` read a number from a string:

```ballerina
int:fromString("123")   // => 123
float:fromString("2.5") // => 2.5
```

Since the string might not hold a number, they return an error value in that case, so their result has the type `int|error` or `float|error`.
The [Errors concept][concept-errors] shows how to deal with it.

[concept-basics]: https://exercism.org/tracks/ballerina/concepts/basics
[concept-code-points]: https://exercism.org/tracks/ballerina/concepts/code-points
[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[concept-string-templates]: https://exercism.org/tracks/ballerina/concepts/string-templates
[ref-bbe-strings]: https://ballerina.io/learn/by-example/strings/
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
[wiki-unicode]: https://en.wikipedia.org/wiki/Unicode
