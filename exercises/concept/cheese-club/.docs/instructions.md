# Instructions

We are starting a cheese club, which will choose new cheeses to offer our cheese-loving customers based on their tastes.

New members fill out a survey, rating each of a list of cheeses from 1 to 5 stars.
It turns out that some customers are *emphatic*: they rate every cheese either 1 or 5, with nothing in between.
Their ratings would mislead the club's main algorithm, so they are handled separately.
You are asked to write some functions to wrangle their data.

Each customer is represented by their ratings, an `int[]`, with one rating for each cheese, in the same order for every customer.
A list of customers is then an array of arrays, written `int[][]`, such as `[[1, 5, 5], [2, 3, 4]]`.

Tasks 1 to 4 can each be solved with a single call to an array function that takes a function, and task 5 needs only a little more, though you are free to solve them another way.

## 1. Classify customers

Implement the `isEmphatic` function, which takes a customer's ratings, an `int[]`.
It returns `true` if every rating is either 1 or 5, and `false` otherwise.

```ballerina
isEmphatic([2, 3, 4, 4, 1]) // => false
isEmphatic([1, 5, 5, 1, 5]) // => true
```

## 2. Pick out the emphatic customers

Implement the `emphatics` function, which takes a list of customers, an `int[][]`.
It returns an `int[][]` of the customers who are emphatic, in their original order.

```ballerina
emphatics([[2, 3, 5, 1, 1], [1, 1, 5, 5, 1], [4, 5, 5, 3, 2], [5, 5, 1, 1, 5]])
// => [[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]]
```

## 3. Change ratings to binary

Emphatic customers use only ratings of 1 and 5, so it is more convenient to change these to 0 and 1.

Implement the `toBinary` function, which takes an emphatic customer's ratings, an `int[]`.
It returns a new `int[]`, with each 1 changed to 0, and each 5 changed to 1.

```ballerina
toBinary([1, 1, 5, 5, 1]) // => [0, 0, 1, 1, 0]
```

## 4. Make a matrix of ratings

The club's algorithms take a *matrix*: an array of rows, one row of binary ratings for each customer.

Implement the `toBinaryMatrix` function, which takes a list of emphatic customers, an `int[][]`.
It returns the matrix, an `int[][]`, with each customer's ratings changed to binary.

```ballerina
toBinaryMatrix([[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]])
// => [[0, 0, 1, 1, 0], [1, 1, 0, 0, 1]]
```

## 5. Score the cheeses

Each position in a row is one cheese, and a 1 means that the customer liked it.

Implement the `cheeseScores` function, which takes a matrix, an `int[][]` with at least one row.
It returns an `int[]` with the score of each cheese: the number of customers who liked it.

```ballerina
cheeseScores([[0, 0, 1, 1, 0], [1, 1, 0, 0, 1], [1, 0, 1, 0, 1]])
// => [2, 1, 2, 1, 2]
```

The first cheese was liked by the second and third customers, so its score is 2.
