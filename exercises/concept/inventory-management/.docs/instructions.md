# Instructions

In this exercise, you will be managing an inventory system.

The inventory is a map from the name of each item to the number of that item available, of type `map<int>`.
You will have to handle adding items to an inventory: each time an item appears in an array of items, its quantity goes up by 1.
You will also have to handle taking items out of an inventory, and removing an item altogether.
Finally, you will list the items that are available.

Each function that takes an inventory may change the map it is given, and returns the updated inventory.

## 1. Create an inventory from an array of items

Complete the `createInventory` function, which takes an array of item names, `items`.
It returns a new inventory, in which each item has the number of times it appears in the array:

```ballerina
createInventory(["coal", "wood", "wood", "diamond", "diamond", "diamond"])
// => {"coal": 1, "wood": 2, "diamond": 3}
```

## 2. Add items to an inventory

Complete the `addItems` function, which takes an inventory, `inventory`, and an array of item names, `items`.
It adds 1 to the quantity of an item each time the item appears in the array, adding any item that is not yet in the inventory:

```ballerina
addItems({"coal": 1}, ["wood", "iron", "coal", "wood"])
// => {"coal": 2, "wood": 2, "iron": 1}
```

## 3. Decrement items in the inventory

Complete the `decrementItems` function, which takes an inventory, `inventory`, and an array of item names, `items`.
It takes 1 from the quantity of an item each time the item appears in the array:

```ballerina
decrementItems({"coal": 3, "diamond": 1, "iron": 5}, ["diamond", "coal", "iron", "iron"])
// => {"coal": 2, "diamond": 0, "iron": 3}
```

A quantity never goes below 0: once an item's quantity reaches 0, further requests for it are ignored.
Requests for an item that is not in the inventory are ignored too.

```ballerina
decrementItems({"coal": 2, "wood": 1, "diamond": 2}, ["coal", "coal", "wood", "wood", "diamond", "gold"])
// => {"coal": 0, "wood": 0, "diamond": 1}
```

## 4. Remove an item from the inventory

Complete the `removeItem` function, which takes an inventory, `inventory`, and the name of an item, `item`.
It removes the item, with its quantity, from the inventory:

```ballerina
removeItem({"coal": 2, "wood": 1, "diamond": 2}, "coal")
// => {"wood": 1, "diamond": 2}
```

If the item is not in the inventory, the inventory is returned unchanged:

```ballerina
removeItem({"coal": 2, "wood": 1, "diamond": 2}, "gold")
// => {"coal": 2, "wood": 1, "diamond": 2}
```

## 5. List the items in the inventory

Complete the `listInventory` function, which takes an inventory, `inventory`.
It returns an array of the available items, those with a quantity greater than 0, each as a tuple of the item's name and its quantity, of type `[string, int]`.
The items are listed in the order in which they are in the inventory:

```ballerina
listInventory({"coal": 7, "wood": 11, "diamond": 2, "iron": 7, "silver": 0})
// => [["coal", 7], ["wood", 11], ["diamond", 2], ["iron", 7]]
```
