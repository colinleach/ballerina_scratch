import ballerina/test;

// Task 1: Set the expected bake time

@test:Config {groups: ["task-1"]}
function expectedBakeTimeIs60Minutes() {
    test:assertEquals(EXPECTED_BAKE_TIME, 60);
}

// Task 2: Calculate the preparation time in minutes

@test:Config {groups: ["task-2"]}
function preparationTimeForOneLayer() {
    test:assertEquals(preparationTime(1), 2);
}

@test:Config {groups: ["task-2"]}
function preparationTimeForFourLayers() {
    test:assertEquals(preparationTime(4), 8);
}

@test:Config {groups: ["task-2"]}
function preparationTimeForTenLayers() {
    test:assertEquals(preparationTime(10), 20);
}

// Task 3: Calculate the remaining oven time in minutes

@test:Config {groups: ["task-3"]}
function remainingTimeBeforeBaking() {
    test:assertEquals(remainingTime(0), 60);
}

@test:Config {groups: ["task-3"]}
function remainingTimeAfter50Minutes() {
    test:assertEquals(remainingTime(50), 10);
}

@test:Config {groups: ["task-3"]}
function remainingTimeWhenBakingIsDone() {
    test:assertEquals(remainingTime(60), 0);
}

// Task 4: Calculate the total working time in minutes

@test:Config {groups: ["task-4"]}
function totalTimeForOneLayerBeforeBaking() {
    test:assertEquals(totalWorkingTime(1, 0), 2);
}

@test:Config {groups: ["task-4"]}
function totalTimeForThreeLayersAfter20Minutes() {
    test:assertEquals(totalWorkingTime(3, 20), 26);
}

@test:Config {groups: ["task-4"]}
function totalTimeForFourLayersAfter8Minutes() {
    test:assertEquals(totalWorkingTime(4, 8), 16);
}
