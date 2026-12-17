# Instructions

In this exercise you will write code to analyze the production of an assembly line in a car factory.
The assembly line's speed can range from `0` (off) to `10` (maximum).

At its lowest speed (`1`), `221` cars are produced each hour.
The production increases linearly with the speed.
So with the speed set to `4`, it should produce `4 * 221 = 884` cars per hour.
However, higher speeds increase the likelihood that faulty cars are produced, which then have to be discarded.

You have three tasks.
Each function takes a single `int` parameter, `speed`, the speed of the assembly line.

## 1. Calculate the success rate

Complete the `successRate` function, which returns the probability that a car is produced without faults at the given speed.
The result is a `float` from `0.0` to `1.0`, so a success rate of 77% is `0.77`.
This table shows how the speed affects the success rate:

| Speed      | Success rate |
| ---------- | ------------ |
| `0`        | 0%           |
| `1` to `4` | 100%         |
| `5` to `8` | 90%          |
| `9`        | 80%          |
| `10`       | 77%          |

```ballerina
successRate(10)
// => 0.77
```

## 2. Calculate the production rate per hour

Complete the `productionRatePerHour` function, which returns the number of working cars produced per hour at the given speed, taking into account its success rate.

```ballerina
productionRatePerHour(6)
// => 1193.4
```

The result is a `float`.

## 3. Calculate the number of working items produced per minute

Complete the `workingItemsPerMinute` function, which returns the number of working cars produced per minute at the given speed.

```ballerina
workingItemsPerMinute(6)
// => 19
```

The result is an `int`: cars that are not finished within the minute are not counted.
