import ballerina/test;

// Task 1: Sort the quantities

@test:Config {groups: ["task-1"]}
function sortsQuantitiesLargestFirst() {
    test:assertEquals(sortQuantities([8, 9, 5, 6]), [9, 8, 6, 5]);
}

@test:Config {groups: ["task-1"]}
function sortsAscendingQuantities() {
    test:assertEquals(sortQuantities([1, 2, 3, 4, 5]), [5, 4, 3, 2, 1]);
}

@test:Config {groups: ["task-1"]}
function sortsEqualQuantities() {
    test:assertEquals(sortQuantities([3, 7, 3, 1, 7]), [7, 7, 3, 3, 1]);
}

@test:Config {groups: ["task-1"]}
function sortsNoQuantities() {
    test:assertEquals(sortQuantities([]), []);
}

@test:Config {groups: ["task-1"]}
function sortQuantitiesLeavesOriginalUnchanged() {
    int[] quantities = [8, 9, 5, 6];
    _ = sortQuantities(quantities);
    test:assertEquals(quantities, [8, 9, 5, 6]);
}

// Task 2: Sort the customers

@test:Config {groups: ["task-2"]}
function sortsLowercaseCustomers() {
    test:assertEquals(sortCustomers(["carol", "alice", "bob"]), ["alice", "bob", "carol"]);
}

@test:Config {groups: ["task-2"]}
function sortsCustomersIgnoringCase() {
    test:assertEquals(sortCustomers(["bob", "alice", "Carol"]), ["alice", "bob", "Carol"]);
}

@test:Config {groups: ["task-2"]}
function sortsCustomersWithCapitals() {
    test:assertEquals(sortCustomers(["Turtle Togs", "shell shock", "Quilts R Us", "box turtle"]),
            ["box turtle", "Quilts R Us", "shell shock", "Turtle Togs"]);
}

@test:Config {groups: ["task-2"]}
function sortsNoCustomers() {
    test:assertEquals(sortCustomers([]), []);
}

// Task 3: Make the production schedule

@test:Config {groups: ["task-3"]}
function schedulesLargestOrderFirst() {
    Order[] orders = [
        {id: 1, customer: "a", quantity: 2},
        {id: 2, customer: "b", quantity: 3},
        {id: 3, customer: "c", quantity: 1}
    ];
    Order[] expected = [
        {id: 2, customer: "b", quantity: 3},
        {id: 1, customer: "a", quantity: 2},
        {id: 3, customer: "c", quantity: 1}
    ];
    test:assertEquals(productionSchedule(orders), expected);
}

@test:Config {groups: ["task-3"]}
function schedulesEqualOrdersInArrivalOrder() {
    Order[] orders = [
        {id: 1, customer: "Ana", quantity: 2},
        {id: 2, customer: "Bo", quantity: 3},
        {id: 3, customer: "Cy", quantity: 2},
        {id: 4, customer: "Di", quantity: 3}
    ];
    Order[] expected = [
        {id: 2, customer: "Bo", quantity: 3},
        {id: 4, customer: "Di", quantity: 3},
        {id: 1, customer: "Ana", quantity: 2},
        {id: 3, customer: "Cy", quantity: 2}
    ];
    test:assertEquals(productionSchedule(orders), expected);
}

@test:Config {groups: ["task-3"]}
function schedulesSingleOrder() {
    Order[] orders = [{id: 7, customer: "a", quantity: 5}];
    test:assertEquals(productionSchedule(orders), [{id: 7, customer: "a", quantity: 5}]);
}

@test:Config {groups: ["task-3"]}
function schedulesNoOrders() {
    test:assertEquals(productionSchedule([]), []);
}

@test:Config {groups: ["task-3"]}
function productionScheduleLeavesOrdersUnchanged() {
    Order[] orders = [
        {id: 1, customer: "a", quantity: 2},
        {id: 2, customer: "b", quantity: 3}
    ];
    Order[] original = orders.clone();
    _ = productionSchedule(orders);
    test:assertEquals(orders, original);
}

// Task 4: Make the shipping schedule

@test:Config {groups: ["task-4"]}
function shipsByCustomer() {
    Order[] schedule = [
        {id: 2, customer: "Bo", quantity: 3},
        {id: 1, customer: "Ana", quantity: 2},
        {id: 3, customer: "Cy", quantity: 1}
    ];
    Order[] expected = [
        {id: 1, customer: "Ana", quantity: 2},
        {id: 2, customer: "Bo", quantity: 3},
        {id: 3, customer: "Cy", quantity: 1}
    ];
    test:assertEquals(shippingSchedule(schedule), expected);
}

@test:Config {groups: ["task-4"]}
function shipsByCustomerThenArrival() {
    Order[] schedule = [
        {id: 2, customer: "Bo", quantity: 3},
        {id: 4, customer: "Ana", quantity: 3},
        {id: 1, customer: "Ana", quantity: 2},
        {id: 3, customer: "Cy", quantity: 2}
    ];
    Order[] expected = [
        {id: 1, customer: "Ana", quantity: 2},
        {id: 4, customer: "Ana", quantity: 3},
        {id: 2, customer: "Bo", quantity: 3},
        {id: 3, customer: "Cy", quantity: 2}
    ];
    test:assertEquals(shippingSchedule(schedule), expected);
}

@test:Config {groups: ["task-4"]}
function shipsOneCustomersOrdersInArrivalOrder() {
    Order[] schedule = [
        {id: 5, customer: "Di", quantity: 1},
        {id: 2, customer: "Di", quantity: 4},
        {id: 9, customer: "Di", quantity: 2}
    ];
    Order[] expected = [
        {id: 2, customer: "Di", quantity: 4},
        {id: 5, customer: "Di", quantity: 1},
        {id: 9, customer: "Di", quantity: 2}
    ];
    test:assertEquals(shippingSchedule(schedule), expected);
}

@test:Config {groups: ["task-4"]}
function shipsAfterProductionByCustomerThenArrival() {
    Order[] orders = [
        {id: 1, customer: "Cy", quantity: 6},
        {id: 2, customer: "Ana", quantity: 5},
        {id: 3, customer: "Cy", quantity: 7},
        {id: 4, customer: "Ana", quantity: 1}
    ];
    Order[] expected = [
        {id: 2, customer: "Ana", quantity: 5},
        {id: 4, customer: "Ana", quantity: 1},
        {id: 1, customer: "Cy", quantity: 6},
        {id: 3, customer: "Cy", quantity: 7}
    ];
    test:assertEquals(shippingSchedule(productionSchedule(orders)), expected);
}

@test:Config {groups: ["task-4"]}
function shipsNoOrders() {
    test:assertEquals(shippingSchedule([]), []);
}
