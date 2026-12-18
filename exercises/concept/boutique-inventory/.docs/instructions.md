# Instructions

You are running an online fashion boutique.
Your big annual sale is coming up, so you need to take stock of your inventory to make sure you are ready.

Each item in the inventory is an `Item` record, which the stub already declares:

```ballerina
public type Item record {|
    string name;
    string category;
    int price;
    int quantity;
|};
```

The whole inventory is an array of items, an `Item[]`.

The examples below use this inventory:

```ballerina
Item[] inventory = [
    {name: "Maxi Brown Dress", category: "dresses", price: 65, quantity: 4},
    {name: "Red Short Skirt", category: "skirts", price: 50, quantity: 8},
    {name: "Black Short Skirt", category: "skirts", price: 50, quantity: 0},
    {name: "Bamboo Socks Cats", category: "socks", price: 20, quantity: 15}
];
```

## 1. Sort items by price

Implement the `sortByPrice` function, which takes the inventory, an `Item[]`.
It returns a new array of the items, an `Item[]`, sorted by price, from the cheapest to the most expensive.
Items with the same price keep their order in the inventory.

```ballerina
from Item item in sortByPrice(inventory) select item.name
// => ["Bamboo Socks Cats", "Red Short Skirt", "Black Short Skirt", "Maxi Brown Dress"]
```

## 2. Find the cheapest items

For the sale's advertisement, you need the names of the cheapest items.

Implement the `cheapestItems` function, which takes the inventory, an `Item[]`, and a count, an `int`.
It returns the names of the `count` cheapest items, a `string[]`, from the cheapest.
Items with the same price are in alphabetical order of their names.

If the inventory has fewer items than `count`, return all of their names.
If `count` is 0 or less, return an empty array.

```ballerina
cheapestItems(inventory, 2) // => ["Bamboo Socks Cats", "Black Short Skirt"]
cheapestItems(inventory, 0) // => []
```

## 3. Count the stock

To know how much space you need in your storage, you need to know how many pieces you have in total.

Implement the `totalQuantity` function, which takes the inventory, an `Item[]`.
It returns the total of the quantities of all the items, an `int`.

```ballerina
totalQuantity(inventory) // => 27
```

## 4. Count the stock by category

Each category has its own shelves, so you also need the total for each category.

The stub declares a `CategoryStock` record for these totals:

```ballerina
public type CategoryStock record {|
    string category;
    int quantity;
|};
```

Implement the `stockByCategory` function, which takes the inventory, an `Item[]`.
It returns a `CategoryStock` for each category in the inventory, a `CategoryStock[]`, sorted by the category's name.
Each `quantity` is the total of the quantities of the items in that category.

```ballerina
stockByCategory(inventory)
// => [{category: "dresses", quantity: 4}, {category: "skirts", quantity: 8},
//     {category: "socks", quantity: 15}]
```

## 5. Restock items that are running low

Some items are running low, so you have ordered more of them.

Implement the `restock` function, which takes the inventory, an `Item[]`, a threshold, an `int`, and an amount, an `int`.
It returns nothing.
Instead, it adds the amount to the quantity of every item in the inventory whose quantity is less than the threshold, changing the items in the inventory itself.

```ballerina
restock(inventory, 5, 10);
from Item item in inventory select item.quantity // => [14, 8, 10, 15]
```
