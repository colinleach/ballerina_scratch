public type SensorBrokenError distinct error;

public type OverheatingDetail record {|
    int temperature;
|};

public type OverheatingError distinct error<OverheatingDetail>;

public type MachineDetail record {|
    string[] problems;
|};

public type MachineError distinct error<MachineDetail>;

const int MAX_HUMIDITY = 70;
const int MAX_TEMPERATURE = 500;

public function checkHumidity(int humidity) returns error? {
    if humidity > MAX_HUMIDITY {
        return error("humidity level too high: " + humidity.toString() + "%");
    }
}

public function checkTemperature(int? temperature) returns error? {
    if temperature is () {
        return error SensorBrokenError("sensor is broken");
    }
    if temperature > MAX_TEMPERATURE {
        return error OverheatingError("overheating detected", temperature = temperature);
    }
}

public function monitorMachine(int humidity, int? temperature) returns MachineError? {
    string[] problems = [];

    error? humidityResult = checkHumidity(humidity);
    if humidityResult is error {
        problems.push("humidity level check failed: " + humidity.toString() + "%");
    }

    error? temperatureResult = checkTemperature(temperature);
    if temperatureResult is SensorBrokenError {
        problems.push("sensor is broken");
    } else if temperatureResult is OverheatingError {
        problems.push("overheating detected: " + temperatureResult.detail().temperature.toString() + " °C");
    }

    if problems.length() > 0 {
        return error MachineError("machine check failed", problems = problems);
    }
}

public function readHumidity(string text) returns int|error {
    int humidity = check int:fromString(text);
    check checkHumidity(humidity);
    return humidity;
}
