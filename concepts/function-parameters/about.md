# About

A function's *parameters* are the names in its definition, and the *arguments* are the values a call gives them.
The [Basics concept][concept-basics] showed the simplest kind: each parameter has a type and a name, and each call gives one argument for each parameter, in order.
Ballerina also lets a parameter have a default value, lets a call name its arguments, and lets a function take any number of arguments.
The [Functions][ref-bbe-functions] example gives a short tour, and the [language specification][ref-spec-parameters] has the details.

## Parameters are final

Inside the function, a parameter cannot be assigned a new value, unlike in Java, JavaScript and Python:

```ballerina
function addOne(int n) returns int {
    n = n + 1; // compile error: cannot assign a value to function argument 'n'
    return n;
}
```

Declare a local variable instead, such as `int result = n + 1;`.

A parameter that holds an array still refers to the caller's array, as the [Arrays concept][concept-arrays] says: the array can be changed, with `push` or by assigning to a member, and the caller sees the change.
The parameter itself cannot be pointed at another array.

## Default values

A parameter can have a default value, written after `=`.
A call can then leave the argument out, and the default is used:

```ballerina
function greet(string name, string greeting = "Hello") returns string {
    return greeting + ", " + name + "!";
}

greet("Ana")       // => "Hello, Ana!"
greet("Ana", "Hi") // => "Hi, Ana!"
```

A parameter with a default is *defaultable*; the others are *required*.
Every required parameter must come before the defaultable ones: `function f(int a = 1, int b)` is a compile error, `required parameter after the defaultable parameter`.

A default is evaluated at each call that leaves its argument out, so it can be any expression, including one that uses the parameters before it:

```ballerina
function area(int width, int height = width) returns int {
    return width * height;
}

area(3)    // => 9, a square
area(3, 4) // => 12
```

It cannot use a parameter that comes after it.

Since the default is evaluated again at each call, a default such as `int[] values = []` gives a new empty array each time, unlike in Python, where a default list is made once and shared by every call.

Unlike Java and C#, Ballerina has no overloading: two functions cannot have the same name.
A defaultable parameter often does the job of an overload instead.

## Named arguments

A call can give an argument by the name of its parameter, as `name = value`, like a keyword argument in Python:

```ballerina
greet(name = "Ana", greeting = "Hey") // => "Hey, Ana!"
greet(greeting = "Yo", name = "Bo")   // => "Yo, Bo!"
```

Named arguments can come in any order, and they make a call easier to read when it has several arguments of the same type, or a `true` or `false` whose meaning is not obvious.

A call can mix the two kinds, but the positional arguments come first:

```ballerina
greet("Ana", greeting = "Hey")  // => "Hey, Ana!"
greet(greeting = "Hey", "Ana")
// compile error: positional argument not allowed after named arguments
```

Named arguments are most useful with several defaultable parameters, since they can skip some of them:

```ballerina
function describe(int a, int b = 2, int c = 3) returns string {
    return a.toString() + b.toString() + c.toString();
}

describe(1, c = 9) // => "129", with b left at its default
```

A misspelled name is a compile error, `undefined parameter`.
The names of a function's parameters are part of how it can be called, so renaming one can break the code that calls it.

## Rest parameters

A *rest parameter* takes any number of arguments, including none.
It is written with `...` after its type, and inside the function it is an array:

```ballerina
function sum(int... values) returns int {
    int total = 0;
    foreach int value in values {
        total += value;
    }
    return total;
}

sum()        // => 0
sum(4)       // => 4
sum(1, 2, 3) // => 6
```

Here `values` has the type `int[]`.

A function can have only one rest parameter, and it must come last, after any required and defaultable parameters:

```ballerina
function average(float first, float... others) returns float {
    float total = first;
    foreach float x in others {
        total += x;
    }
    return total / <float>(others.length() + 1);
}

average(1.0, 2.0, 3.0) // => 2.0
```

The rest arguments are always positional: a named argument for a rest parameter is a compile error.

Java writes a rest parameter the same way, as `int... values`, and calls it a *varargs* parameter; JavaScript writes `...values`, and Python `*values`.

## Passing an array as rest arguments

An array cannot be passed to a rest parameter as it is: `sum(numbers)`, with `numbers` an `int[]`, is a compile error, since `sum` wants `int` arguments, not an `int[]`.
Writing `...` before the array spreads its members out as separate arguments:

```ballerina
int[] numbers = [4, 5];
sum(...numbers)    // => 9
sum(1, ...numbers) // => 10
```

A tuple, from the [Tuples concept][concept-tuples], can be spread in the same way, and its members can go to different parameters, as long as the types fit:

```ballerina
function repeat(int times, string text) returns string {
    string result = "";
    foreach int i in 0 ..< times {
        result += text;
    }
    return result;
}

[int, string] args = [3, "ab"];
repeat(...args) // => "ababab"
```

This is the same as JavaScript's spread syntax, and Python's `*` in a call.

When an array is spread as the only rest argument, Ballerina 2201.13 passes the array itself, not a copy: a function that changes its rest parameter, with `push` or by assigning a member, changes the caller's array too.
Treat a rest parameter as read-only, and copy it with `slice` before changing it.

## Included record parameters

A function can also take a record, from the [Records concept][concept-records], whose fields can be given as named arguments.
This is an *included record parameter*, written with `*` before the record type:

```ballerina
type Options record {|
    int size = 1;
    string colour = "red";
|};

function draw(string shape, *Options options) returns string {
    return shape + " " + options.size.toString() + " " + options.colour;
}

draw("circle")                         // => "circle 1 red"
draw("circle", size = 3)               // => "circle 3 red"
draw("square", colour = "blue", size = 2) // => "square 2 blue"
```

It works like a group of defaultable parameters that the function receives as one record.
The [Included record parameters][ref-bbe-included-record-parameters] example has more.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-basics]: https://exercism.org/tracks/ballerina/concepts/basics
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
[concept-tuples]: https://exercism.org/tracks/ballerina/concepts/tuples
[ref-bbe-functions]: https://ballerina.io/learn/by-example/functions/
[ref-bbe-included-record-parameters]: https://ballerina.io/learn/by-example/included-record-parameters/
[ref-spec-parameters]: https://ballerina.io/spec/lang/2024R1/#section_7.3.1
