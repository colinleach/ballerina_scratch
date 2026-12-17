# Instructions

Elena is the new quality manager of a newspaper factory.
As she has just arrived in the company, she has decided to review some of the processes in the factory to see what could be improved.
She found out that technicians are doing a lot of quality checks by hand.
She sees a good opportunity for automation, and asks you, a freelance developer, to write software to monitor some of the machines.

Your solution already declares the error types that you will need:

```ballerina
public type SensorBrokenError distinct error;

public type OverheatingDetail record {|
    int temperature;
|};

public type OverheatingError distinct error<OverheatingDetail>;

public type MachineDetail record {|
    string[] problems;
|};

public type MachineError distinct error<MachineDetail>;
```

## 1. Check the humidity level of the room

Your first mission is to monitor the humidity level of the production room.
A sensor reports the humidity of the room as a percentage.

Complete the `checkHumidity` function, which takes the humidity percentage, `humidity`.
If the humidity is above 70%, it returns an error, whose message includes the humidity.
Otherwise, it returns nil:

```ballerina
checkHumidity(60)
// => ()

checkHumidity(100)
// => error("humidity level too high: 100%")
```

The exact message is up to you, as long as it includes the humidity.

## 2. Check for overheating

Elena is very pleased with your first assignment, and asks you to monitor the temperature of the machines.
While chatting with a technician, Greg, you learn that if the temperature of a machine is above 500°C, the technicians start worrying about overheating.

The machine has a sensor that measures its internal temperature.
The sensor is very sensitive and often breaks, and then the technicians have to replace it.
You will later need to react differently to the two kinds of problem, so they need different kinds of error.

Complete the `checkTemperature` function, which takes the temperature, `temperature`:

- If the sensor is broken, the temperature is nil, and the function returns a `SensorBrokenError`.
- If the temperature is above 500°C, it returns an `OverheatingError`, with the temperature in its `temperature` detail.
- Otherwise, all is well, and it returns nil.

The messages of the errors are up to you.

```ballerina
checkTemperature(())
// => error SensorBrokenError("sensor is broken")

checkTemperature(800)
// => error OverheatingError("overheating detected", temperature = 800)

checkTemperature(500)
// => ()
```

## 3. Monitor the machine

Now you can put the checks together, to report how the machine is doing.

Complete the `monitorMachine` function, which takes the humidity, `humidity`, and the temperature, `temperature`.
It runs both checks, and makes a list of the problems they find, in this order:

- If the humidity check fails, the problem is `"humidity level check failed: h%"`, where `h` is the humidity.
- If the temperature check finds a broken sensor, the problem is `"sensor is broken"`.
- If the temperature check finds overheating, the problem is `"overheating detected: t °C"`, where `t` is the temperature.

If there are no problems, the function returns nil.
Otherwise, it returns a `MachineError`, with the list of problems as its `problems` detail.
Its message is up to you.

```ballerina
monitorMachine(42, 450)
// => ()

monitorMachine(82, 521)
// => error MachineError("machine check failed", problems = ["humidity level check failed: 82%", "overheating detected: 521 °C"])

monitorMachine(42, ())
// => error MachineError("machine check failed", problems = ["sensor is broken"])
```

## 4. Read the humidity from text

The humidity sensor in an older part of the factory sends its readings as text.

Complete the `readHumidity` function, which takes a reading, `text`, and returns the humidity as an `int`.
If the text is not a number, it returns the error from converting it.
If the humidity is too high, it returns the error from `checkHumidity`.

```ballerina
readHumidity("45")
// => 45

readHumidity("damp")
// => error("{ballerina/lang.int}NumberParsingError", message = "'string' value 'damp' cannot be converted to 'int'")

readHumidity("85")
// => error("humidity level too high: 85%")
```
