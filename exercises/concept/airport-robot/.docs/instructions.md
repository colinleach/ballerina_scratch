# Instructions

The new airport in Berlin has hired developers for its robots lab, and you are starting your job there.
They have clunky, somewhat humanoid-looking robots, which they are trying to use to improve customer service.

Your first task on the job is to write a program so that the robot can greet people in their native language, after they have scanned their passports at the self-check-in counter.

The robot is proud of its abilities, so it always says which language it can speak first, and then greets the person.
For example, if someone scans a German passport, the robot says:

```text
I can speak German: Hallo Dietrich!
```

## 1. Create the greeting functionality

You will not write the code for every language yourself, so the robot's code must let other developers add more languages later.

First, complete the `Greeter` object type in the stub, so that it declares two `public` methods:

- `languageName`, which takes no arguments, and returns the name of the language, a `string`;
- `greet`, which takes a visitor's name, a `string`, and returns a greeting in the language, a `string`.

Then implement the `sayHello` function, which takes a visitor's name, a `string`, and a greeter, a `Greeter`.
It returns the robot's whole greeting, a `string`.

For example, if `germanGreeter` is an object whose `languageName` returns `"German"` and whose `greet` returns `"Hallo <name>!"`:

```ballerina
sayHello("Dietrich", germanGreeter) // => "I can speak German: Hallo Dietrich!"
```

## 2. Implement Italian

Now make the robot work for people who scan Italian passports.

The stub declares an `Italian` class, which includes `Greeter`.
Implement its `languageName` method, which returns `"Italian"`, and its `greet` method, which greets someone in Italian with `"Ciao <name>!"`.

```ballerina
sayHello("Tomaso", new Italian()) // => "I can speak Italian: Ciao Tomaso!"
```

## 3. Implement Portuguese

Before you call it a day, you are also supposed to make the robot greet people in Portuguese.

Implement the `Portuguese` class's methods in the same way.
Its language is `"Portuguese"`, and it greets someone with `"Olá <name>!"`.

```ballerina
sayHello("Martim", new Portuguese()) // => "I can speak Portuguese: Olá Martim!"
```

## 4. Greet in every language

Some visitors do not scan a passport, so the robot greets them in every language it knows.

Implement the `sayHelloInEveryLanguage` function, which takes a visitor's name, a `string`, and an array of greeters, a `Greeter[]`.
It returns the robot's greeting from each greeter, in the same order, as a `string[]`.

```ballerina
sayHelloInEveryLanguage("Ana", [new Italian(), new Portuguese()])
// => ["I can speak Italian: Ciao Ana!", "I can speak Portuguese: Olá Ana!"]
```
