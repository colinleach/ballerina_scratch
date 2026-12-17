# Instructions

Once there was an eccentric programmer living in a strange house with barred windows.
One day they accepted a job from an online job board to build a party robot.
The robot is supposed to greet people and help them to their seats.
The first edition was very technical, and showed the programmer's lack of human interaction.
Some of that also made it into the next edition.

## 1. Welcome a new guest to the party

Implement the `welcome` function, which takes the name of a guest, and returns a welcome message:

```ballerina
welcome("Christiane")
// => "Welcome to my party, Christiane!"
```

## 2. Welcome a new guest to the party whose birthday is today

Implement the `happyBirthday` function, which takes the name and the age of a guest, and returns a birthday message.
Unfortunately, the programmer is a bit of a show-off, so the robot has to show that it knows every guest's age.

```ballerina
happyBirthday("Frank", 58)
// => "Happy birthday Frank! You are now 58 years old!"
```

## 3. Give directions

Implement the `assignTable` function, which welcomes a guest and gives them directions to their seat.
It takes five arguments:

- the name of the new guest, a `string`;
- the table number, an `int`;
- the name of the guest's seatmate, a `string`;
- the direction to the table, a `string`;
- the distance to the table in meters, a `float`.

It returns a message of three lines, separated by new line characters, `"\n"`: the welcome message from task 1, then the table, the direction and the distance, then the seatmate.
There is no new line at the end.

The robot always gives the table number with 3 digits.
A number with fewer digits gets leading zeros, so 3 becomes `003`.
The robot also gives the distance to the table, but with only one digit after the decimal point.

```ballerina
assignTable("Christiane", 27, "Frank", "on the left", 23.7834298)
// => "Welcome to my party, Christiane!\nYou have been assigned to table 027. Your table is on the left, exactly 23.8 meters from here.\nYou will be sitting next to Frank."
```

Printed, that message is:

```text
Welcome to my party, Christiane!
You have been assigned to table 027. Your table is on the left, exactly 23.8 meters from here.
You will be sitting next to Frank.
```
