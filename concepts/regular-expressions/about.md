# About

A [regular expression][wiki-regex] is a pattern that describes a set of strings, used to check, search, split and change text.
Ballerina has regular expressions built into the language: a pattern is a value of its own type, written with its own literal syntax, and the compiler checks the pattern when it compiles the program.

This concept assumes that you have met regular expressions in another language, and concentrates on how Ballerina uses them.
To learn or refresh the pattern syntax, see [Regex101][web-regex101] or [Regular-Expressions.info][web-regex-info].
The [RegExp type][ref-bbe-regexp-type], [RegExp match operations][ref-bbe-regexp-match], [RegExp find operations][ref-bbe-regexp-find] and [RegExp replace operations][ref-bbe-regexp-replace] examples give a short tour, and the language specification describes the [syntax][ref-spec-regexp].

## Regular expression literals

A regular expression is written as `re` followed by a backtick string:

```ballerina
string:RegExp emoji = re `emoji[0-9]+`;
```

Its type is `string:RegExp`, which is also available as `regexp:RegExp`.
Inside the backticks, a backslash is part of the pattern, so `\d` means a digit, without the doubled backslash that a pattern in an ordinary string would need in Java or Python.
A backtick cannot appear inside, and since `${` starts an insertion (see below), a `$` followed by `{` must be escaped, as `\$\{`.

The compiler checks the pattern, so a mistake such as an unclosed `[` is a compile error.

`${...}` inserts the value of a string expression, as in the [String Templates concept][concept-string-templates].
The inserted text becomes part of the *pattern*, so its special characters keep their meaning: with `string w = "a.b"`, `` re `${w}` `` also matches `"axb"`.

To build a pattern at run time, `regexp:fromString` takes a string, and returns an error if the pattern is not valid:

```ballerina
regexp:RegExp|error pattern = regexp:fromString("[a"); // an error
```

## The `lang.regexp` module

The functions for regular expressions are in the module `lang.regexp`, and are called as methods on a `RegExp` value, as `string` functions are called on strings in the [Strings concept][concept-strings]:

```ballerina
re `[0-9]+`.isFullMatch("2024") // => true
```

Calling them needs no import, but naming the module's types, such as `regexp:Span`, does:

```ballerina
import ballerina/lang.regexp;
```

## Pattern syntax

The syntax follows JavaScript's regular expressions, with some differences.
It includes:

- character classes such as `[a-z]` and `[^0-9]`, and the escapes `\d`, `\w`, `\s` and their negations `\D`, `\W`, `\S`;
- Unicode properties, such as `\p{L}` for any letter;
- quantifiers `*`, `+`, `?`, `{2}` and `{2,5}`, and their lazy forms such as `+?`;
- the anchors `^` and `$`, and alternation with `|`;
- capturing groups `(...)`, and non-capturing groups `(?:...)`.

Some differences from JavaScript, Python and Java:

- Flags apply to a group, as `(?i:...)`, which ignores case inside the group only.
  `(?i)` on its own is a compile error.
  The flags are `i` (ignore case), `m` (`^` and `$` match at line breaks), `s` (`.` matches a line break) and `x` (ignore whitespace in the pattern).
- `\d` and `\w` match Unicode digits and letters, so `\w` matches `é`, unlike in JavaScript.
- There are no named groups, no lookahead or lookbehind, and no word boundary `\b`: each is a compile error.

## Matching a whole string

`isFullMatch` tells whether the whole string matches the pattern:

```ballerina
string:RegExp phone = re `[0-9]{3}-[0-9]{4}`;
phone.isFullMatch("555-1234")      // => true
phone.isFullMatch("call 555-1234") // => false
```

The same test can be written the other way round, with the `string` function `matches`: `"555-1234".matches(phone)`.
Another `string` function, `includesMatch`, tells whether the pattern matches anywhere in the string: `"call 555-1234".includesMatch(phone)` is `true`.

## Finding matches

`find` looks for the first match anywhere in the string, and returns a `regexp:Span`, or nil, as in the [Nil concept][concept-nil], if there is none.
A span records where the match is: its fields `startIndex` and `endIndex`, and its method `substring()`, which gives the text that matched:

