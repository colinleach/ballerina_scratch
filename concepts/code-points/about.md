# About

Computers store characters as numbers.
[Unicode][wiki-unicode] gives a number, called a [*code point*][wiki-code-point], to every character of nearly every writing system, and to symbols and emoji too.
Code points are written as `U+` and a hexadecimal number:

| Character | Code point | Decimal |
| --------- | ---------- | ------- |
| `A`       | U+0041     | 65      |
| `a`       | U+0061     | 97      |
| `0`       | U+0030     | 48      |
| `é`       | U+00E9     | 233     |
| `γ`       | U+03B3     | 947     |
| `😀`      | U+1F600    | 128512  |

The first 128 code points, U+0000 to U+007F, are the [ASCII][wiki-ascii] characters, with the same numbers that ASCII gives them.
Code points go up to U+10FFFF.

A Ballerina `string` is a sequence of code points, and its `length()` counts them, as the [Strings concept][concept-strings] says.

## Characters are strings

Ballerina has no separate character type, unlike C, Java and Julia.
A single character is a string of length 1.
The `string` module defines the type `string:Char` for exactly these strings:

```ballerina
string:Char letter = "a";
string:Char emoji = "😀";      // one code point, so one character
string:Char two = "ab";        // compile error: expected 'string:Char', found 'string'
```

A `string:Char` is a `string`, so every `string` function works on it, and it can be used wherever a `string` can.
The other way round needs a check: a `string` variable might hold any number of characters, so assigning it to a `string:Char` is a compile error.
A type cast, `<string:Char>`, as in the [Numbers concept][concept-numbers], converts it, and panics if the string does not have exactly one character:

```ballerina
string word = "a";
string:Char c = <string:Char>word; // => "a"
string longer = "ab";
string:Char d = <string:Char>longer;
// panics: 'string' value 'ab' cannot be converted to 'lang.string:Char'
```

Indexing a string gives a `string:Char`:

```ballerina
string greeting = "Hello";
string:Char first = greeting[0]; // => "H"
```

Python is similar: it has no character type, and indexing a string gives a string of length 1.

## Looping over a string

`foreach` goes through a string one character at a time, as it goes through an array in the [Loops concept][concept-loops], and as the [Strings][ref-bbe-strings] example shows:

```ballerina
foreach string:Char c in "héllo" {
    io:println(c);
}
// prints h, é, l, l and o, each on its own line
```

`var` works too, and gives each character the type `string:Char`.

A loop like this is the usual way to build a new string from an old one, character by character:

```ballerina
function withoutSpaces(string s) returns string {
    string result = "";
    foreach string:Char c in s {
        if c != " " {
            result += c;
        }
    }
    return result;
}

withoutSpaces("a b  c") // => "abc"
```

## From characters to code points and back

`toCodePointInt` gives the code point of a `string:Char`, as an `int`:

```ballerina
"a".toCodePointInt()  // => 97
"γ".toCodePointInt()  // => 947
"😀".toCodePointInt() // => 128512
```

It works only on a `string:Char`: on a `string` variable, it is a compile error, even if the string happens to hold one character.

`string:fromCodePointInt` goes the other way.
Not every `int` is a code point, so it returns an error value for a number that is not, such as `-1`, a number above `0x10FFFF`, or one of the *surrogates*, U+D800 to U+DFFF, which Unicode reserves for the UTF-16 encoding.
So its result has the type `string:Char|error`, a *union* of the two types, which the [Union Types concept][concept-union-types] explains.
When the number is sure to be valid, `checkpanic` gives the `string:Char`, and panics if the result is an error:

```ballerina
string:Char c = checkpanic string:fromCodePointInt(947); // => "γ"
string:fromCodePointInt(0xD800) // => error("Invalid codepoint: 55296")
```

The [Errors concept][concept-errors] shows `checkpanic`, and better ways to handle an error, such as `check`.

`fromCodePointInt` is called with its module prefix, `string:`, since there is no character yet to call it on as a method.

For a whole string, `toCodePointInts` gives an array of code points, and `string:fromCodePointInts` turns such an array back into a string, again as `string|error`:

```ballerina
"aγ😀".toCodePointInts()                         // => [97, 947, 128512]
checkpanic string:fromCodePointInts([72, 105])  // => "Hi"
```

`toCodePointInts` works on any `string`.

## Arithmetic on code points

Related characters often have consecutive code points, so arithmetic on code points can move between them:

```ballerina
int next = "a".toCodePointInt() + 1;
checkpanic string:fromCodePointInt(next) // => "b"

"7".toCodePointInt() - "0".toCodePointInt() // => 7, the digit's value
```

In ASCII, each lowercase letter's code point is 32 more than its capital's: `A` is 65 and `a` is 97.
The Greek alphabet has the same gap: `Γ` is U+0393 (915), and `γ` is U+03B3 (947).
For the letters A to Z, the [Strings concept][concept-strings]'s `toUpperAscii` and `toLowerAscii` are simpler.
Ballerina's library has no case conversion for other letters.

## Classifying characters

The `string` module has no functions such as `isDigit` or `isLetter`, which Java, Python and Julia have.
Instead, test whether a character's code point is in a range:

```ballerina
function isDigit(string:Char c) returns boolean {
    int code = c.toCodePointInt();
    return code >= 48 && code <= 57;
}

isDigit("7") // => true
isDigit("x") // => false
```

Some useful ranges:

| Characters                     | Code points      | Decimal    |
| ------------------------------ | ---------------- | ---------- |
| digits `0` to `9`              | U+0030 to U+0039 | 48 to 57   |
| capitals `A` to `Z`            | U+0041 to U+005A | 65 to 90   |
| small letters `a` to `z`       | U+0061 to U+007A | 97 to 122  |
| Greek capitals `Α` to `Ω`      | U+0391 to U+03A9 | 913 to 937 |
| Greek small letters `α` to `ω` | U+03B1 to U+03C9 | 945 to 969 |

A hexadecimal literal, such as `0x30`, can make a range easier to match with a Unicode chart: `code >= 0x30 && code <= 0x39` is the same test.

Comparing single characters with `<` and `>`, as in the [Strings concept][concept-strings], compares their code points, so `c >= "0" && c <= "9"` is also the same test.
It reads well, and it is safe for a `string:Char`.
On a `string` that might be longer, it goes wrong: `"5x" >= "0" && "5x" <= "9"` is `true`.

These tests cover only the characters in the ranges they name.
Unicode has many more digits, letters and spaces, in other scripts, and deciding which category a character belongs to needs the tables of the Unicode standard.

## What a code point is not

A code point is not always what a reader sees as one character.
Some characters can be written as a letter followed by a [*combining* mark][wiki-combining-character], which is a code point of its own:

```ballerina
"é".length()        // => 1, U+00E9
"e\u{301}".length() // => 2, e and U+0301, a combining acute accent
```

Both look like `é`, but they are different strings, and `==` says they are not equal.
A character such as a flag, or an emoji with a skin tone, can also be several code points.
What a reader sees as one character is a *grapheme cluster*; Ballerina's library has no functions for them.

Other languages count differently.
Java and JavaScript strings are sequences of UTF-16 *code units*, so `😀`, which needs two of them, has length 2 there.
In Ballerina and Python, it has length 1.

[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
[ref-bbe-strings]: https://ballerina.io/learn/by-example/strings/
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
[wiki-code-point]: https://en.wikipedia.org/wiki/Code_point
[wiki-combining-character]: https://en.wikipedia.org/wiki/Combining_character
[wiki-unicode]: https://en.wikipedia.org/wiki/Unicode
