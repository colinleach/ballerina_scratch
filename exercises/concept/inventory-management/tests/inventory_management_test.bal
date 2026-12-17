import ballerina/test;

// Task 1: Create an inventory from an array of items

@test:Config {groups: ["task-1"]}
function createsInventoryOfOneOfEachItem() {
    test:assertEquals(createInventory(["wood", "iron", "diamond"]), {"wood": 1, "iron": 1, "diamond": 1});
}

@test:Config {groups: ["task-1"]}
function createsInventoryCountingRepeatedItems() {
    test:assertEquals(createInventory(["coal", "wood", "wood", "diamond", "diamond", "diamond"]),
            {"coal": 1, "wood": 2, "diamond": 3});
}

@test:Config {groups: ["task-1"]}
function createsEmptyInventoryFromNoItems() {
    test:assertEquals(createInventory([]), {});
}

// Task 2: Add items to an inventory

@test:Config {groups: ["task-2"]}
function addsItemsAlreadyInInventory() {
    test:assertEquals(addItems({"wood": 4, "iron": 2}, ["iron", "iron"]), {"wood": 4, "iron": 4});
}

@test:Config {groups: ["task-2"]}
function addsNewItemsToInventory() {
    test:assertEquals(addItems({"coal": 1}, ["wood", "iron", "coal", "wood"]), {"coal": 2, "wood": 2, "iron": 1});
}

@test:Config {groups: ["task-2"]}
function addsItemsToEmptyInventory() {
    test:assertEquals(addItems({}, ["iron", "iron", "diamond"]), {"iron": 2, "diamond": 1});
}

@test:Config {groups: ["task-2"]}
function addsNoItems() {
    test:assertEquals(addItems({"wood": 2}, []), {"wood": 2});
}

// Task 3: Decrement items in the inventory

@test:Config {groups: ["task-3"]}
function decrementsItems() {
    test:assertEquals(decrementItems({"coal": 3, "diamond": 4, "gold": 3}, ["coal", "coal", "diamond", "gold"]),
            {"coal": 1, "diamond": 3, "gold": 2});
}

@test:Config {groups: ["task-3"]}
function decrementsItemsDownToZero() {
    test:assertEquals(decrementItems({"coal": 3, "diamond": 1, "iron": 5}, ["diamond", "coal", "iron", "iron"]),
            {"coal": 2, "diamond": 0, "iron": 3});
}

@test:Config {groups: ["task-3"]}
function doesNotDecrementBelowZero() {
    test:assertEquals(decrementItems({"coal": 2, "wood": 1, "diamond": 2}, ["coal", "coal", "wood", "wood", "diamond", "gold"]),
            {"coal": 0, "wood": 0, "diamond": 1});
}

@test:Config {groups: ["task-3"]}
function ignoresItemsNotInInventory() {
    test:assertEquals(decrementItems({"iron": 3, "gold": 2}, ["iron", "wood", "iron", "diamond"]),
            {"iron": 1, "gold": 2});
}

// Task 4: Remove an item from the inventory

@test:Config {groups: ["task-4"]}
function removesItemFromInventory() {
    test:assertEquals(removeItem({"coal": 2, "wood": 1, "diamond": 2}, "coal"), {"wood": 1, "diamond": 2});
}

@test:Config {groups: ["task-4"]}
function removesItemWithZeroCount() {
    test:assertEquals(removeItem({"coal": 0, "wood": 1}, "coal"), {"wood": 1});
}

@test:Config {groups: ["task-4"]}
function removingMissingItemLeavesInventoryUnchanged() {
    test:assertEquals(removeItem({"coal": 2, "wood": 1, "diamond": 2}, "gold"), {"coal": 2, "wood": 1, "diamond": 2});
}

// Task 5: List the items in the inventory

@test:Config {groups: ["task-5"]}
function listsInventoryInOrder() {
    test:assertEquals(listInventory({"coal": 7, "diamond": 2, "iron": 7, "wood": 11}),
            [["coal", 7], ["diamond", 2], ["iron", 7], ["wood", 11]]);
}

@test:Config {groups: ["task-5"]}
function listsOnlyAvailableItems() {
    test:assertEquals(listInventory({"coal": 7, "wood": 11, "diamond": 2, "iron": 7, "silver": 0}),
            [["coal", 7], ["wood", 11], ["diamond", 2], ["iron", 7]]);
}

@test:Config {groups: ["task-5"]}
function listsEmptyInventory() {
    test:assertEquals(listInventory({}), []);
}

@test:Config {groups: ["task-5"]}
function listsInventoryWithNoAvailableItems() {
    test:assertEquals(listInventory({"gold": 0, "silver": 0}), []);
}
