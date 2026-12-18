import ballerina/test;

// Task 1: Check the humidity level of the room

@test:Config {groups: ["task-1"]}
function humidityBelowTheLimitPasses() {
    test:assertEquals(checkHumidity(53), ());
}

@test:Config {groups: ["task-1"]}
function humidityAtTheLimitPasses() {
    test:assertEquals(checkHumidity(70), ());
}

@test:Config {groups: ["task-1"]}
function humidityAboveTheLimitFails() {
    error? result = checkHumidity(80);
    if result is () {
        test:assertFail("expected an error for a humidity of 80%");
    } else {
        test:assertTrue(result.message().includes("80"), "the message should include the humidity, 80");
    }
}

@test:Config {groups: ["task-1"]}
function humidityJustAboveTheLimitFails() {
    test:assertTrue(checkHumidity(71) is error, "expected an error for a humidity of 71%");
}

// Task 2: Check for overheating

@test:Config {groups: ["task-2"]}
function normalTemperaturePasses() {
    test:assertEquals(checkTemperature(200), ());
}

@test:Config {groups: ["task-2"]}
function temperatureAtTheLimitPasses() {
    test:assertEquals(checkTemperature(500), ());
}

@test:Config {groups: ["task-2"]}
function brokenSensorGivesSensorBrokenError() {
    test:assertTrue(checkTemperature(()) is SensorBrokenError, "expected a SensorBrokenError");
}

@test:Config {groups: ["task-2"]}
function overheatingGivesOverheatingError() {
    error? result = checkTemperature(501);
    if result is OverheatingError {
        test:assertEquals(result.detail().temperature, 501);
    } else {
        test:assertFail("expected an OverheatingError");
    }
}

@test:Config {groups: ["task-2"]}
function overheatingIsNotSensorBrokenError() {
    test:assertFalse(checkTemperature(800) is SensorBrokenError, "an overheating machine does not have a broken sensor");
}

// Task 3: Monitor the machine

@test:Config {groups: ["task-3"]}
function machineWithNoProblems() {
    test:assertEquals(monitorMachine(53, 200), ());
}

@test:Config {groups: ["task-3"], dataProvider: monitorMachineCases}
function machineWithProblems(int humidity, int? temperature, string[] expected) {
    MachineError? result = monitorMachine(humidity, temperature);
    if result is () {
        test:assertFail("expected a MachineError");
    } else {
        test:assertEquals(result.detail().problems, expected);
    }
}

function monitorMachineCases() returns map<[int, int?, string[]]> {
    return {
        "humidity too high": [80, 220, ["humidity level check failed: 80%"]],
        "sensor broken": [52, (), ["sensor is broken"]],
        "overheating": [21, 540, ["overheating detected: 540 °C"]],
        "humidity too high and sensor broken": [100, (), ["humidity level check failed: 100%", "sensor is broken"]],
        "humidity too high and overheating": [93, 521, ["humidity level check failed: 93%", "overheating detected: 521 °C"]],
        "example with humidity too high and overheating": [82, 521, ["humidity level check failed: 82%", "overheating detected: 521 °C"]],
        "example with sensor broken": [42, (), ["sensor is broken"]]
    };
}

@test:Config {groups: ["task-3"]}
function machineWithNoProblemsFromExample() {
    test:assertEquals(monitorMachine(42, 450), ());
}

// Task 4: Read the humidity from text

@test:Config {groups: ["task-4"]}
function readAcceptableHumidity() {
    test:assertEquals(readHumidity("45"), 45);
}

@test:Config {groups: ["task-4"]}
function readHumidityThatIsNotANumber() {
    test:assertTrue(readHumidity("damp") is error, "expected an error for text that is not a number");
}

@test:Config {groups: ["task-4"]}
function readHumidityThatIsTooHigh() {
    int|error result = readHumidity("85");
    if result is int {
        test:assertFail("expected an error for a humidity of 85%");
    } else {
        test:assertTrue(result.message().includes("85"), "the message should include the humidity, 85");
    }
}
