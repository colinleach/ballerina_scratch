# Instructions

You have been hired as an Assistant Production Engineer in a company that makes quilts for turtles.

Orders come in throughout the day, each with a customer's name and a quantity of quilts.
They are processed in the morning, before the day's production starts.

You get to go home with full pay as soon as all the day's orders are filled, so you want the workday to be as short as possible.
The biggest orders take the longest to make, so you schedule them first, where nothing can hold them up.

So you have decided to write some sorting functions to speed up the scheduling, and get home in time to knit a sweater for your turtle.

## 1. Sort the quantities

Implement the `sortQuantities` function, which takes the day's quantities, an `int[]`.
It returns a new `int[]` of the quantities, from largest to smallest.
The original array must not change.

```ballerina
sortQuantities([8, 9, 5, 6]) // => [9, 8, 6, 5]
```

## 2. Sort the customers

The customers' names are typed in by hand, with or without capital letters.
For the daily report, you want them in alphabetical order, ignoring the difference between capital and small letters.

Implement the `sortCustomers` function, which takes the customers' names, a `string[]`.
It returns a new `string[]` of the names in alphabetical order, ignoring case, but with each name spelled as it was given.

```ballerina
sortCustomers(["bob", "alice", "Carol"]) // => ["alice", "bob", "Carol"]
```

## 3. Make the production schedule

Each order is an `Order` record, which the stub already defines: an `id`, which numbers the orders in the order they arrived, the `customer`, and the `quantity`.

```ballerina
public type Order record {|
    int id;
    string customer;
    int quantity;
|};
```

Implement the `productionSchedule` function, which takes an array of orders, an `Order[]`, in the order they arrived.
It returns a new `Order[]`, with the largest quantity first.
Orders with the same quantity stay in the order they arrived.

```ballerina
productionSchedule([
    {id: 1, customer: "Ana", quantity: 2},
    {id: 2, customer: "Bo", quantity: 3},
    {id: 3, customer: "Cy", quantity: 2}
])
// => [
//     {id: 2, customer: "Bo", quantity: 3},
//     {id: 1, customer: "Ana", quantity: 2},
//     {id: 3, customer: "Cy", quantity: 2}
// ]
```

## 4. Make the shipping schedule

The quilts are made in the order of the production schedule, but they are shipped by customer, so that all of a customer's quilts go out together.

Implement the `shippingSchedule` function, which takes the production schedule, an `Order[]`.
It returns a new `Order[]`, sorted by customer name, in the order that `<` gives for strings.
A customer's orders are shipped in the order they arrived, smallest `id` first.

```ballerina
shippingSchedule([
    {id: 2, customer: "Bo", quantity: 3},
    {id: 4, customer: "Ana", quantity: 3},
    {id: 1, customer: "Ana", quantity: 2},
    {id: 3, customer: "Cy", quantity: 2}
])
// => [
//     {id: 1, customer: "Ana", quantity: 2},
//     {id: 4, customer: "Ana", quantity: 3},
//     {id: 2, customer: "Bo", quantity: 3},
//     {id: 3, customer: "Cy", quantity: 2}
// ]
```
