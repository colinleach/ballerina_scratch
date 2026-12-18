# Hints

## General

- [Regex101][web-regex101] is a good place to try out a pattern; choose the ECMAScript (JavaScript) flavour, which is closest to Ballerina's.
- To name the types `regexp:Span` and `regexp:Groups`, add `import ballerina/lang.regexp;` at the top of the file.
  An import that is not used is a compile error, so add it only when you use one of them.

## 1. Check valid command

- One function checks whether a pattern matches the whole string, so the pattern needs to allow anything after the first word.
- A flag in a group can make part of a pattern ignore case.

## 2. Remove encrypted emojis

- One function replaces every match of a pattern.
- Replacing a match with the empty string removes it.

## 3. Check valid phone number

- Parentheses and `+` are special in a pattern, so a backslash before each one makes it match itself.
- A quantifier in braces, such as `{2}`, matches an exact number of repetitions.
- `+` joins two strings, as in the [Strings concept][concept-strings].

## 4. Get website links

- `\w` matches one letter, digit or underscore, and a group with a quantifier repeats a whole part of the pattern.
- One function finds every match, and each match has a method that gives its text.
- A `foreach` loop, from the [Loops concept][concept-loops], and `push`, from the [Arrays concept][concept-arrays], can build the array.

## 5. Greet the user

- Capturing groups can pick out the surname and the first name.
- `\w` also matches letters with accents.
- The pattern must match the whole name, not only part of it, or a name such as `"Smith, John Paul"` would match.

- The result of finding groups, and each group in it, may be nil, as in the [Nil concept][concept-nil], so check them with `is` before use.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[web-regex101]: https://regex101.com/
