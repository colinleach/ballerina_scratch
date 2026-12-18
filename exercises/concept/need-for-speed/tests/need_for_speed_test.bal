import ballerina/test;

// Builds a Car from its fields at run time, so that this file compiles before the Car type has its fields.
function testCar(map<int> fields) returns Car {
    return checkpanic fields.cloneWithType();
}

// Task 1: Create a remote controlled car

@test:Config {groups: ["task-1"], dataProvider: newCarCases}
function newCarTest(int speed, int batteryDrain, map<int> expected) {
    test:assertEquals(newCar(speed, batteryDrain), expected);
}

function newCarCases() returns map<[int, int, map<int>]> {
    return {
        "speed 5 and drain 2": [5, 2, {speed: 5, batteryDrain: 2, battery: 100, distance: 0}],
        "speed 12 and drain 7": [12, 7, {speed: 12, batteryDrain: 7, battery: 100, distance: 0}]
    };
}

// Task 2: Create a race track

@test:Config {groups: ["task-2"], dataProvider: newTrackCases}
function newTrackTest(int distance, map<int> expected) {
    test:assertEquals(newTrack(distance), expected);
}

function newTrackCases() returns map<[int, map<int>]> {
    return {
        "a long track": [800, {distance: 800}],
        "a short track": [360, {distance: 360}]
    };
}

// Task 3: Drive the car

@test:Config {groups: ["task-3"], dataProvider: driveCases}
function driveTest(map<int> car, map<int> expected) {
    test:assertEquals(drive(testCar(car)), expected);
}

function driveCases() returns map<[map<int>, map<int>]> {
    return {
        "full battery": [
            {speed: 5, batteryDrain: 2, battery: 100, distance: 0},
            {speed: 5, batteryDrain: 2, battery: 98, distance: 5}
        ],
        "exactly enough battery": [
            {speed: 18, batteryDrain: 10, battery: 10, distance: 0},
            {speed: 18, batteryDrain: 10, battery: 0, distance: 18}
        ],
        "battery below the drain": [
            {speed: 5, batteryDrain: 7, battery: 3, distance: 0},
            {speed: 5, batteryDrain: 7, battery: 3, distance: 0}
        ],
        "battery one below the drain": [
            {speed: 5, batteryDrain: 5, battery: 4, distance: 0},
            {speed: 5, batteryDrain: 5, battery: 4, distance: 0}
        ],
        "some distance driven and battery drained": [
            {speed: 5, batteryDrain: 3, battery: 2, distance: 1},
            {speed: 5, batteryDrain: 3, battery: 2, distance: 1}
        ],
        "some distance driven and full battery": [
            {speed: 5, batteryDrain: 3, battery: 100, distance: 1},
            {speed: 5, batteryDrain: 3, battery: 97, distance: 6}
        ]
    };
}

@test:Config {groups: ["task-3"]}
function driveANewCarTwice() {
    test:assertEquals(drive(drive(newCar(5, 2))), {speed: 5, batteryDrain: 2, battery: 96, distance: 10});
}

// Task 4: Check if a remote controlled car can finish a race

@test:Config {groups: ["task-4"], dataProvider: canFinishCases}
function canFinishTest(map<int> car, int trackDistance, boolean expected) {
    test:assertEquals(canFinish(testCar(car), newTrack(trackDistance)), expected);
}

function canFinishCases() returns map<[map<int>, int, boolean]> {
    return {
        "easily": [{speed: 5, batteryDrain: 2, battery: 100, distance: 20}, 30, true],
        "just as the battery is drained": [{speed: 5, batteryDrain: 5, battery: 100, distance: 20}, 100, true],
        "not at all": [{speed: 2, batteryDrain: 6, battery: 100, distance: 5}, 80, false],
        "with a partly drained battery": [{speed: 2, batteryDrain: 3, battery: 25, distance: 0}, 16, true],
        "not with a partly drained battery": [{speed: 2, batteryDrain: 3, battery: 25, distance: 0}, 24, false],
        "from the instructions": [{speed: 5, batteryDrain: 2, battery: 100, distance: 0}, 100, true]
    };
}
