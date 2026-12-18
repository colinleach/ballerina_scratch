# Instructions

In this exercise, you will be working with savings accounts.
Each year, the balance of a savings account is updated with interest, at a rate that depends on the balance:

- 3.213% for a negative balance (the balance gets more negative);
- 0.5% for a balance of at least 0 and less than 1000 dollars;
- 1.621% for a balance of at least 1000 dollars and less than 5000 dollars;
- 2.475% for a balance of 5000 dollars or more.

Balances are amounts of money, so they are `decimal` values, which are exact.

You have five tasks, each of which deals with the balance and its interest rate.

## 1. Calculate the interest rate

Implement the `interestRate` function, which takes a balance, a `decimal`.
It returns the interest rate for that balance, as a percentage.

The bank's rate table comes from an older system, so the rate is a `float`.

```ballerina
interestRate(200.75d) // => 0.5
```

## 2. Calculate the interest

Implement the `interest` function, which takes a balance, a `decimal`.
It returns the interest for one year, a `decimal`: the balance multiplied by the interest rate, divided by 100.

```ballerina
interest(200.75d) // => 1.00375
```

## 3. Calculate the annual balance update

Implement the `annualBalanceUpdate` function, which takes a balance, a `decimal`.
It returns the balance after one year's interest has been added, a `decimal`.

```ballerina
annualBalanceUpdate(200.75d) // => 201.75375
```

## 4. Calculate the years before reaching the desired balance

Implement the `yearsBeforeDesiredBalance` function, which takes a balance and a target balance, both `decimal`.
It returns the smallest number of whole years, an `int`, after which the balance is at least the target, with the interest added once a year.
If the balance has already reached the target, it returns 0.
You can assume that the balance is positive.


```ballerina
yearsBeforeDesiredBalance(200.75d, 214.88d) // => 14
```

Each year's interest is calculated on the balance at the start of that year, including the interest already added: this is *compound interest*.

## 5. Round the balance for the statement

The bank's statements show balances in whole cents, with two digits after the decimal point at most.
Halfway values, such as 2.345, are rounded to the even digit, as banks do, so 2.345 becomes 2.34 and 2.355 becomes 2.36.

Implement the `statementBalance` function, which takes a balance, a `decimal`.
It returns the balance rounded to cents, a `decimal`.

```ballerina
statementBalance(1016.210101621d) // => 1016.21
statementBalance(2.345d)          // => 2.34
```