```ballerina
regexp:Span? span = re `emoji[0-9]+`.find("I love emoji3465 games");
if span is regexp:Span {
    span.startIndex  // => 7
    span.substring() // => "emoji3465"
}
```

`find` takes an optional second argument, the index to start from.
`^` and `$` still anchor to the start and end of the whole string, so `` re `^chatbot` `` finds a match only at the start.

`findAll` returns an array of every match that does not overlap an earlier one, from left to right, and an empty array if there is none:

```ballerina
regexp:Span[] spans = re `[0-9]+`.findAll("a1 b22 c333");
spans.length()       // => 3
spans[1].substring() // => "22"
```

`matchAt(str, i)` is like `isFullMatch`, but starts at index `i`: the match must begin at `i` and run to the end of the string.

## Capturing groups

`findGroups` finds the first match, like `find`, and returns its groups as a `regexp:Groups`, or nil if there is no match.
`Groups` is an array of spans: index 0 is the whole match, and index 1 onwards are the capturing groups, numbered by their opening parentheses.
Index 0 is always a `regexp:Span`, but each capturing group is a `regexp:Span?`, so check it before use:

```ballerina
regexp:Groups? groups = re `(\w+), (\w+)`.findGroups("Smith, John");
if groups is regexp:Groups {
    regexp:Span? surname = groups[1];
    regexp:Span? name = groups[2];
    if surname is regexp:Span && name is regexp:Span {
        name.substring() + " " + surname.substring() // => "John Smith"
    }
}
```

`findAllGroups` returns the groups of every match, as a `regexp:Groups[]`.

~~~~exercism/caution
In Ballerina 2201.13, a group that takes no part in the match, such as `(a)?` when there is no `a`, is left out of `Groups` entirely, and the groups after it move down one index:
`` re `(a)?(b)`.findGroups("b") `` gives two spans, `"b"` and `"b"`, so the `(b)` group is at index 1, not 2.
Where possible, write patterns in which every group always takes part.
~~~~

## Replacing

`replace` replaces the first match, and `replaceAll` every match, returning a new string; the original is unchanged, since strings are immutable:

```ballerina
re `emoji[0-9]+`.replaceAll("hi emoji1 there emoji22", "") // => "hi  there "
re `\s+`.replaceAll("a   b  c", " ")                     // => "a b c"
re `x`.replace("abc", "#")                               // => "abc"
```

`$1` in the replacement string has no special meaning: it is inserted as it is, and does not insert the first group, as it would in JavaScript and Java (Python writes the first group as `\1`).
To build the replacement from the groups, pass a function that takes the match's `regexp:Groups` and returns the replacement, as in the [Higher-Order Functions concept][concept-higher-order-functions], or use `findGroups` and build the new string yourself.

## Splitting

`split` breaks a string at every match, and returns the pieces as a `string[]`, as in the [Arrays concept][concept-arrays].
The pattern is the receiver, and the string the argument:

```ballerina
re `, `.split("Smith, John")  // => ["Smith", "John"]
re `,`.split("a,,b")          // => ["a", "", "b"]
```

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-higher-order-functions]: https://exercism.org/tracks/ballerina/concepts/higher-order-functions
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-string-templates]: https://exercism.org/tracks/ballerina/concepts/string-templates
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-regexp-find]: https://ballerina.io/learn/by-example/regexp-find-operations/
[ref-bbe-regexp-match]: https://ballerina.io/learn/by-example/regexp-match-operations/
[ref-bbe-regexp-replace]: https://ballerina.io/learn/by-example/regexp-replace-operations/
[ref-bbe-regexp-type]: https://ballerina.io/learn/by-example/regexp-type/
[ref-spec-regexp]: https://ballerina.io/spec/lang/2024R1/#section_10.1
[web-regex-info]: https://www.regular-expressions.info/
[web-regex101]: https://regex101.com/
[wiki-regex]: https://en.wikipedia.org/wiki/Regular_expression
