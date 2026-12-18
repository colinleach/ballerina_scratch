# About

[Ballerina][wiki-ballerina] is a statically typed, compiled programming language, developed by WSO2.
It was announced in 2017, and version 1.0 was released in 2019; the current generation of the language, Ballerina Swan Lake, followed in 2022.
It is designed for integration: programs that call network services, provide them, and transform the data that passes between them.
So, alongside the familiar features of a general-purpose language, it has built-in types for JSON, XML and tables, a query syntax, and network services written directly in the language.

Its syntax will look familiar if you know C, Java or JavaScript, but its type system is closer to TypeScript's: types describe the *shape* of values, and a value can belong to many types.

Ballerina compiles to Java bytecode, and runs on the Java Virtual Machine.
This track uses Ballerina Swan Lake Update 13 (distribution 2201.13).

The official [Ballerina by Example][ref-bbe-hello-world] pages show each feature of the language in a short, runnable example.
The [language specification][ref-spec] is the precise reference, though it is hard reading for a beginner.

## Programs and modules

A Ballerina program is made of *modules*.
On this track, each exercise is a *package* with one module: your solution, plus the tests in its `tests` directory.

A module that is run as a program needs a function called `main`:

```ballerina
import ballerina/io;

public function main() {
    io:println("Hello, World!");
}
```

- `import ballerina/io;` makes the `io` module, from the standard library, available under the prefix `io`.
- `io:println` calls the `println` function of that module, which prints its arguments.
- `"Hello, World!"` is a string, which the [Strings concept][concept-strings] covers.

Your solutions on this track do not need a `main` function, since the tests call your functions directly.
To try out code of your own, put it in a file with a `main` function, and run it with `bal run example.bal`.
The [Programs and modules][ref-bbe-programs-and-modules] and [Main function][ref-bbe-main-function] examples show more.

## Functions

A [function][ref-bbe-functions] definition gives the function's name, its parameters with their types, and the type of its result:

```ballerina
public function frameLength(int length, int gap) returns int {
    int outerLength = length + 2 * gap;
    return 4 * outerLength;
}
```

```ballerina
frameLength(3, 1) // => 20
```

- `public` makes the function visible to other modules.
  Without it, the function can be used only inside its own module.
  The tests of an exercise are in the same module as the solution, so they would work either way.
  Even so, the solutions on this track mark their functions `public`.
- `return` ends the function, giving its result.
  Every path through a function with a `returns` type must end in a `return`; otherwise, for the types met so far, it is a compile error.
- A function with no result leaves out `returns`, and ends when its last statement has run.
  `main` is an example.
- A function's parameters cannot be assigned new values inside the function: they are *final*.
  Declare a variable instead.
- Functions defined in a module can call each other, in any order: a function can call one defined further down the file.

A function whose body is a single expression can also be written with `=>`:

```ballerina
public function perimeter(int length) returns int => 4 * length;
```

## Variables

A [variable][ref-bbe-variables-and-types] declaration gives its type and its name, and usually an initial value:

```ballerina
int count = 3;
count = count + 7; // count is now 10
```

A variable can be declared without a value, but the compiler reports an error if it might be used before it has been assigned one.

The type can be left to the compiler with `var`, which takes the type of the initial value:

```ballerina
var total = 7; // total is an int
```

The type of a variable never changes: assigning a value of another type is a compile error.

A variable declared `final` can be assigned only once:

```ballerina
final int maxCount = 100;
maxCount = 200; // compile error: cannot assign a value to final 'maxCount'

```

## Constants

A [constant][ref-bbe-const-and-final] is declared with `const`, at the top level of a module, outside any function.
Its value must be known when the program is compiled, and it can never change:

```ballerina
const int SIDES = 4;
```

The type can be left out, as in `const SIDES = 4;`.

Ballerina's own libraries name constants in capital letters, with words separated by underscores, such as `int:MAX_VALUE`, the largest `int`.

`const` and `final` differ: a `final` variable can be declared inside a function, and its value need not be known until the program runs.

## Integers and arithmetic

`int` is the type of whole numbers.
It holds 64-bit signed integers, so its values run from `int:MIN_VALUE`, which is -9,223,372,036,854,775,808, to `int:MAX_VALUE`, which is 9,223,372,036,854,775,807.
A result outside this range is an error, which the [Numbers concept][concept-numbers] describes.
Integer literals are written in decimal, such as `1000000`, or in hexadecimal, such as `0xFF`; there is no digit separator.

`+`, `-` and `*` add, subtract and multiply.
As in C, Java and Python, `*` is done before `+` and `-`, operators of the same precedence are done from left to right, and parentheses change the order:

```ballerina
2 + 3 * 4   // => 14
(2 + 3) * 4 // => 20
10 - 2 - 3  // => 5
```

Division, remainders, and numbers with a fractional part are covered by the [Numbers concept][concept-numbers].
The [Binary operators][ref-bbe-binary-operators] example lists every operator.

## Comments

Ballerina has only line comments: `//` starts a comment, which runs to the end of the line.
There is no `/* ... */` form.

Lines starting with `#` are [documentation][ref-bbe-documentation], written in Markdown, which tools use to produce API documentation:

```ballerina
# Returns the distance around a square.
#
# + length - the length of one side
# + return - the distance around the square
public function perimeter(int length) returns int {
    return 4 * length;
}
```

## Names

A name, or [identifier][ref-bbe-identifiers], starts with a letter or an underscore, followed by letters, digits and underscores.
A keyword, such as `from` or `type`, can be used as a name if it is written with a single quote in front, as in `'from`.

By convention:

- functions, parameters and variables are written in camelCase, such as `frameLength`;
- constants are written in capital letters, with words separated by underscores, such as `MAX_SPEED`;
- types, which the [Records concept][concept-records] introduces, are written in PascalCase, such as `TemperatureReading`.

## Layout

Statements end with a semicolon, and blocks go between braces.
The compiler ignores line breaks and indentation, but the [Ballerina coding conventions][ref-ballerina-coding-conventions] use four spaces for each level of indentation, and lines of at most 120 characters.
`bal format` lays out a file in this style.

## Compiler messages

When you run the tests, the compiler first checks your code.
An error, such as `ERROR [lasagna.bal:(4:1,4:1)] missing semicolon token`, gives the file, the line and column where the problem starts and ends, and a description.
If there is any error, no test runs.

The compiler also gives warnings, which do not stop the tests.
For example, `WARNING [lasagna.bal:(2:5,2:20)] unused variable 'unused'` means that a variable is never used.

[wiki-ballerina]: https://en.wikipedia.org/wiki/Ballerina_(programming_language)
[ref-spec]: https://ballerina.io/spec/lang/2024R1/
[ref-bbe-hello-world]: https://ballerina.io/learn/by-example/hello-world/
[ref-bbe-programs-and-modules]: https://ballerina.io/learn/by-example/programs-and-modules/
[ref-bbe-main-function]: https://ballerina.io/learn/by-example/main-function/
[ref-bbe-functions]: https://ballerina.io/learn/by-example/functions/
[ref-bbe-variables-and-types]: https://ballerina.io/learn/by-example/variables-and-types/
[ref-bbe-const-and-final]: https://ballerina.io/learn/by-example/const-and-final/
[ref-bbe-binary-operators]: https://ballerina.io/learn/by-example/binary-operators/
[ref-bbe-documentation]: https://ballerina.io/learn/by-example/documentation/
[ref-bbe-identifiers]: https://ballerina.io/learn/by-example/identifiers/
[ref-ballerina-coding-conventions]: https://ballerina.io/learn/style-guide/coding-conventions/
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
