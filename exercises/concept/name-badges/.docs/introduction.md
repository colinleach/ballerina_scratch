# Introduction

## Nil

Ballerina has a special value, *nil*, written `()`, which means "no value".
It plays the part of `null` in Java and JavaScript, and `None` in Python, but a value can be nil only where its type says so.

### Optional types

A variable of type `string` always holds a string: it can never be nil.
To allow nil as well, add `?` to the type:

```ballerina
string? department = "Sales";
department = (); // allowed

string name = (); // compile error: incompatible types: expected 'string', found '()'
```

A type such as `string?` or `int?` is an *optional type*.
A variable of type `string?` holds either a string or nil.

### Checking for nil

Since a `string?` might be nil, the compiler does not let you use it as a string:

```ballerina
department.length() // compile error: undefined function 'length' in type 'string?'
```

First test whether it is nil, with `is ()` or `== ()`.
After the test, the compiler knows which it is, and the variable has the narrower type in each branch:

```ballerina
function badgeDepartment(string? department) returns string {
    if department is () {
        return "OWNER";
    } else {
        // here, department is a string
        return department.toUpperAscii();
    }
}

badgeDepartment(())      // => "OWNER"
badgeDepartment("Sales") // => "SALES"
```

The same works the other way round: `is string`, `is int` and `!= ()` test that a value is not nil.
Narrowing also works in the two branches of a conditional expression, from the [Conditionals concept][concept-conditionals]:

```ballerina
string label = department is () ? "OWNER" : department.toUpperAscii();
```

Arrays can have optional members too: an `int?[]` holds integers and nils.
Test each member in the same way:

```ballerina
int?[] ids = [204, (), 210];
int total = 0;
foreach int? id in ids {
    if id is int {
        total += id;
    }
}
total // => 414
```

### The Elvis operator `?:`

`a ?: b` gives `a` if it is not nil, and `b` if it is:

```ballerina
string? department = ();
department ?: "OWNER" // => "OWNER"
```

The result has the type without nil, here `string`.

### Where nil comes from

- A function with no `returns` returns nil.
- Some library functions return an optional type, when they might have nothing to return.
  For example, `indexOf` returns `int?`: the position of a substring, or nil if it is not found.

```ballerina
"banana".indexOf("n") // => 2
"banana".indexOf("z") // => ()
```

[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
