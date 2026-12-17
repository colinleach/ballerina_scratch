# About

A *union type* describes values that may be of any of several types.
It is written with `|` between the types, as in `int|string`, and a value belongs to it if it belongs to any one of them.
The [Unions][ref-bbe-unions] example gives a short tour.

```ballerina
int|string id = 204;
id = "temp-17"; // also allowed
```

Union types are found in TypeScript, Python's type hints, and the sum types of Rust and Haskell, though Ballerina's are closest to TypeScript's.
Java and Go have nothing quite like them: they use interfaces or classes in their place.

## Optional types are unions

`T?`, from the [Nil concept][concept-nil], is short for `T|()`.
Everything below about unions applies to optional types too.

## Using a value of a union type

The compiler allows only what is valid for every member of the union:

```ballerina
int|string x = 5;
x + 1      // compile error: operator '+' not defined for '(int|string)' and 'int'
x.length() // compile error: undefined function 'length' in type '(int|string)'
x.toString() // => "5", since every value has toString()
```

### The `is` test and narrowing

`x is T` tests whether the value of `x` belongs to type `T`, and `x !is T` is its opposite.
After the test, the compiler *narrows* the type of `x`: in the branch where the test is `true`, `x` has the type `T`, and where it is `false`, it has the rest of the union:

```ballerina
function describe(int|string|boolean x) returns string {
    if x is int {
        return "the number " + x.toString();       // x is an int
    } else if x is string {
        return "the text " + x;                     // x is a string
    } else {
        return x ? "yes" : "no";                    // x is a boolean
    }
}
```

The type after `is` can itself be a union, such as `x is int|string`.
As with nil, narrowing works for local variables and parameters, and lasts until the variable is assigned again.
It works in the conditions of `if`, `while` and the conditional expression `? :`.

### Converting to one type

To turn a union into one type, test each member and convert it:

```ballerina
function toFloat(int|float amount) returns float {
    return amount is int ? <float>amount : amount;
}
```

For numbers there is a shortcut: a cast converts whichever numeric type the value has, so `<float>amount` works on an `int|float` directly, and gives the same result.

## Naming a union

A `type` definition gives a union a name, which makes signatures shorter and clearer:

```ballerina
public type Id int|string;

function lookup(Id id) returns string {
    // ...
}
```

### Singleton types

A value written in the code, such as `"on"` or `3`, can be used as a type with only that value, a *singleton type*.
A union of singleton types lists the values allowed:

```ballerina
public type Switch "on"|"off";
public type Die 1|2|3|4|5|6;

Switch s = "on";
s = "dim"; // compile error: incompatible types: expected 'Switch', found 'string'
```

A `Switch` is still a `string`, so string functions work on it.
The [Singleton types][ref-bbe-singleton] example shows more, and the [Enums concept][concept-enums] shows a shorter way to declare a set of named string constants.

## `any` and `anydata`

Two built-in types include many others:

- `anydata` includes all *plain data*: nil, booleans, numbers, strings, and arrays, maps, records and tables whose members are also plain data.
  Plain data can be compared with `==`, copied with `clone()`, and converted to and from JSON.
- `any` includes every value except errors, including functions and objects, which are not plain data.

A function that takes `anydata` or `any` can be given values of many types, and uses `is` to find out what it has.
The [Anydata type][ref-bbe-anydata] and [Any type][ref-bbe-any] examples show both.
`test:assertEquals`, in the test files of this track, takes `anydata` arguments, so that it can compare any two plain values.

## Structural typing

Ballerina's types are *structural*: a value belongs to a type if it has the right shape, whatever type it was declared with.
Two record types with the same fields describe the same values:

```ballerina
public type NumberBox record {|
    int|float number;
|};

public type Parcel record {|
    int|float number;
|};

NumberBox box = {number: 3};
Parcel p = box;    // allowed: same shape
p is NumberBox     // => true
```

This is unlike Java, where two classes with the same fields are still different types, and like TypeScript.
The [Structural typing][ref-bbe-structural] example shows more.

There is one subtlety: a mutable value, such as an array, map or record, has an *inherent type*, the type it was created with, and `is` tests that.
A map created as `map<int> m = {number: 3};` could have other keys added later, so `m is NumberBox` is `false`, even though `m` happens to have the right field now.

## Unions in library functions

Many library functions return a union, to say that the result may be one of several kinds of value:

- `indexOf` returns `int?`, which is `int|()`.
- `int:fromString` returns `int|error`: the integer, or an *error value* if the string does not hold a number.

```ballerina
int|error n = int:fromString("42");
if n is int {
    // use n as an int
}
```

The [Errors concept][concept-errors] explains error values, and better ways to handle them than `is`.

[concept-enums]: https://exercism.org/tracks/ballerina/concepts/enums
[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-nil]: https://exercism.org/tracks/ballerina/concepts/nil
[ref-bbe-any]: https://ballerina.io/learn/by-example/any-type/
[ref-bbe-anydata]: https://ballerina.io/learn/by-example/anydata-type/
[ref-bbe-singleton]: https://ballerina.io/learn/by-example/singleton-types/
[ref-bbe-structural]: https://ballerina.io/learn/by-example/structural-typing/
[ref-bbe-unions]: https://ballerina.io/learn/by-example/unions/
