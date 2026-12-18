# Introduction

## Regular Expressions

A regular expression is a pattern that describes a set of strings, used to check, search, split and change text.
This concept assumes that you have met regular expressions in another language: Ballerina's pattern syntax is close to JavaScript's, and this introduction concentrates on how Ballerina uses it.

### Regular expression literals

A regular expression is written as `re` followed by the pattern between backticks (`` ` ``), and its type is `string:RegExp`:

```ballerina
string:RegExp emoji = re `emoji[0-9]+`;
```

Inside the backticks, a backslash is part of the pattern, so `\d` means a digit, without doubling the backslash.
`\d`, `\w` and `\s` mean a digit, a word character and a space character, as in JavaScript, except that `\d` and `\w` also match digits and letters outside ASCII, such as `é`.

The compiler checks the pattern, so a mistake such as an unclosed `[` is a compile error.

Flags apply to a group: `(?i:...)` ignores case inside the group.
`(?i)` on its own is a compile error.

### Functions on regular expressions

The functions for regular expressions are in the module `lang.regexp`, and are called as methods on a pattern, as `string` functions are called on strings in the [Strings concept][concept-strings].
Calling them needs no import, but naming the module's types, such as `regexp:Span`, needs this line at the top of the file:

```ballerina
import ballerina/lang.regexp;
```

`isFullMatch` tells whether the whole string matches:

```ballerina
string:RegExp phone = re `[0-9]{3}-[0-9]{4}`;
phone.isFullMatch("555-1234")      // => true
phone.isFullMatch("call 555-1234") // => false
```

`find` looks for the first match anywhere in the string, and returns a `regexp:Span`, or nil, as in the [Nil concept][concept-nil], if there is none.
A span records where the match is: `span.startIndex` and `span.endIndex` give the indexes where it starts and ends, and `span.substring()` gives the text that matched:

```ballerina
regexp:Span? span = re `emoji[0-9]+`.find("I love emoji3465 games");
if span is regexp:Span {
    span.substring() // => "emoji3465"
}
```

`^` and `$` anchor a pattern to the start and end of the string, as in other languages.

`findAll` returns an array of every match, from left to right, as a `regexp:Span[]`:

```ballerina
regexp:Span[] spans = re `[0-9]+`.findAll("a1 b22 c333");
spans[1].substring() // => "22"
```

### Capturing groups

`findGroups` finds the first match, and returns its groups as a `regexp:Groups`, or nil if there is no match.
A `Groups` is an array: index 0 is the whole match, and index 1 onwards are the groups in parentheses.
Index 0 is always a `regexp:Span`, but each capturing group is a `regexp:Span?`, so check it before use:

```ballerina
regexp:Groups? groups = re `(\d+)-(\d+)`.findGroups("pages 10-25");
if groups is regexp:Groups {
    regexp:Span? first = groups[1];
    if first is regexp:Span {
        first.substring() // => "10"
    }
}
```

### Replacing and splitting

`replace` replaces the first match, and `replaceAll` every match, returning a new string:

```ballerina
re `\s+`.replaceAll("a   b  c", " ") // => "a b c"
```

`$1` in the replacement string has no special meaning: it does not insert the first group, as it would in JavaScript and Java.

`split` breaks a string at every match, and returns the pieces as a `string[]`:

```ballerina
re `-`.split("10-25") // => ["10", "25"]
```

[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
