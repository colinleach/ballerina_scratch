# Hints

## General

- A `string:Char` is a string of exactly one character, so it can be compared with `==` like any other string.
- `toCodePointInt` gives the code point of a character, as an `int`.
- The [Strings][ref-bbe-strings] example shows a `foreach` loop over a string.

## 1. Replace any hyphens with underscores

- Compare the character with `"-"`.

## 2. Remove all whitespace

- An escape such as `"\t"` is a single character, as in the [Strings concept][concept-strings].

## 3. Convert camelCase to kebab-case

- Test whether the character's code point is in one of the two ranges.
- `string:fromCodePointInt` turns a code point back into a character.
  It can return an error value, so put `checkpanic` in front of the call, as in the introduction.
- Join the hyphen and the lowercase letter with `+`.

## 4. Omit characters that are digits

- The digits have consecutive code points too: `"0".toCodePointInt()` is 48.

## 5. Replace Greek lowercase letters with question marks

- Test this range on the character `transform` was given, not on the lowercase letter made in task 3.

## 6. Combine these operations to operate on a string

- `foreach` goes through a string one character at a time.
- Build the result by joining what `transform` returns for each character, as with `+=` in the [Loops concept][concept-loops].

[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[ref-bbe-strings]: https://ballerina.io/learn/by-example/strings/
