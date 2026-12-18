import ballerina/test;

// Task 1: Estimate the preparation time

@test:Config {groups: ["task-1"]}
function preparationTimeForManyLayersWithCustomAverage() {
    string[] layers = [
        "sauce",
        "noodles",
        "béchamel",
        "meat",
        "mozzarella",
        "noodles",
        "ricotta",
        "eggplant",
        "béchamel",
        "noodles",
        "sauce",
        "mozzarella"
    ];
    test:assertEquals(preparationTime(layers, 1), 12);
}

@test:Config {groups: ["task-1"]}
function preparationTimeForFewLayers() {
    test:assertEquals(preparationTime(["sauce", "noodles"], 3), 6);
}

@test:Config {groups: ["task-1"]}
function preparationTimeUsesDefaultAverage() {
    test:assertEquals(preparationTime(["sauce", "noodles"]), 4);
}

@test:Config {groups: ["task-1"]}
function preparationTimeWithNamedAverage() {
    test:assertEquals(preparationTime(["sauce", "noodles", "meat"], averageTime = 5), 15);
}

@test:Config {groups: ["task-1"]}
function preparationTimeForNoLayers() {
    test:assertEquals(preparationTime([]), 0);
}

// Task 2: Compute the amounts of noodles and sauce needed

@test:Config {groups: ["task-2"]}
function quantitiesForFewLayers() {
    var [noodles, sauce] = quantities("noodles", "sauce", "noodles");
    test:assertEquals(noodles, 100);
    test:assertTrue((sauce - 0.2).abs() < 0.000001, "expected 0.2 liters of sauce, got " + sauce.toString());
}

@test:Config {groups: ["task-2"]}
function quantitiesForManyLayers() {
    var [noodles, sauce] = quantities("sauce", "noodles", "béchamel", "meat", "mozzarella", "noodles",
            "ricotta", "eggplant", "béchamel", "noodles", "sauce", "mozzarella");
    test:assertEquals(noodles, 150);
    test:assertTrue((sauce - 0.4).abs() < 0.000001, "expected 0.4 liters of sauce, got " + sauce.toString());
}

@test:Config {groups: ["task-2"]}
function quantitiesWithoutNoodles() {
    var [noodles, sauce] = quantities("sauce", "meat", "mozzarella", "sauce", "mozzarella");
    test:assertEquals(noodles, 0);
    test:assertTrue((sauce - 0.4).abs() < 0.000001, "expected 0.4 liters of sauce, got " + sauce.toString());
}

@test:Config {groups: ["task-2"]}
function quantitiesWithoutSauce() {
    var [noodles, sauce] = quantities("noodles", "meat", "mozzarella", "noodles", "mozzarella");
    test:assertEquals(noodles, 100);
    test:assertTrue(sauce.abs() < 0.000001, "expected no sauce, got " + sauce.toString());
}

@test:Config {groups: ["task-2"]}
function quantitiesForNoLayers() {
    var [noodles, sauce] = quantities();
    test:assertEquals(noodles, 0);
    test:assertTrue(sauce.abs() < 0.000001, "expected no sauce, got " + sauce.toString());
}

@test:Config {groups: ["task-2"]}
function quantitiesForLayersInAnArray() {
    string[] layers = ["sauce", "noodles", "sauce", "noodles", "sauce"];
    var [noodles, sauce] = quantities(...layers);
    test:assertEquals(noodles, 100);
    test:assertTrue((sauce - 0.6).abs() < 0.000001, "expected 0.6 liters of sauce, got " + sauce.toString());
}

// Task 3: Add the secret ingredient

@test:Config {groups: ["task-3"]}
function addsSecretIngredient() {
    string[] friendsList = ["sauce", "noodles", "béchamel", "marjoram"];
    string[] myList = ["sauce", "noodles", "meat", "tomatoes", "?"];
    addSecretIngredient(friendsList, myList);
    test:assertEquals(myList, ["sauce", "noodles", "meat", "tomatoes", "marjoram"]);
}

@test:Config {groups: ["task-3"]}
function addsSecretIngredientWithNamedArguments() {
    string[] friendsList = ["noodles", "sauce", "mozzarella", "kampot pepper"];
    string[] myList = ["noodles", "meat", "sauce", "mozzarella", "?"];
    addSecretIngredient(myList = myList, friendsList = friendsList);
    test:assertEquals(myList, ["noodles", "meat", "sauce", "mozzarella", "kampot pepper"]);
}

@test:Config {groups: ["task-3"]}
function addSecretIngredientLeavesFriendsListUnchanged() {
    string[] friendsList = ["sauce", "noodles", "béchamel", "marjoram"];
    string[] myList = ["sauce", "noodles", "meat", "tomatoes", "?"];
    addSecretIngredient(friendsList, myList);
    test:assertEquals(friendsList, ["sauce", "noodles", "béchamel", "marjoram"]);
}

@test:Config {groups: ["task-3"]}
function addsSecretIngredientToOneItemList() {
    string[] friendsList = ["basil"];
    string[] myList = ["?"];
    addSecretIngredient(friendsList, myList);
    test:assertEquals(myList, ["basil"]);
}

// Task 4: Scale the recipe

@test:Config {groups: ["task-4"], dataProvider: scaleRecipeCases}
function scalesRecipe(float[] amounts, int portions, float[] expected) {
    float[] scaled = scaleRecipe(amounts, portions);
    test:assertEquals(scaled.length(), expected.length(), "wrong number of amounts");
    foreach int i in 0 ..< expected.length() {
        test:assertTrue((scaled[i] - expected[i]).abs() < 0.000001,
                "amount " + i.toString() + ": expected " + expected[i].toString() + ", got " + scaled[i].toString());
    }
}

function scaleRecipeCases() returns map<[float[], int, float[]]> {
    return {
        "6 portions": [[0.5, 250.0, 150.0, 3.0, 0.5], 6, [1.5, 750.0, 450.0, 9.0, 1.5]],
        "3 portions": [[0.6, 300.0, 1.0, 0.5, 50.0, 0.1, 100.0], 3, [0.9, 450.0, 1.5, 0.75, 75.0, 0.15, 150.0]],
        "1 portion": [[0.5, 250.0, 150.0, 3.0, 0.5], 1, [0.25, 125.0, 75.0, 1.5, 0.25]],
        "4 portions": [[1.2, 3.6, 10.5], 4, [2.4, 7.2, 21.0]],
        "no amounts": [[], 100, []]

    };
}

@test:Config {groups: ["task-4"]}
function scaleRecipeLeavesOriginalUnchanged() {
    float[] amounts = [1.2, 3.6, 10.5];
    _ = scaleRecipe(amounts, 4);
    test:assertEquals(amounts, [1.2, 3.6, 10.5]);
}

// Task 5: Plan the lasagna

@test:Config {groups: ["task-5"]}
function plansLasagnaWithFewLayers() {
    test:assertEquals(planLasagna(["noodles", "sauce", "noodles"]), [6, 100, 0.2]);
}

@test:Config {groups: ["task-5"]}
function plansLasagnaWithManyLayers() {
    test:assertEquals(planLasagna(["sauce", "noodles", "sauce", "meat", "mozzarella", "noodles"]), [12, 100, 0.4]);
}

@test:Config {groups: ["task-5"]}
function plansLasagnaWithoutNoodlesOrSauce() {
    test:assertEquals(planLasagna(["meat", "mozzarella"]), [4, 0, 0.0]);
}

@test:Config {groups: ["task-5"]}
function plansLasagnaWithNoLayers() {
    test:assertEquals(planLasagna([]), [0, 0, 0.0]);
}
