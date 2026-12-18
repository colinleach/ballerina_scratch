# Instructions

In this exercise, you will write some utility functions to help a developer clean up identifier names.

In the 6 tasks, you will build up two functions: `transform`, which converts a single character, and `clean`, which converts a whole string.

A valid identifier is made of zero or more letters, underscores, hyphens, question marks and emoji.

## 1. Replace any hyphens with underscores

Implement the `transform` function, which takes a character, a `string:Char`, and returns a `string`.
It replaces a hyphen, `-`, with an underscore, `_`.
Any other character is returned as it is.

```ballerina
transform("-") // => "_"
transform("a") // => "a"
```

## 2. Remove all whitespace

Change `transform` to remove whitespace: a space, a tab (`"\t"`) or a new line (`"\n"`) becomes the empty string.

```ballerina
transform(" ") // => ""
```

## 3. Convert camelCase to kebab-case

Change `transform` to convert a capital letter to a hyphen followed by the same letter in lowercase.
The capital letters are the ASCII letters `A` to `Z`, with code points 65 to 90, and the Greek capitals `Α` to `Ω`, with code points 913 to 937.
In both alphabets, each lowercase letter's code point is 32 more than its capital's.

```ballerina
transform("D") // => "-d"
transform("Γ") // => "-γ"
```

## 4. Omit characters that are digits

Change `transform` to remove the digits `0` to `9`.

```ballerina
transform("7") // => ""
```

## 5. Replace Greek lowercase letters with question marks

Change `transform` to replace any Greek lowercase letter, `α` to `ω`, with a question mark.
Their code points are 945 to 969.

```ballerina
transform("β") // => "?"
```

The lowercase letter that task 3 makes from a Greek capital is not replaced: `transform("Γ")` is still `"-γ"`.

## 6. Combine these operations to operate on a string

Implement the `clean` function, which takes an identifier, a `string`, and returns it with `transform` applied to each of its characters.
An empty identifier gives an empty string.

```ballerina
clean("  a2b Cd-ω😀  ") // => "ab-cd_?😀"
```
