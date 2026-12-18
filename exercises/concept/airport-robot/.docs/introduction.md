# Introduction

## Object Types

A class, from the [Objects concept][concept-objects], describes one kind of object, with the code of its methods.
An *object type* describes only what an object can do: the methods it has, without any code.
Any object whose methods fit is a value of the type, whatever class made it.
This plays the part of an interface in Java, C# or Go.

### Defining an object type

An object type lists method declarations, which end in semicolons instead of bodies:

```ballerina
public type Shape object {
    public function area() returns float;
    public function name() returns string;
};
```

Note the semicolon after the closing brace.

### Structural typing

As in Go, but unlike Java and C#, a class need not say that it belongs to an object type.
If it has every method of the type, with the same parameters, return type and visibility, its objects are values of the type:

```ballerina
class Square {
    private float side;

    function init(float side) {
        self.side = side;
    }

    public function area() returns float {
        return self.side * self.side;
    }

    public function name() returns string {
        return "square";
    }
}

Shape shape = new Square(2.0);
shape.area() // => 4.0
```

A class with no fields, or with a default value for every field, needs no `init`, and `new` makes an object of it with no arguments: for a class `Robot` with no fields, `new Robot()`.

Visibility must match exactly: a `public` method in a class does not fit a method declared without `public` in the type.

A function that takes an object type works with objects of every class that fits, and calls only the methods the type declares:

```ballerina
function describe(Shape shape) returns string {
    return shape.name() + " of area " + shape.area().toString();
}
```

### Inclusion with `*`

A class can *include* an object type, with `*` and the type's name:

```ballerina
class Circle {
    *Shape;

    // fields, init, and the methods area and name
}
```

The class still belongs to the type because its methods fit, but now the compiler checks that it has every method, with the right signature, and reports a compile error if one is missing.
It also tells readers which type the class is meant to fit.

[concept-objects]: https://exercism.org/tracks/ballerina/concepts/objects
