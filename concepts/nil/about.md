# About

*Nil* is a value that means "no value".
It is written `()`, and it is the only value of its type, also written `()`.
The [Nil][ref-bbe-nil] and [Unions][ref-bbe-unions] examples give a short tour.

Nil plays the part of `null` in Java and JavaScript, `None` in Python and `nil` in Go, but unlike `null` in Java, it is never allowed where the type does not say so.
A variable of type `string` always holds a string, so code that uses it never needs to check for nil.

## Optional types

Adding `?` to a type allows nil as well: `string?` holds either a string or nil, and `int?` an integer or nil.

```ballerina
int? id = 204;
id = ();       // allowed

int count = (); // compile error: incompatible types: expected 'int', found '()'
```

`T?` is short for the *union type* `T|()`, which the [Union Types concept][concept-union-types] explains in general.

An optional variable is not set to nil automatically: `string? s;` declares a variable with no value, and using it before it is assigned is a compile error, `variable 's' is not initialized`.

Arrays can have optional members, as in `int?[]`, an array whose members are integers or nil:

```ballerina
int?[] ids = [204, (), 210];
```

## Using an optional value

The compiler does not let a `string?` be used as a `string`, since it might be nil:

```ballerina
string? department = "Sales";
department.length()  // compile error: undefined function 'length' in type 'string?'
```

There are several ways to deal with this.

### Testing with `is` and `==`

`x is ()` is `true` if `x` is nil, and `x is string` is `true` if it holds a string.
`== ()` and `!= ()` do the same as `is ()` and `!is ()`.

After such a test, the compiler *narrows* the type of the variable: it knows which type it has in each branch of the `if`:

```ballerina
function badge(int? id, string name) returns string {
    if id is () {
        return name;
    }
    // here, id is an int
    return "[" + id.toString() + "] - " + name;
}
```

Narrowing also works after a `return`, as above: once the nil case has returned, the rest of the function knows that `id` is an `int`.
Narrowing works only for local variables and parameters, not for variables declared at the top level of a module, and it lasts only until the variable is assigned again.

In a `foreach` loop over an array of optional values, test each member in the same way:

```ballerina
int total = 0;
foreach int? id in ids {
    if id is int {
        total += id;
    }
}
total // => 414
```

A `match` statement, as in the [Match concept][concept-match], can also test for nil with the pattern `()`.

### The Elvis operator `?:`

`a ?: b` gives `a` if it is not nil, and otherwise `b`.
Its type is the type of `a` without nil:

```ballerina
string? department = ();
string label = department ?: "OWNER"; // => "OWNER"
```

`b` is evaluated only when `a` is nil.
The [Elvis operator][wiki-elvis] takes its name from its resemblance to Elvis Presley's quiff, and is also found in Kotlin and Groovy; C# and JavaScript have `??`, the [null coalescing operator][wiki-null-coalescing].

### Nil lifting

Arithmetic and comparison operators accept optional operands.
With `+`, `-`, `*`, `/` and `%`, the result is nil if either operand is nil, so its type is optional too:

```ballerina
int? x = 4;
int? y = ();
x + 1 // => 5, of type int?
y + 1 // => ()
```

This is called *nil lifting*.
It avoids a test, but the result still has an optional type, and still has to be checked before use as an `int`.

## Equality

`==` compares an optional value with any value of its type, or with nil:

```ballerina
int? x = 4;
x == 4  // => true
x == () // => false
```

## Where nil comes from

### Functions that return nothing

A function with no `returns` clause returns nil, and `return;` with no value returns from it early.
Its return type is `()`, so such a function can be called where a value is expected, though the value is always nil.

### Library functions

Library functions return an optional type when they might have no result.
For example, `indexOf` returns `int?`, the position of a substring, or nil if it is not found:

```ballerina
int? pos = "banana".indexOf("n"); // => 2
if pos is int {
    // use pos as an int
}
"banana".indexOf("z")             // => ()
```

In the [Maps concept][concept-maps], looking up a key that may be absent gives an optional value in the same way.

## Printing nil

`io:println(())` prints an empty line, and `toString()` gives an empty string for nil.
Inside an array, nil is printed as `null`: `io:println(ids)` prints `[204,null,210]`.
`toBalString()` gives the form you would write in Ballerina code, `()`: `ids.toBalString()` is `"[204,(),210]"`.

[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-match]: https://exercism.org/tracks/ballerina/concepts/match
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
[ref-bbe-nil]: https://ballerina.io/learn/by-example/nil/
[ref-bbe-unions]: https://ballerina.io/learn/by-example/unions/
[wiki-elvis]: https://en.wikipedia.org/wiki/Elvis_operator
[wiki-null-coalescing]: https://en.wikipedia.org/wiki/Null_coalescing_operator
