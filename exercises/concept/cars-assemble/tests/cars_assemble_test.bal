import ballerina/test;

// Results of type float are compared within 1e-6, since floating-point arithmetic is approximate.

// Task 1: Calculate the success rate

@test:Config {groups: ["task-1"], dataProvider: successRateCases}
function successRateTest(int speed, float expected) {
    float actual = successRate(speed);
    test:assertTrue(float:abs(actual - expected) < 1e-6, string `expected ${expected}, but got ${actual}`);
}

function successRateCases() returns map<[int, float]> {
    return {
        "speed 0": [0, 0.0],
        "speed 1": [1, 1.0],
        "speed 4": [4, 1.0],
        "speed 5": [5, 0.9],
        "speed 8": [8, 0.9],
        "speed 9": [9, 0.8],
        "speed 10": [10, 0.77]
    };
}

// Task 2: Calculate the production rate per hour

@test:Config {groups: ["task-2"], dataProvider: productionRatePerHourCases}
function productionRatePerHourTest(int speed, float expected) {
    float actual = productionRatePerHour(speed);
    test:assertTrue(float:abs(actual - expected) < 1e-6, string `expected ${expected}, but got ${actual}`);
}

function productionRatePerHourCases() returns map<[int, float]> {
    return {
        "speed 0": [0, 0.0],
        "speed 1": [1, 221.0],
        "speed 4": [4, 884.0],
        "speed 6": [6, 1193.4],
        "speed 7": [7, 1392.3],
        "speed 9": [9, 1591.2],
        "speed 10": [10, 1701.7]
    };
}

// Task 3: Calculate the number of working items produced per minute

@test:Config {groups: ["task-3"], dataProvider: workingItemsPerMinuteCases}
function workingItemsPerMinuteTest(int speed, int expected) {
    test:assertEquals(workingItemsPerMinute(speed), expected);
}

function workingItemsPerMinuteCases() returns map<[int, int]> {
    return {
        "speed 0": [0, 0],
        "speed 1": [1, 3],
        "speed 5": [5, 16],
        "speed 6": [6, 19],
        "speed 8": [8, 26],
        "speed 9": [9, 26],
        "speed 10": [10, 28]
    };
}
