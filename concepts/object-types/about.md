# About

A class, from the [Objects concept][concept-objects], describes one kind of object, with its fields, its methods and the code inside them.
An *object type* describes only what an object can do: the methods it has, and their parameters and return types, without any code.
Any object whose methods fit is a value of the type, whatever class made it, so a function that takes an object type works with all of them.

This plays the part of an interface in Java, C# or Go.
The [Object types][ref-bbe-object-types], [Object type inclusion][ref-bbe-object-type-inclusion] and [Distinct object types][ref-bbe-distinct-object-types] examples give a short tour.

## Defining an object type

An object type is defined with `type` and `object`, and lists method declarations, ending in semicolons instead of bodies:

```ballerina
public type Shape object {
    public function area() returns float;
    public function name() returns string;
};
```

Note the semicolon after the closing brace, as for any `type` definition.

An object type can also list fields, which every object of the type must have, though methods are more usual.

## Structural typing

A class need not say that it belongs to an object type.
If its objects have every method of the type, with the same parameters, return type and visibility, they are values of the type, as in Go and TypeScript, but unlike Java and C#, where a class must name its interfaces:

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

An object can have more methods than the type asks for: the extra ones are not visible through the type.

Visibility must match exactly.
A `public` method in the class does not satisfy a method declared without `public` in the type, or the other way round: the compiler reports `incompatible types`, or `mismatched function signatures`.

## Using an object type

An object type can be used wherever a type can: as a parameter, a return type, a variable, or the member type of an array.
The code that uses it calls only the methods the type declares, and works with every class that fits:

```ballerina
function describe(Shape shape) returns string {
    return shape.name() + " of area " + shape.area().toString();
}

Shape[] shapes = [new Square(2.0), new Circle(1.0)];
```

This is the main use of object types: code that does not need to know which class it is dealing with, so that new classes can be added later without changing it.

`is` tests whether an object belongs to a type, as in the [Union Types concept][concept-union-types].

## Inclusion with `*`

A class can *include* an object type, with `*` and the type's name, usually as its first line:

```ballerina
class Circle {
    *Shape;

    private float radius;

    function init(float radius) {
        self.radius = radius;
    }

    public function area() returns float {
        return 3.14159 * self.radius * self.radius;
    }

    public function name() returns string {
        return "circle";
    }
}
```

Including the type does not change which objects belong to it, but it asks the compiler to check that the class has every method, with the right signature.
A missing method is a compile error, `no implementation found for the method 'name' of class 'Circle'`, and so is a wrong signature, where without the inclusion the error would appear only where an object of the class is used as a `Shape`, or not at all.
It also says to anyone reading the class which type it is meant to fit.

One object type can include another, to build a larger type from smaller ones:

```ballerina
type Named object {
    public function name() returns string;
};

type Shape object {
    *Named;
    public function area() returns float;
};
```

## Distinct object types

Sometimes structural typing is too loose: two unrelated classes might happen to have the same methods, with different meanings.
A `distinct` object type is satisfied only by classes that include it, directly or through another type:

```ballerina
type Shape distinct object {
    public function area() returns float;
};

class Square {
    *Shape;
    // ...
}

class FakeSquare {
    public function area() returns float {
        return 1.0;
    }
}

Shape s = new FakeSquare(); // compile error: incompatible types
```

This is closer to the interfaces of Java and C#.
Errors can be distinct too, which is how their types are told apart in the [Errors concept][concept-errors].

## Object constructors

An *object constructor* makes one object of an object type without a class, as an anonymous class does in Java:

```ballerina
Shape unit = object {
    public function area() returns float {
        return 1.0;
    }

    public function name() returns string {
        return "unit";
    }
};
```

The [Object constructor][ref-bbe-object-constructor] example shows more.

[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-objects]: https://exercism.org/tracks/ballerina/concepts/objects
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
[ref-bbe-distinct-object-types]: https://ballerina.io/learn/by-example/distinct-object-types/
[ref-bbe-object-constructor]: https://ballerina.io/learn/by-example/object-constructor/
[ref-bbe-object-type-inclusion]: https://ballerina.io/learn/by-example/object-type-inclusion/
[ref-bbe-object-types]: https://ballerina.io/learn/by-example/object-types/
