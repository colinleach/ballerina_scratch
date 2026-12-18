# Hints

## General

- Ballerina by Example shows how to write [functions][ref-bbe-functions] and [constants][ref-bbe-const-and-final].
- A function gives its result with `return`.
- If you work on your own computer, run the tests with `bal test --offline` in the exercise's directory.
  An error from the compiler, marked `ERROR`, stops every test from running, so fix those first.

## 1. Set the expected bake time

- The constant is already declared, near the top of the file.
- Only its value is wrong.

## 2. Calculate the preparation time in minutes

- The function has one parameter: the number of layers.
- Each layer takes the same time, so multiply.
- A constant of your own for the minutes per layer can make the code clearer, as the constant in task 1 does for the bake time.

## 3. Calculate the remaining oven time in minutes

- A function can use the constant from task 1.
- Subtract the time already spent from the time needed.

## 4. Calculate the total working time in minutes

- This function has two parameters.
- A function can call another function, such as the one you wrote in task 2.

[ref-bbe-functions]: https://ballerina.io/learn/by-example/functions/
[ref-bbe-const-and-final]: https://ballerina.io/learn/by-example/const-and-final/
