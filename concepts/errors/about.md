# About

Ballerina has no exceptions, and no `try` and `catch`.
Instead, as in Go and Rust, a function that can fail says so in its return type, and returns an *error value* when it fails.
The caller must deal with the error before it can use the result, and the compiler checks that it does.
The [Error handling][ref-bbe-error-handling] example gives a short tour.

## Error values

`error` is a type of its own, separate from every other type: an error is never an `int`, a `string` or a record, and even `any` excludes it.

`error("message")` creates an error, and `message()` gives back its message:

```ballerina
error e = error("sensor is broken");
e.message() // => "sensor is broken"
```

`io:println` prints an error as `error("sensor is broken")`.

An error value is immutable.

### Details

An error can carry *details*: named values, given after the message.
`detail()` gives them as a record:

```ballerina
error e = error("overheating detected", temperature = 540, sensor = "B3");
e.detail()                // => {temperature: 540, sensor: "B3"}
e.detail()["temperature"] // => 540
```

The [Error detail][ref-bbe-error-detail] example shows more.

### Cause

An error can also have a *cause*, another error given after the message, which says what led to it:

```ballerina
int|error n = int:fromString("x");
if n is error {
    return error("could not read the humidity", n);
}
```

`cause()` gives the cause, or nil if there is none, as the [Error cause][ref-bbe-error-cause] example shows.

### Errors from the library

Library functions return errors of their own.
Their message is usually the name of the kind of error, and the readable explanation is in their details:

```ballerina
int|error n = int:fromString("x");
// n is error("{ballerina/lang.int}NumberParsingError", message = "'string' value 'x' cannot be converted to 'int'")
```

## Returning errors

A function that can fail includes `error` in its return type, a union from the [Union Types concept][concept-union-types]:

```ballerina
function percentage(int part, int whole) returns int|error {
    if whole == 0 {
        return error("whole cannot be zero");
    }
    return part * 100 / whole;
}
```

A function that returns no value when it succeeds has the return type `error?`.
It returns nil, meaning success, when it reaches its end or a plain `return;`:

```ballerina
function checkHumidity(int humidity) returns error? {
    if humidity > 70 {
        return error("humidity level too high: " + humidity.toString() + "%");
    }
}
```

## Handling errors

### Testing with `is`

`is error` tests whether a value is an error, and narrows its type in each branch:

```ballerina
int|error p = percentage(1, 0);
if p is error {
    io:println("failed: ", p.message());
} else {
    io:println("result: ", p);
}
```

The compiler insists that errors are handled.
An `int|error` cannot be used as an `int`, and `_ = p;` is a compile error, `incompatible types: expected 'any', found '(int|error)'`, since `_` discards only values that cannot be errors.
A call whose result is `error?` cannot be a statement on its own, either: its result must be checked, or assigned.

### `check`

Passing an error up to the caller is so common that it has its own operator.
`check e` evaluates `e`; if the result is an error, the function returns it at once, and otherwise `check` gives the value, with `error` removed from its type:

```ballerina
function readHumidity(string text) returns int|error {
    int humidity = check int:fromString(text);
    check checkHumidity(humidity);
    return humidity;
}
```

This does what Go's `if err != nil { return err }` does, and is much like Rust's `?` operator.
The [Check expression][ref-bbe-check] example shows more.

`check` can be used only in a function whose return type includes the error, or the compiler reports `invalid usage of the 'check' expression operator`.

A `main` function can return `error?`.
If it returns an error, the program stops, and prints the error.

## Error types

A `type` definition can name a kind of error.

### Distinct error types

Because Ballerina's types are structural, two error types defined in the same way would describe the same values.
`distinct` makes each definition a new type, so that `is` can tell errors of different kinds apart:

```ballerina
public type SensorBrokenError distinct error;
public type OverheatingError distinct error;
```

To create an error of a named type, write the type's name after `error`:

```ballerina
error e = error SensorBrokenError("sensor is broken");
e is SensorBrokenError // => true
e is OverheatingError  // => false
```

A plain `error("...")` belongs to no distinct type.

### Typed details

A record type in angle brackets gives the types of an error's details:

```ballerina
public type OverheatingDetail record {|
    int temperature;
|};

public type OverheatingError distinct error<OverheatingDetail>;

error e = error OverheatingError("overheating detected", temperature = 540);
if e is OverheatingError {
    e.detail().temperature // => 540
}
```

The compiler checks the details when the error is created: a missing or misspelt detail is a compile error.

The [Error subtyping][ref-bbe-error-subtyping] example shows how error types can also be combined in unions, and include one another.

## Panics

Some failures are bugs, not outcomes that the caller should plan for: dividing an integer by zero, an index out of range, or an integer overflow.
These *panic*: the program stops, printing the error, unless something traps it.

`panic` raises a panic of your own:

```ballerina
if speed < 0 {
    panic error("speed cannot be negative");
}
```

`trap` turns a panic in an expression back into an error value:

```ballerina
int|error result = trap divide(1, 0);
// result is error("{ballerina}DivisionByZero", message = " / by zero")
```

`checkpanic` is the opposite of `trap`: it panics if the value is an error, and otherwise gives the value.
It suits a value that cannot be an error unless something is badly wrong:

```ballerina
int n = checkpanic int:fromString("7"); // => 7
```

The [Panics][ref-bbe-panics] and [Trap expression][ref-bbe-trap] examples show both.

### Errors or panics?

Return an error for anything a caller could reasonably expect and handle: bad input, a missing file, a failed network call.
Panic only for a situation that should be impossible, where carrying on would be wrong.
Unlike exceptions in Java or Python, panics are not a way to report ordinary failures, and code rarely traps them.

The stubs of this track's exercises panic with `panic error("Please implement ...")`, since a missing solution is not something a test should handle.
`test:assertEquals` and the other assertions also panic when a check fails, which the test framework traps, to report the test as failed.

[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
[ref-bbe-check]: https://ballerina.io/learn/by-example/check-expression/
[ref-bbe-error-cause]: https://ballerina.io/learn/by-example/error-cause/
[ref-bbe-error-detail]: https://ballerina.io/learn/by-example/error-detail/
[ref-bbe-error-handling]: https://ballerina.io/learn/by-example/error-handling/
[ref-bbe-error-subtyping]: https://ballerina.io/learn/by-example/error-subtyping/
[ref-bbe-panics]: https://ballerina.io/learn/by-example/panics/
[ref-bbe-trap]: https://ballerina.io/learn/by-example/trap-expression/
