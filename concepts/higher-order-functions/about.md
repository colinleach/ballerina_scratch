# About

In Ballerina, functions are values.
A function can be stored in a variable, passed to another function as an argument, and returned from a function as its result.
A *higher-order function* is one that takes a function as an argument, or returns one.

The [Function values][ref-bbe-function-values] and [Function types][ref-bbe-function-types] examples give a short tour.

## Function types

A function's type is written like its signature, without the names:

```ballerina
function double(int x) returns int {
    return x * 2;
}

function (int) returns int f = double;
f(5) // => 10
```

`function (int) returns int` is the type of every function that takes one `int` and returns an `int`.
A function that returns nothing has a type with no `returns`, such as `function (int)`.

Naming a function without calling it, as `double` without parentheses, gives the function itself as a value.
A variable of a function type is called with parentheses, like any function.

The type must fit: a function that takes a `float` cannot be used where a `function (int) returns int` is wanted, and the compiler reports `incompatible types`.

## Passing functions as arguments

A parameter can have a function type, so a function can take another function and call it:

```ballerina
function applyTwice(function (int) returns int f, int x) returns int {
    return f(f(x));
}

applyTwice(double, 3) // => 12
```

## Anonymous functions

A function can be written where it is needed, without a name, as an *anonymous function*:

```ballerina
function (int) returns int triple = function(int x) returns int {
    return x * 3;
};

triple(4) // => 12
```

When the body is a single expression, `=>` can replace the braces and the `return`:

```ballerina
function (int) returns int square = function(int x) returns int => x * x;
```

A named function can use `=>` in the same way: `function isEven(int x) returns boolean => x % 2 == 0;`.

## Arrow functions

Where the compiler already knows the function type that is wanted, an *arrow function* is shorter still.
It gives only the parameter names, then `=>` and an expression:

```ballerina
function (int) returns boolean isBig = x => x > 10;
isBig(11) // => true
```

With two or more parameters, they go in parentheses: `(a, b) => a + b`.

An arrow function's body must be a single expression.
And the compiler must be able to work out its types from where it is used: `var g = x => x * 2;` is a compile error, `cannot infer types of the arrow expression with unknown invokable type`.

The [Anonymous function][ref-bbe-anonymous-function] example shows both kinds, and the [language specification][ref-spec-anonymous-function] has the details.

## Closures

An anonymous function can use the variables around it.
Such a function is a *closure*: it keeps access to those variables, even after the function that declared them has returned:

```ballerina
function makeAdder(int n) returns function (int) returns int {
    return x => x + n;
}

function (int) returns int addFive = makeAdder(5);
addFive(1) // => 6
```

A closure sees the variable itself, not a copy of its value at the time the closure was made, so it sees later changes, and can make changes of its own:

```ballerina
int n = 1;
function () returns int getN = () => n;
n = 2;
getN() // => 2
```

This works as in JavaScript.
Python closures see later changes too, but need `nonlocal` to change the variable.
The [Function closure][ref-bbe-function-closure] example has more.

## Array functions

The `array` module of the language library has several functions that take a function, and apply it to each member of an array.
They are called as methods, like the other array functions of the [Arrays concept][concept-arrays], and none of them change the array they are called on.

### `map`

`map` calls a function on each member, and returns a new array of the results:

```ballerina
int[] numbers = [1, 2, 3, 4];

numbers.map(x => x * 10) // => [10, 20, 30, 40]
numbers.map(double)      // => [2, 4, 6, 8]
```

The result can have a different type from the array: `numbers.map(x => x > 2)` is the `boolean[]` `[false, false, true, true]`.

### `filter`

`filter` calls a function that returns a `boolean` on each member, and returns a new array of the members for which it returned `true`, in their original order:

```ballerina
numbers.filter(x => x % 2 == 0) // => [2, 4]
numbers.filter(x => x > 10)     // => []
```

### `reduce`

`reduce` combines the members into one value.
It takes a function of two parameters, and a starting value.
It calls the function with the starting value and the first member, then with that result and the second member, and so on, and returns the last result:

```ballerina
numbers.reduce(function(int total, int x) returns int => total + x, 0) // => 10
```

The first parameter is the value built up so far, sometimes called the *accumulator*, and the second is the member.
Many languages call this a *fold*.

The compiler cannot work out the types of an arrow function passed to `reduce`, so `numbers.reduce((a, b) => a + b, 0)` is a compile error.
Write an anonymous function with its types, as above, or pass a named function.

The result can have a different type from the members:

```ballerina
numbers.reduce(function(boolean seen, int x) returns boolean => seen || x == 3, false) // => true
```

On an empty array, `reduce` returns the starting value.

### `some` and `every`

`some` returns `true` if the function returns `true` for at least one member, and `every` returns `true` if it does for all of them:

```ballerina
numbers.some(x => x > 3)  // => true
numbers.every(x => x > 0) // => true
numbers.every(x => x > 1) // => false
```

They stop as soon as the answer is known.
On an empty array, `some` returns `false` and `every` returns `true`, since no member breaks the rule.

### `forEach`

`forEach` calls a function on each member, and returns nothing.
It is useful only for the function's effects, such as changing a variable that it closes over:

```ballerina
int total = 0;
numbers.forEach(function(int x) {
    total += x;
});
total // => 10
```

A `foreach` loop, from the [Loops concept][concept-loops], usually does the same job more clearly.

### Chaining

Each of these functions returns a value, so calls can be chained:

```ballerina
numbers.filter(x => x % 2 == 0).map(x => x * x) // => [4, 16]
```

They also work on arrays of arrays, with one function inside another:

```ballerina
int[][] grid = [[1, 2], [3, 4]];
grid.map(row => row.map(x => x * 2)) // => [[2, 4], [6, 8]]
```

## When to use them

`map`, `filter` and `reduce` often replace a loop that builds a new array or a total, and say more plainly what the loop is for.
A loop is still clearer when it needs to stop early, to keep track of several values, or to work on positions rather than members.

Ballerina also has *query expressions*, which the [Query Expressions concept][concept-query-expressions] covers, and which often do the same job as a chain of `map` and `filter`.
The `sort` function, which can take a function to sort by, is in the [Sorting concept][concept-sorting].

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-query-expressions]: https://exercism.org/tracks/ballerina/concepts/query-expressions
[concept-sorting]: https://exercism.org/tracks/ballerina/concepts/sorting
[ref-bbe-anonymous-function]: https://ballerina.io/learn/by-example/anonymous-function/
[ref-bbe-function-closure]: https://ballerina.io/learn/by-example/function-closure/
[ref-bbe-function-types]: https://ballerina.io/learn/by-example/function-types/
[ref-bbe-function-values]: https://ballerina.io/learn/by-example/function-values/
[ref-spec-anonymous-function]: https://ballerina.io/spec/lang/2024R1/#section_6.18
