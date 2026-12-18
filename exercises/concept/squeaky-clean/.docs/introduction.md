# Introduction

## Code Points

Computers store characters as numbers.
[Unicode][wiki-unicode] gives a number, called a *code point*, to every character of nearly every writing system, and to symbols and emoji too.
For example, `A` is 65, `a` is 97, the Greek letter `γ` is 947, and `😀` is 128512.
The first 128 code points are the same as in [ASCII][wiki-ascii].

### Characters are strings

Ballerina has no separate character type.
A single character is a string of length 1, and the `string` module has a type, `string:Char`, for exactly these strings:

```ballerina
string:Char letter = "a";
string:Char emoji = "😀";
string:Char two = "ab"; // compile error
```

A `string:Char` can be used wherever a `string` can.
Indexing a string gives a `string:Char`: `"Hello"[0]` is `"H"`, and, as for an array, the first index is 0.

### Looping over a string

`foreach` goes through a string one character at a time, as it goes through an array in the [Loops concept][concept-loops]:

```ballerina
string result = "";
foreach string:Char c in "a b c" {
    if c != " " {
        result += c;
    }
}
result // => "abc"
```

`+=` joins strings too, so `result += c` adds `c` to the end of `result`.

### Code points

`toCodePointInt` gives the code point of a `string:Char`, as an `int`:

```ballerina
"a".toCodePointInt() // => 97
"γ".toCodePointInt() // => 947
```

It works only on a `string:Char`, not on a `string` that might be longer.

`string:fromCodePointInt` gives the character with a code point.
Not every `int` is a code point, so this function can return an *error* value instead of a character.
When you know that the number is a valid code point, put `checkpanic` in front of the call: it gives the character, and stops the program if the result is an error:

```ballerina
string:Char c = checkpanic string:fromCodePointInt(98); // => "b"
```

`toCodePointInts` and `string:fromCodePointInts` do the same for a whole string, with an array of code points:

```ballerina
"Hi".toCodePointInts()                          // => [72, 105]
checkpanic string:fromCodePointInts([72, 105])  // => "Hi"
```

### Classifying characters

Ballerina's `string` module has no functions such as `isDigit` or `isLetter`.
Instead, test whether a character's code point is in a range.
Related characters usually have consecutive code points: the digits `0` to `9` are 48 to 57, and the capitals `A` to `Z` are 65 to 90.

```ballerina
string:Char c = "7";
int code = c.toCodePointInt();
boolean isDigit = code >= 48 && code <= 57; // => true
```

Arithmetic on code points moves between related characters.
For example, each lowercase ASCII letter's code point is 32 more than its capital's, and the Greek alphabet has the same gap: `Γ` is 915, and `γ` is 947.

[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
[wiki-unicode]: https://en.wikipedia.org/wiki/Unicode
