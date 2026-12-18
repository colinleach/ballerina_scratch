# Hints

## General

- The [Langlib functions][ref-bbe-langlib-functions] example shows array functions called as methods, and the [Anonymous function][ref-bbe-anonymous-function] example shows how to write a function where it is needed.
- An arrow function, such as `x => x > 1`, is the shortest way to pass a function to `map`, `filter`, `every` or `some`.

## 1. Classify customers

- One of the array functions tests whether a condition holds for every member.

## 2. Pick out the emphatic customers

- One of the array functions keeps only the members that pass a test.
- The test can be a named function, such as the one from task 1: pass it by its name, without parentheses.

## 3. Change ratings to binary

- One of the array functions makes a new array from the results of calling a function on each member.
- The conditional expression `condition ? a : b`, from the [Conditionals concept][concept-conditionals], picks between two values.

## 4. Make a matrix of ratings

- Each member of the array is a customer's ratings, and task 3 already changes one customer's ratings to binary.

## 5. Score the cheeses

- The number of cheeses is the length of any row.
- For each cheese, count the rows that have a 1 at that cheese's position.
- An arrow function written inside a loop can use the loop variable, since it is a closure.
- `reduce`, with a starting value of 0, is another way to add up a column.

[concept-conditionals]: https://exercism.org/tracks/ballerina/concepts/conditionals
[ref-bbe-anonymous-function]: https://ballerina.io/learn/by-example/anonymous-function/
[ref-bbe-langlib-functions]: https://ballerina.io/learn/by-example/langlib-functions/
