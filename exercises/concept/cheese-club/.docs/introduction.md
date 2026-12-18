# Introduction

## Higher-Order Functions

In Ballerina, functions are values.
A function can be stored in a variable, passed to another function, and returned from one.
A *higher-order function* is a function that takes a function as an argument, or returns one.

### Function types

A function's type is written like its signature, without the names:

```ballerina
function double(int x) returns int {
    return x * 2;
}

function (int) returns int f = double;
f(5) // => 10
```

Naming a function without calling it, as `double` without parentheses, gives the function itself as a value.
A parameter can have a function type too, so that a function can call the function it is given:

```ballerina
function applyTwice(function (int) returns int f, int x) returns int {
    return f(f(x));
}

applyTwice(double, 3) // => 12
```

### Anonymous and arrow functions

A function can be written where it is needed, without a name:

```ballerina
function (int) returns int triple = function(int x) returns int {
    return x * 3;
};
```

When the body is a single expression, `=>` can replace the braces and the `return`: `function(int x) returns int => x * 3`.

Where the compiler already knows the type of function that is wanted, an *arrow function* gives only the parameter names, then `=>` and an expression:

```ballerina
function (int) returns boolean isBig = x => x > 10;
isBig(11) // => true
```

A function written inside another can use the variables around it.
It is then called a *closure*:

```ballerina
int threshold = 3;
function (int) returns boolean overThreshold = x => x > threshold;
overThreshold(4) // => true
```

### Array functions

These functions of the `array` module each take a function, and apply it to the members of an array.
None of them change the array they are called on.

`map` returns a new array of the function's results, and `filter` returns a new array of the members for which the function returns `true`:

```ballerina
int[] numbers = [1, 2, 3, 4];
numbers.map(x => x * 10)        // => [10, 20, 30, 40]
numbers.map(double)             // => [2, 4, 6, 8]
numbers.filter(x => x % 2 == 0) // => [2, 4]
```

`every` returns `true` if the function returns `true` for every member, and `some` if it does for at least one:

```ballerina
numbers.every(x => x > 0) // => true
numbers.some(x => x > 3)  // => true
```

`reduce` combines the members into one value, starting from a value that it is given.
Its function takes the value built up so far and the next member.
The compiler cannot work out the types of an arrow function here, so write them out:

```ballerina
numbers.reduce(function(int total, int x) returns int => total + x, 0) // => 10
```

`forEach` calls the function on each member, and returns nothing, so it is useful only when the function changes something, such as a variable that it closes over:

```ballerina
int total = 0;
numbers.forEach(function(int x) {
    total += x;
});
total // => 10
```
