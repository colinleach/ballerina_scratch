# About

Games, simulations, tests and many other programs need random numbers.
Ballerina's standard library has a small module for them, `ballerina/random`, with two functions: one for a random `float`, and one for a random `int` in a range.
The [Random numbers][ref-bbe-random] example shows both.

The numbers are *pseudo-random*: an algorithm makes them, so they only look random.
They are good enough for games and simulations, but the module does not say that they are safe for security, such as passwords or keys.

## Importing the module

`ballerina/random` is not one of the `lang` modules, such as `lang.string`, whose functions are always available, so it must be imported:

```ballerina
import ballerina/random;
```

It is part of the standard library, and comes with Ballerina, so nothing needs to be downloaded.
As with any import, a program that imports it but never uses it is a compile error, `unused module prefix 'random'`.

## Random floats

`random:createDecimal()` returns a random `float` from 0.0 up to, but not including, 1.0:

```ballerina
float chance = random:createDecimal(); // => 0.6403..., for example
```

Despite its name, it returns a `float`, not a `decimal`.

To get a `float` in another range, multiply and add: a number from `low` up to `high` is `low + random:createDecimal() * (high - low)`.

```ballerina
float temperature = 15.0 + random:createDecimal() * 10.0; // from 15.0 up to 25.0
```

## Random integers

`random:createIntInRange(start, end)` returns a random `int` from `start` up to, but not including, `end`:

```ballerina
int die = check random:createIntInRange(1, 7); // 1, 2, 3, 4, 5 or 6
```

Note that `end` is *excluded*, as in Python's `random.randrange` and Java's `Random.nextInt(origin, bound)`, but unlike Python's `random.randint`, which includes both ends.
To include `end`, add 1 to it.

The result type is `int|random:Error`: if `end` is not greater than `start`, there are no numbers to choose from, and the function returns an error, with the message `End range value must be greater than the start range value`.
`check`, from the [Errors concept][concept-errors], passes the error on, so a function that uses it returns an error type too.

## Random choices

A random index picks a random member of an array, from the [Arrays concept][concept-arrays]:

```ballerina
string[] colors = ["red", "green", "blue"];
string color = colors[check random:createIntInRange(0, colors.length())];
```

The end of the range is the array's length, which is one more than its last index.
For an empty array, the range is empty too, and `createIntInRange` returns an error.

To choose several different members, remove each one after choosing it, from a new array, so that the original is not changed:

```ballerina
string[] remaining = [];
foreach string c in colors {
    remaining.push(c);
}
string first = remaining.remove(check random:createIntInRange(0, remaining.length()));
string second = remaining.remove(check random:createIntInRange(0, remaining.length()));
```

A random value with one decimal place, such as `12.3`, is a random `int`, divided by 10: `<float>(check random:createIntInRange(0, 1000)) / 10.0` gives one of 0.0, 0.1, ... 99.9.

## No seeds

Many languages, such as Python, with `random.seed`, and Java, with `new Random(seed)`, let a program *seed* the random number generator, so that it makes the same sequence each time, which helps with testing.
`ballerina/random` has no seed: each run gives different numbers.

So tests of random code check properties rather than exact values: that every result is in the right range, or that, over many calls, every possible result turns up.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[ref-bbe-random]: https://ballerina.io/learn/by-example/random-numbers/
