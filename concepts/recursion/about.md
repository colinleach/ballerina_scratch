# About

A [*recursive*][wiki-recursion] function is one that calls itself.
Some problems are defined in terms of a smaller version of themselves, such as the factorial of a number or the sum of a list, and recursion lets the code follow the definition.

Ballerina needs nothing special for recursion: any function can call itself.

## Base cases and recursive cases

Every recursive function needs:

- a *base case*, which returns an answer directly, without calling the function again;
- a *recursive case*, which calls the function again on a smaller problem, one step closer to the base case.

The sum of the integers from 1 to `n` is `0` when `n` is `0`, and otherwise `n` plus the sum from 1 to `n - 1`:

```ballerina
function sumTo(int n) returns int {
    if n == 0 {
        return 0; // base case
    }
    return n + sumTo(n - 1); // recursive case
}

sumTo(4) // => 10
```

`sumTo(4)` unfolds like this.
These lines are not code: they show the steps of the calculation.

```text
sumTo(4)
4 + sumTo(3)
4 + (3 + sumTo(2))
4 + (3 + (2 + sumTo(1)))
4 + (3 + (2 + (1 + sumTo(0))))
4 + (3 + (2 + (1 + 0)))
10
```

Each call waits for the one it made to return, then finishes its own addition.

## Reaching the base case

Each recursive call must get closer to a base case, or the function never stops calling itself.
`sumTo(-1)` calls `sumTo(-2)`, then `sumTo(-3)`, and so on, and never reaches 0.

Check the input that would miss the base case, either by making the base case cover it, as `n <= 0` would, or by returning an error for it, as in the [Errors concept][concept-errors].

## The call stack

Each call that has not yet returned keeps its parameters and local variables on the *call stack*, until it returns.
Recursion that goes too deep fills the stack, and the program panics with a `StackOverflow` error, which ends it unless the call is wrapped in `trap`, from the [Errors concept][concept-errors].

In Ballerina 2201.13, a function that calls itself a few thousand times deep is safe, but ten thousand may not be: the limit depends on how much each call stores.
So use recursion where the depth is small, such as the depth of a tree, or the number of digits in a number, and a loop, from the [Loops concept][concept-loops], where it could be large, such as the length of a long list.

## Tail calls

A call is a *tail call* if it is the last thing a function does, so that its result is returned as it is.
`return n + sumTo(n - 1);` is not a tail call, since the addition happens after the call returns.

Some languages, such as Scheme, reuse the stack space of a function for its tail call, so that recursion through tail calls never fills the stack.
Ballerina does not, and neither do Java, Python, or JavaScript in most browsers: every call takes stack space, tail call or not.
Writing a function with tail calls, with an extra parameter that carries the result so far, is still a common pattern:

```ballerina
function sumToFrom(int n, int total) returns int {
    if n == 0 {
        return total;
    }
    return sumToFrom(n - 1, total + n); // a tail call
}

sumToFrom(4, 0) // => 10
```

## Recursion and overflow

Values that grow quickly, such as factorials, overflow an `int`, from the [Numbers concept][concept-numbers], long before the stack overflows.
`int` holds values up to 9,223,372,036,854,775,807, so 20! fits but 21! does not, and the multiplication panics with a `NumberOverflow` error.
A `float` reaches much larger values, but loses precision.

## More than one recursive call

A function can call itself more than once.
The Fibonacci numbers are each the sum of the two before:

```ballerina
function fibonacci(int n) returns int {
    if n < 2 {
        return n;
    }
    return fibonacci(n - 1) + fibonacci(n - 2);
}

fibonacci(10) // => 55
```

This is a direct translation of the definition, but it does a great deal of repeated work: `fibonacci(40)` makes hundreds of millions of calls.
A loop, or a recursive function that carries the last two numbers as parameters, does the same with 40 steps.

## Mutual recursion

Two functions can call each other.
Functions in Ballerina can be declared in any order, so neither needs to come first.
These use the conditional expression, `? :`, from the [Conditionals concept][concept-conditionals]:

```ballerina
function isEven(int n) returns boolean {
    return n == 0 ? true : isOdd(n - 1);
}

function isOdd(int n) returns boolean {
    return n == 0 ? false : isEven(n - 1);
}

isEven(10) // => true
```

## Recursion on data

Recursion suits data that contains smaller data of the same shape, such as a string and its substrings, or an array, from the [Arrays concept][concept-arrays], and its slices:

```ballerina
function reverse(string s) returns string {
    if s.length() == 0 {
        return "";
    }
    return reverse(s.substring(1)) + s.substring(0, 1);
}

reverse("stressed") // => "desserts"
```

Each call makes a new, shorter string, so this is slower than a loop for long strings; recursion pays off most for data shaped like a tree, such as nested JSON, from the [JSON concept][concept-json].

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-json]: https://exercism.org/tracks/ballerina/concepts/json
[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[wiki-recursion]: https://en.wikipedia.org/wiki/Recursion_(computer_science)
