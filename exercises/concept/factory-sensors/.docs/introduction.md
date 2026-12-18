# Introduction

## Errors

Ballerina has no exceptions.
A function that can fail returns an *error value* as its result, and the caller deals with it.

### Error values

`error("message")` creates an error, and `message()` gives its message back:

```ballerina
error e = error("sensor is broken");
e.message() // => "sensor is broken"
```

### Returning errors

A function that can fail has a union return type that includes `error`, from the [Union Types concept][concept-union-types]:

```ballerina
function percentage(int part, int whole) returns int|error {
    if whole == 0 {
        return error("whole cannot be zero");
    }
    return part * 100 / whole;
}
```

A function that returns nothing when it succeeds has the return type `error?`, which is `error|()`.
Falling off the end of such a function, or `return;`, returns nil, meaning "no error":

```ballerina
function checkLevel(int level) returns error? {
    if level > 70 {
        return error("level too high: " + level.toString());
    }
}
```

### Handling errors

The caller cannot use the result until it knows that it is not an error.
`is error` tests for an error, and narrows the type, as for any union:

```ballerina
int|error p = percentage(1, 4);
if p is error {
    // here, p is an error
} else {
    // here, p is an int
}
```

The compiler does not let an error be ignored: discarding an `int|error` with `_ = ...` is a compile error.
A call to a function that returns `error?` cannot be a statement on its own either: test its result, directly or after assigning it to a variable.

```ballerina
error? result = checkLevel(80);
if result is error {
    // here, result is an error
}
```

#### `check`

Often, a function that receives an error simply wants to return it to its own caller.
`check` does this: if the expression is an error, the function returns it at once; otherwise, `check` gives the value with the error removed from its type:

```ballerina
function readLevel(string text) returns int|error {
    int level = check int:fromString(text); // returns the error if text is not a number
    check checkLevel(level);                // returns the error if the level is too high
    return level;
}
```

`check` can be used only in a function whose return type includes `error`.

### Error types and details

An error can carry *details*, named values given after the message.
`detail()` gives them back as a record:

```ballerina
error e = error("overheating detected", temperature = 540);
e.detail() // => {temperature: 540}
```

A `type` definition can name a kind of error.
`distinct` makes it a new type, which `is` can tell apart from every other error, and a record type in angle brackets gives the types of its details:

```ballerina
public type SensorBrokenError distinct error;

public type OverheatingError distinct error<record {| int temperature; |}>;
```

`error` followed by the type name creates an error of that type:

```ballerina
error e = error OverheatingError("overheating detected", temperature = 540);
e is OverheatingError  // => true
e is SensorBrokenError // => false
```

After `e is OverheatingError` narrows its type, `detail()` gives a record with the temperature field:

```ballerina
if e is OverheatingError {
    int temperature = e.detail().temperature; // => 540
}
```


### Panics

Some failures are bugs rather than expected outcomes, such as dividing by zero.
These *panic*, stopping the program, instead of returning an error.
Return an error for anything the caller should expect to deal with; `panic` is for situations that should never happen.

[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
