public function createInventory(string[] items) returns map<int> {
    map<int> inventory = {};
    foreach string item in items {
        inventory[item] = (inventory[item] ?: 0) + 1;
    }
    return inventory;
}

public function addItems(map<int> inventory, string[] items) returns map<int> {
    foreach string item in items {
        inventory[item] = (inventory[item] ?: 0) + 1;
    }
    return inventory;
}

public function decrementItems(map<int> inventory, string[] items) returns map<int> {
    foreach string item in items {
        int? count = inventory[item];
        if count is int && count > 0 {
            inventory[item] = count - 1;
        }
    }
    return inventory;
}

public function removeItem(map<int> inventory, string item) returns map<int> {
    _ = inventory.removeIfHasKey(item);
    return inventory;
}

public function listInventory(map<int> inventory) returns [string, int][] {
    [string, int][] available = [];
    foreach var [item, count] in inventory.entries() {
        if count > 0 {
            available.push([item, count]);
        }
    }
    return available;
}
