# Hints

## General

- The [Match statement][ref-bbe-match] and [Match guard][ref-bbe-match-guard] examples show `match` in use.

## 1. Calculate the value of any given card

- A `match` statement can choose a value for each card.
- Several cards share a value: one clause can match any of them, with `|`.
- A clause with `_` matches every card not matched before it.

## 2. Implement the decision logic for the first turn

- Use the function from task 1 to work out the total value of your cards, and the value of the dealer's card.
- You can `match` on the total.
- Only a pair of aces is worth 22 in total.
- A match guard adds a condition to a clause, and it can test the dealer's card as well as the total.
- The clauses are tried in order, so put the special cases first.

[ref-bbe-match]: https://ballerina.io/learn/by-example/match-statement/
[ref-bbe-match-guard]: https://ballerina.io/learn/by-example/match-guard-in-match-statement/
