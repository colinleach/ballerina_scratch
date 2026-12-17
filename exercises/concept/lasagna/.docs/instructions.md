# Instructions

In this exercise you are going to write some code to help you cook a brilliant lasagna from your favorite cooking book.

You have four tasks, all related to the time spent cooking the lasagna.
The file `lasagna.bal` already declares everything you need, so that it compiles.
But the constant has the wrong value, and each function stops with a placeholder.
Replace them with your own code.

## 1. Set the expected bake time

Correct the value of `EXPECTED_BAKE_TIME`, an `int` constant holding the number of minutes the lasagna should bake in the oven.

According to the cooking book, lasagna needs to be in the oven for a total of 60 minutes.

```ballerina
EXPECTED_BAKE_TIME
// => 60
```

## 2. Calculate the preparation time in minutes

Complete the `preparationTime` function, which takes the number of layers you added to the lasagna, as an `int`.
It returns, as an `int`, how many minutes you spent preparing the lasagna.
Each layer takes 2 minutes to prepare.

```ballerina
preparationTime(4)
// => 8
```

## 3. Calculate the remaining oven time in minutes

Complete the `remainingTime` function, which takes the number of minutes the lasagna has already been in the oven, as an `int`.
It returns, as an `int`, how many more minutes the lasagna still needs.

```ballerina
remainingTime(50)
// => 10
```

## 4. Calculate the total working time in minutes

Complete the `totalWorkingTime` function, which takes two `int` parameters: the number of layers you added to the lasagna, and the number of minutes the lasagna has been in the oven.
It returns, as an `int`, the total number of minutes you have spent cooking: the preparation time plus the time in the oven so far.

```ballerina
totalWorkingTime(3, 20)
// => 26
```
