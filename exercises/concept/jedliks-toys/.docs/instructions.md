# Instructions

In this exercise, you will be organizing races between various types of remote-controlled cars.
Each car has its own speed and battery drain.

Cars start with a full battery, at 100%.
Each time you drive a car with the remote control, it covers its speed in meters, and its battery goes down by its battery drain, in percent.

If a car's battery is below its battery drain, the car cannot be driven any more.

The remote-controlled car has a fancy LED display that shows two pieces of information:

- the total distance it has driven, as `"Driven <METERS> meters"`;
- the remaining battery charge, as `"Battery at <PERCENTAGE>%"`.

Each race track has its own distance.
A car is tested by checking whether it can finish a track without running out of battery.

The stub declares a `Car` class, with an initializer and a method for each task.
You will need to add its fields.

## 1. Create a car

Implement the `Car` class's `init` method, which takes the car's speed and its battery drain, both `int`.
Store them, along with the battery, which starts at 100, and the distance driven, which starts at 0, in private fields of the car.
`init` returns `error?`, but leave the error for task 4: for now, return nothing.

Then implement the `displayDistance` and `displayBattery` methods, which take no arguments, and return the car's display text, a `string`.

```ballerina
Car car = check new (5, 2);
car.displayDistance() // => "Driven 0 meters"
car.displayBattery()  // => "Battery at 100%"
```

## 2. Drive the car

Implement the `drive` method, which takes no arguments.
It adds the car's speed to the distance driven, and takes the battery drain away from the battery.

If the battery is below the battery drain, the car cannot be driven: `drive` returns an error with the message `"Not enough battery"`, and changes nothing.

```ballerina
Car car = check new (5, 2);
check car.drive();
car.displayDistance() // => "Driven 5 meters"
car.displayBattery()  // => "Battery at 98%"
```

## 3. Check if a car can finish a race

Implement the `canFinish` method, which takes the distance of a track, an `int`.
It returns `true` if the car can drive at least that distance with its remaining battery, and `false` if it cannot, as a `boolean`.
It does not drive the car.

```ballerina
Car car = check new (5, 2);
car.canFinish(100) // => true
car.canFinish(251) // => false
```

## 4. Reject impossible cars

A car whose speed or battery drain is zero or negative makes no sense.

Change `init` to return an error with the message `"Speed must be positive"` if the speed is zero or negative.
Otherwise, if the battery drain is zero or negative, it returns an error with the message `"Battery drain must be positive"`.

```ballerina
Car|error car = new (0, 2);
// car is an error, with the message "Speed must be positive"
```
