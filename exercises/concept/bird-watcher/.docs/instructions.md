# Instructions

You are an avid bird watcher who keeps track of how many birds have visited your garden.
Usually you keep a tally in a notebook, but to work with your data more easily, you have copied the bird counts for the past weeks into an array, `int[]`, with one count per day.

## 1. Determine the total number of birds that you counted so far

Let us start by getting an overview of the data.

Complete the `totalBirdCount` function, which takes the bird counts per day, `birdsPerDay`, and returns the total number of birds that you counted:

```ballerina
totalBirdCount([2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1])
// => 34
```

## 2. Calculate the number of visiting birds in a specific week

Now that you have a general feel for the numbers, you want a more detailed analysis.

Complete the `birdsInWeek` function, which takes the bird counts per day, `birdsPerDay`, and a week number, `week`.
It returns the total number of birds that you counted in that week.

Weeks are numbered from 1, and each week has 7 days: week 1 is the first 7 days of the log, week 2 the next 7, and so on.
You can assume that every week in the log is complete.

```ballerina
birdsInWeek([2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1], 2)
// => 12
```

## 3. Check for a day without birds

Complete the `hasDayWithoutBirds` function, which takes the bird counts per day, `birdsPerDay`, and returns `true` if there was a day when no birds visited your garden, and `false` otherwise:

```ballerina
hasDayWithoutBirds([2, 5, 0, 7, 4, 1])
// => true
```

## 4. Fix a counting mistake

You realized that all the time you were counting, one bird was hiding in a far corner of the garden.
You figured out that this bird spent every second day in your garden.
You do not know where it was in between, but it was definitely not in your garden.
Your bird watcher's intuition also tells you that the bird was in your garden on the first day of the log.

Complete the `fixBirdCountLog` function, which takes the bird counts per day, `birdsPerDay`, and corrects the counting mistake: it adds 1 to the count of the first day, the third day, the fifth day, and so on.
It changes the array it is given, then returns it:

```ballerina
fixBirdCountLog([2, 5, 0, 7, 4, 1])
// => [3, 5, 1, 7, 5, 1]
```
