# Introduction

## Objects

A record, from the [Records concept][concept-records], is plain data: anyone who holds it can read and change every field.
An *object* bundles data with the functions that work on it, its *methods*, and can hide the data, so that its own methods are the only way to change it.
Objects are made from *classes*, much as in Java, C# or Python.

### Defining a class

A class definition lists the object's fields and methods:

```ballerina
public class Counter {
    private int count = 0;
    private int step;

    public function init(int step) {
        self.step = step;
    }

    public function increment() {
        self.count += self.step;
    }

    public function value() returns int {
        return self.count;
    }
}
```

- Fields are declared like variables, optionally with a default value, such as `count = 0`.
- `init` runs when an object is made, and must give every field without a default a value; a field left without one is a compile error.
- Methods are functions declared inside the class.
- `self` is the object the method is running on: `self.count` is that object's `count` field.
  A field cannot be named without `self.`, as it can in Java.

### Visibility

`private` fields and methods can be used only by the class's own methods.
`public` ones can be used by any code, and those with neither keyword by any code in the same module.
A class, and its `init`, are `public` when they are meant to be used from other modules.

### Making and using objects

`new` makes an object, passing its arguments to `init`, and a method is called with a dot:

```ballerina
Counter clicks = new (1);
clicks.increment();
clicks.increment();
clicks.value() // => 2
```

Like arrays, from the [Arrays concept][concept-arrays], and records, objects are shared, not copied, when they are assigned or passed to a function.
Unlike records, objects cannot be compared with `==`.

### Errors from `init`

`init` can return an error, as in the [Errors concept][concept-errors], to reject invalid arguments.
Then `new` gives the object or the error, which `check` can pass on:

```ballerina
class Account {
    private int balance;

    function init(int balance) returns error? {
        if balance < 0 {
            return error("Negative balance");
        }
        self.balance = balance;
    }
}

function openAccount(int deposit) returns Account|error {
    Account account = check new (deposit);
    return account;
}
```

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-records]: https://exercism.org/tracks/ballerina/concepts/records
