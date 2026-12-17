# Introduction

## Strings

A `string` is a sequence of characters, written between double quotes:

```ballerina
string greeting = "Hello, World";
```

Inside the quotes, a backslash starts an *escape*: `\"` is a double quote, `\\` a backslash, `\n` a new line and `\t` a tab.

### Joining strings

`+` joins two strings into a new one:

```ballerina
"Hello" + ", " + "World" // => "Hello, World"
```

Both operands must be strings: `"Speed " + 4` is a compile error.
To join a number to a string, convert it first with its `toString()` method:

```ballerina
int speed = 4;
"Speed " + speed.toString() // => "Speed 4"
```

### String functions

The functions for strings are in the `string` module.
As with the `float` functions in the [Numbers concept][concept-numbers], they are usually called as methods:

```ballerina
greeting.length()       // => 12
string:length(greeting) // => 12, the same
```

The characters of a string are numbered from 0, so `"Hello"` has characters 0 to 4.
`substring(start, end)` gives the characters from `start` up to, but not including, `end`.
Without `end`, it gives the rest of the string:

```ballerina
greeting.substring(0, 5) // => "Hello"
greeting.substring(7)    // => "World"
```

A position outside the string stops the program with an error.

These functions test what a string contains, and return a `boolean`:

```ballerina
greeting.startsWith("Hello") // => true
greeting.endsWith("!")       // => false
greeting.includes("lo, W")   // => true
```

And these return a new string:

```ballerina
"  spaced out  ".trim() // => "spaced out"
greeting.toUpperAscii() // => "HELLO, WORLD"
greeting.toLowerAscii() // => "hello, world"
```

As their names say, `toUpperAscii` and `toLowerAscii` are meant for the [ASCII][wiki-ascii] letters A to Z.

A string never changes: these functions all return a new string, and leave the original as it was.

### Comparing strings

The comparison operators of the [Conditionals concept][concept-conditionals] work on strings too.
`==` and `!=` compare the characters of two strings.
`<`, `<=`, `>` and `>=` compare them character by character, by their character codes: this is alphabetical order for lowercase letters, but every uppercase letter comes before every lowercase one:

```ballerina
"apple" == "apple" // => true
"apple" < "banana" // => true
"Zebra" < "apple"  // => true
```

[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
