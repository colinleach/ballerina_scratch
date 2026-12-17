# Hints

## General

- The [Records][ref-bbe-records] example shows how to define and use record types.

## 1. Create a remote-controlled car

- Each field of a record type has a type and a name, and ends with `;`.
- A record literal gives a value to each field, between braces.
- A field can have a default value, which a record literal can then leave out.

## 2. Create a race track

- When a variable has the same name as a field, a record literal can name the variable alone.

## 3. Drive the car

- A dot reads a field, and assigning to it changes the field.
- Changing the fields of the car changes the record the caller passed in, as for arrays in the [Arrays concept][concept-arrays].
- Test the battery first, as in the [Conditionals concept][concept-conditionals].

## 4. Check if a remote-controlled car can finish a race

- How many more times can the car drive before its battery runs out?
- Integer division discards the remainder, as in the [Numbers concept][concept-numbers].
- You can work out the answer without a loop.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/ballerina/concepts/numbers
[ref-bbe-records]: https://ballerina.io/learn/by-example/records/
