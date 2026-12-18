import ballerina/test;

// Results of type float are compared within 1e-6, since floating-point arithmetic is approximate.

// Task 1: Estimate value after exchange

@test:Config {groups: ["task-1"], dataProvider: exchangeMoneyCases}
function exchangeMoneyTest(float budget, float exchangeRate, float expected) {
    float actual = exchangeMoney(budget, exchangeRate);
    test:assertTrue(float:abs(actual - expected) < 1e-6, string `expected ${expected}, but got ${actual}`);
}

function exchangeMoneyCases() returns map<[float, float, float]> {
    return {
        "127.5 at rate 1.2": [127.5, 1.2, 106.25],
        "100000 at rate 0.8": [100000.0, 0.8, 125000.0],
        "700000 at rate 10": [700000.0, 10.0, 70000.0]
    };
}

// Task 2: Calculate currency left after an exchange

@test:Config {groups: ["task-2"], dataProvider: getChangeCases}
function getChangeTest(float budget, float exchangingValue, float expected) {
    float actual = getChange(budget, exchangingValue);
    test:assertTrue(float:abs(actual - expected) < 1e-6, string `expected ${expected}, but got ${actual}`);
}

function getChangeCases() returns map<[float, float, float]> {
    return {
        "127.5 less 120": [127.5, 120.0, 7.5],
        "463000 less 5000": [463000.0, 5000.0, 458000.0],
        "1250 less 120": [1250.0, 120.0, 1130.0],
        "15000 less 1380": [15000.0, 1380.0, 13620.0]
    };
}

// Task 3: Calculate value of bills

@test:Config {groups: ["task-3"], dataProvider: getValueOfBillsCases}
function getValueOfBillsTest(int denomination, int numberOfBills, int expected) {
    test:assertEquals(getValueOfBills(denomination, numberOfBills), expected);
}

function getValueOfBillsCases() returns map<[int, int, int]> {
    return {
        "128 bills of 5": [5, 128, 640],
        "128 bills of 10000": [10000, 128, 1280000],
        "360 bills of 50": [50, 360, 18000],
        "200 bills of 200": [200, 200, 40000]
    };
}

// Task 4: Calculate number of bills

@test:Config {groups: ["task-4"], dataProvider: getNumberOfBillsCases}
function getNumberOfBillsTest(float amount, int denomination, int expected) {
    test:assertEquals(getNumberOfBills(amount, denomination), expected);
}

function getNumberOfBillsCases() returns map<[float, int, int]> {
    return {
        "127.5 in bills of 5": [127.5, 5, 25],
        "163270 in bills of 50000": [163270.0, 50000, 3],
        "54361 in bills of 1000": [54361.0, 1000, 54],
        "99.99 in bills of 100": [99.99, 100, 0],
        "29.9 in bills of 10": [29.9, 10, 2]
    };
}

// Task 5: Calculate leftover after exchanging into bills

@test:Config {groups: ["task-5"], dataProvider: getLeftoverOfBillsCases}
function getLeftoverOfBillsTest(float amount, int denomination, float expected) {
    float actual = getLeftoverOfBills(amount, denomination);
    test:assertTrue(float:abs(actual - expected) < 1e-6, string `expected ${expected}, but got ${actual}`);
}

function getLeftoverOfBillsCases() returns map<[float, int, float]> {
    return {
        "127.5 in bills of 20": [127.5, 20, 7.5],
        "10.1 in bills of 10": [10.1, 10, 0.1],
        "654321 in bills of 5": [654321.0, 5, 1.0],
        "3.14 in bills of 2": [3.14, 2, 1.14],
        "60 in bills of 20": [60.0, 20, 0.0]
    };
}

// Task 6: Calculate value after exchange

@test:Config {groups: ["task-6"], dataProvider: exchangeableValueCases}
function exchangeableValueTest(float budget, float exchangeRate, int spread, int denomination, int expected) {
    test:assertEquals(exchangeableValue(budget, exchangeRate, spread, denomination), expected);
}

function exchangeableValueCases() returns map<[float, float, int, int, int]> {
    return {
        "127.25 at rate 1.2 with spread 10 in bills of 20": [127.25, 1.2, 10, 20, 80],
        "127.25 at rate 1.2 with spread 10 in bills of 5": [127.25, 1.2, 10, 5, 95],
        "100000 at rate 10.61 with spread 10 in bills of 1": [100000.0, 10.61, 10, 1, 8568],
        "1500 at rate 0.84 with spread 25 in bills of 40": [1500.0, 0.84, 25, 40, 1400],
        "470000 at rate 1050 with spread 30 in bills of 10000000000": [470000.0, 1050.0, 30, 10000000000, 0],
        "470000 at rate 0.00000009 with spread 30 in bills of 700": [470000.0, 0.00000009, 30, 700, 4017094016600],
        "425.33 at rate 0.0009 with spread 30 in bills of 700": [425.33, 0.0009, 30, 700, 363300]
    };
}
