# Hints

## General

- `sort` returns a new array, so the original is left as it was.
- `array:ASCENDING` and `array:DESCENDING` need the `array` module to be imported at the top of the file, as the introduction shows.

## 1. Sort the quantities

- `sort` sorts from smallest to largest unless it is given a direction.

## 2. Sort the customers

- A key function, which is a function value as in the [Higher-Order Functions concept][concept-higher-order-functions], decides what each member is sorted by, while the result keeps the original members.
- `toLowerAscii`, from the [Strings concept][concept-strings], gives a string with no capitals.

## 3. Make the production schedule

- Records cannot be sorted by themselves, so `sort` needs a key function that picks out one field.
- `sort` is stable: members with equal keys keep their order, so there is nothing extra to do for equal quantities.

## 4. Make the shipping schedule

- One key function picks out one field, but this order uses two: the customer, then the `id`.
- `sort` is stable, so sorting twice works: members with equal keys in the second sort keep the order the first sort gave them.
  Think about which field to sort by first.

[concept-higher-order-functions]: https://exercism.org/tracks/ballerina/concepts/higher-order-functions
[concept-strings]: https://exercism.org/tracks/ballerina/concepts/strings
