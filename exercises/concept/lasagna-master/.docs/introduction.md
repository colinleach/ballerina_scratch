# Introduction

## Function Parameters

So far, each call has given one argument for each parameter of a function, in order.
Ballerina has three more ways to pass arguments.

### Default values

A parameter can have a default value, written after `=`.
A call can leave that argument out, and the default is used:

```ballerina
function greet(string name, string greeting = "Hello") returns string {
    return greeting + ", " + name + "!";
}

greet("Ana")       // => "Hello, Ana!"
greet("Ana", "Hi") // => "Hi, Ana!"
```

Parameters with defaults must come after the parameters without them.

### Named arguments

A call can give an argument by the name of its parameter, as `name = value`.
Named arguments can be in any order, but they must come after any positional ones:

```ballerina
greet(name = "Ana", greeting = "Hey") // => "Hey, Ana!"
greet("Ana", greeting = "Hey")        // => "Hey, Ana!"
```

A named argument makes a call clearer when the value alone does not say what it means: in `greet("Ana", greeting = "Hey")`, `"Hey"` is clearly the greeting, not a name.

### Rest parameters

A *rest parameter*, written with `...` after its type, takes any number of arguments, including none.
Inside the function, it is an array:

```ballerina
function sum(int... values) returns int {
    int total = 0;
    foreach int value in values {
        total += value;
    }
    return total;
}

sum()        // => 0
sum(1, 2, 3) // => 6
```

A function can have only one rest parameter, and it must be the last.

To pass the members of an array to a rest parameter, write `...` before the array.
Without the `...`, passing the array is a compile error:

```ballerina
int[] numbers = [4, 5];
sum(...numbers)    // => 9
sum(1, ...numbers) // => 10
```

### Parameters are final

A parameter cannot be assigned a new value inside its function: that is a compile error.
Declare a local variable instead.

An array passed to a function is still shared with the caller, as in the [Arrays concept][concept-arrays], so changing its members, or calling `push`, changes the caller's array too.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
