# Hints

## General

- The [Foreach statement][ref-bbe-foreach] and [While statement][ref-bbe-while] examples show both kinds of loop.
- `+=` adds to a variable, or to a member of an array.

## 1. Determine the total number of birds that you counted so far

- Start a total at zero, then add each day's count to it in a `foreach` loop.

## 2. Calculate the number of visiting birds in a specific week

- Work out the index of the first day of the week: remember that weeks are numbered from 1, but array indexes start at 0.
- A range of integers can give the indexes of the days in the week.

## 3. Check for a day without birds

- As soon as you find a day without birds, you know the answer, and can stop looking.
- If the loop ends without finding one, there was no such day.

## 4. Fix a counting mistake

- A `foreach` loop over a range goes up by one each time, but this task needs every second index.
- A `while` loop can step through the indexes by any amount.
- As in the [Arrays concept][concept-arrays], changing a member of the array changes the array the caller passed in.

[concept-arrays]: https://exercism.org/tracks/ballerina/concepts/arrays
[ref-bbe-foreach]: https://ballerina.io/learn/by-example/foreach-statement/
[ref-bbe-while]: https://ballerina.io/learn/by-example/while-statement/
