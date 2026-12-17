# Introduction

## Basics

Ballerina is a statically typed, compiled programming language, designed for writing programs that work with network services and data.
Its syntax will look familiar if you know C, Java or JavaScript: statements end with a semicolon, and blocks of code go between braces.

On this track, each solution is a small library: a file of functions and constants, which the tests call.

### Functions

Here is a function that finds the distance around a square, given the length of one side:

```ballerina
public function perimeter(int length) returns int {
    return 4 * length;
}
```

- `public` lets code outside your solution's *module*, the unit that Ballerina compiles your file into, call the function.
  On this track, the functions in your solution are `public`.
- `perimeter` is the function's name, and `length` is its only parameter.
- Each parameter has a type, written before its name.
  `int` is the type of whole numbers, such as `42` and `-7`.
- `returns int` gives the type of the result.
- `return` ends the function and gives its result.

To call a function, write its name with the arguments in parentheses:

```ballerina
perimeter(3) // => 12
```

`//` starts a comment, which runs to the end of the line.
In this syllabus, `// =>` in a code example shows the value of an expression.

A function with several parameters separates them with commas, and functions can call each other:

```ballerina
public function frameLength(int length, int gap) returns int {
    int outerLength = length + 2 * gap;
    return perimeter(outerLength);
}
```

```ballerina
frameLength(3, 1) // => 20
```

### Variables

A variable is declared with its type, and usually given a value at the same time:

```ballerina
int outerLength = length + 2 * gap;
```

You can then assign a new value to a variable, but its type never changes:

```ballerina
outerLength = outerLength + 1;
```

A function's parameters are different: assigning a new value to one is a compile error.
Declare a variable instead.

### Constants

A constant is declared with `const`, outside any function, and its value can never change:

```ballerina
const int SIDES = 4;

public function perimeter(int length) returns int {
    return SIDES * length;
}
```

By convention, constants have names in capital letters, with words separated by underscores.

### Arithmetic

`+`, `-` and `*` add, subtract and multiply, and parentheses group as you would expect:

```ballerina
2 + 3 * 4   // => 14
(2 + 3) * 4 // => 20
```

### Names

Names of functions, parameters and variables are written in camelCase: words joined together, with each word after the first starting with a capital letter, such as `frameLength`.

### Placeholders in the exercises

The exercise files already declare each function you need, with a placeholder like this one in place of its body:

```ballerina
panic error("Please implement the 'perimeter' function");
```

The text in double quotes is a *string*, which here is the error's message.
This line stops the function with an error, so that its tests fail.
Replace it with your own code.
