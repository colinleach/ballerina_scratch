# Instructions

In this exercise you will organize races between various types of remote-controlled cars.
Each car has its own speed and battery drain characteristics.

Cars start with full (100%) batteries.
Each time you drive the car using the remote control, it covers the car's speed in meters, and its battery percentage goes down by its battery drain.
If a car's battery is below its battery drain percentage, you cannot drive the car any more.

Each race track has its own distance.
Cars are tested by checking whether they can finish the track without running out of battery.

## 1. Create a remote-controlled car

Add these four `int` fields to the `Car` record type in your solution:

- `speed`
- `batteryDrain`
- `battery`
- `distance`, the number of meters the car has driven

Then complete the `newCar` function, which takes the speed of the car in meters, `speed`, and its battery drain percentage, `batteryDrain`.
It returns a new `Car`, with a full battery, that has not driven anywhere yet:

```ballerina
newCar(5, 2)
// => {speed: 5, batteryDrain: 2, battery: 100, distance: 0}
```

## 2. Create a race track

Add an `int` field, `distance`, to the `Track` record type.

Then complete the `newTrack` function, which takes the track's distance in meters, `distance`, and returns a new `Track`:

```ballerina
newTrack(800)
// => {distance: 800}
```

## 3. Drive the car

Complete the `drive` function, which takes a car, `car`, and drives it once: the car's distance goes up by its speed, and its battery goes down by its battery drain.
If the battery is below the battery drain, the car does not move, and nothing changes.

The function changes the car it is given, then returns it:

```ballerina
drive(newCar(5, 2))
// => {speed: 5, batteryDrain: 2, battery: 98, distance: 5}
```

## 4. Check if a remote-controlled car can finish a race

To finish a race, a car has to be able to drive the track's distance before its battery runs out.

Complete the `canFinish` function, which takes a car, `car`, and a track, `track`.
It returns `true` if the car can finish the race, and `false` otherwise.

The car is at the start line, and its battery is not necessarily full.
The distance it has driven before the race does not count.

```ballerina
canFinish(newCar(5, 2), newTrack(100))
// => true
```
