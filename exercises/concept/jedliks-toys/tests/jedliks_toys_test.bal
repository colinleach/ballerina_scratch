import ballerina/test;

// Task 1: Create a car

@test:Config {groups: ["task-1"]}
function newCarHasDrivenNoDistance() returns error? {
    Car car = check new (5, 2);
    test:assertEquals(car.displayDistance(), "Driven 0 meters");
}

@test:Config {groups: ["task-1"]}
function newCarHasFullBattery() returns error? {
    Car car = check new (5, 2);
    test:assertEquals(car.displayBattery(), "Battery at 100%");
}

@test:Config {groups: ["task-1"]}
function newFastCarHasFullBattery() returns error? {
    Car car = check new (20, 10);
    test:assertEquals(car.displayBattery(), "Battery at 100%");
}

// Task 2: Drive the car

@test:Config {groups: ["task-2"]}
function drivingOnceCoversSpeedInMeters() returns error? {
    Car car = check new (5, 2);
    check car.drive();
    test:assertEquals(car.displayDistance(), "Driven 5 meters");
}

@test:Config {groups: ["task-2"]}
function drivingOnceDrainsBattery() returns error? {
    Car car = check new (5, 2);
    check car.drive();
    test:assertEquals(car.displayBattery(), "Battery at 98%");
}

@test:Config {groups: ["task-2"]}
function drivingThreeTimesAddsUp() returns error? {
    Car car = check new (5, 2);
    check car.drive();
    check car.drive();
    check car.drive();
    test:assertEquals(car.displayDistance(), "Driven 15 meters");
    test:assertEquals(car.displayBattery(), "Battery at 94%");
}

@test:Config {groups: ["task-2"]}
function drivingCanUseTheLastOfTheBattery() returns error? {
    Car car = check new (5, 50);
    check car.drive();
    check car.drive();
    test:assertEquals(car.displayBattery(), "Battery at 0%");
}

@test:Config {groups: ["task-2"]}
function drivingWithLowBatteryIsAnError() returns error? {
    Car car = check new (5, 40);
    check car.drive();
    check car.drive();
    error? result = car.drive();
    if result is error {
        test:assertEquals(result.message(), "Not enough battery");
    } else {
        test:assertFail("drive() should return an error when the battery is too low");
    }
}

@test:Config {groups: ["task-2"]}
function drivingWithLowBatteryChangesNothing() returns error? {
    Car car = check new (5, 40);
    check car.drive();
    check car.drive();
    test:assertTrue(car.drive() is error);
    test:assertEquals(car.displayDistance(), "Driven 10 meters");
    test:assertEquals(car.displayBattery(), "Battery at 20%");
}

// Task 3: Check if a car can finish a race

@test:Config {groups: ["task-3"]}
function carWithFullBatteryCanFinish() returns error? {
    Car car = check new (5, 2);
    test:assertTrue(car.canFinish(100));
}

@test:Config {groups: ["task-3"]}
function carCanFinishTrackExactly() returns error? {
    Car car = check new (5, 2);
    test:assertTrue(car.canFinish(250));
}

@test:Config {groups: ["task-3"]}
function carCannotFinishTrackTooLong() returns error? {
    Car car = check new (5, 2);
    test:assertFalse(car.canFinish(251));
}

@test:Config {groups: ["task-3"]}
function carWithLowBatteryCannotFinish() returns error? {
    Car car = check new (3, 3);
    foreach int i in 0 ..< 13 {
        check car.drive();
    }
    test:assertFalse(car.canFinish(100));
}

@test:Config {groups: ["task-3"]}
function carWithPartialBatteryCanFinish() returns error? {
    Car car = check new (5, 2);
    foreach int i in 0 ..< 30 {
        check car.drive();
    }
    test:assertTrue(car.canFinish(100));
}

// Task 4: Reject impossible cars

@test:Config {groups: ["task-4"]}
function rejectsZeroSpeed() {
    Car|error car = new (0, 2);
    if car is error {
        test:assertEquals(car.message(), "Speed must be positive");
    } else {
        test:assertFail("new Car(0, 2) should be an error");
    }
}

@test:Config {groups: ["task-4"]}
function rejectsNegativeBatteryDrain() {
    Car|error car = new (5, -1);
    if car is error {
        test:assertEquals(car.message(), "Battery drain must be positive");
    } else {
        test:assertFail("new Car(5, -1) should be an error");
    }
}

@test:Config {groups: ["task-4"]}
function rejectsZeroBatteryDrain() {
    Car|error car = new (5, 0);
    if car is error {
        test:assertEquals(car.message(), "Battery drain must be positive");
    } else {
        test:assertFail("new Car(5, 0) should be an error");
    }
}

@test:Config {groups: ["task-4"]}
function checksSpeedBeforeBatteryDrain() {
    Car|error car = new (-3, 0);
    if car is error {
        test:assertEquals(car.message(), "Speed must be positive");
    } else {
        test:assertFail("new Car(-3, 0) should be an error");
    }
}
