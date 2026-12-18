# Instructions

Jen is working in the sorting room of a large factory.
The sorting room has to process anything that comes into it, by giving it a label.
Jen is responsible for things that were sorted in advance as numbers, and she needs a program to help her label them.

Your solution already has two record types, for the two kinds of box that Jen receives:

```ballerina
public type NumberBox record {|
    int|float number;
|};

public type FancyNumberBox record {|
    string fancyNumber;
|};
```

Jen writes every number with exactly one digit after the decimal point, whether it is an `int` or a `float`.
The `toFixedString` function of the `float` module does this for a `float`: `x.toFixedString(1)` gives `x` with one decimal place, rounded to the nearest, with a value exactly halfway rounded to an even digit.

## 1. Describe simple numbers

Complete the `describeNumber` function, which takes a number, `number`, that is either an `int` or a `float`.
It returns a description of the number:

```ballerina
describeNumber(-12.345)
// => "This is the number -12.3"

describeNumber(2)
// => "This is the number 2.0"
```

## 2. Describe a number box

Complete the `describeNumberBox` function, which takes a `NumberBox`, `box`, and returns a description of it:

```ballerina
describeNumberBox({number: 12})
// => "This is a box containing the number 12.0"
```

## 3. Extract the number from a fancy number box

A `FancyNumberBox` holds its number as a string.

Complete the `extractFancyNumber` function, which takes a `FancyNumberBox`, `box`, and returns its number as an `int`.
If the string does not hold an integer, it returns `0`:

```ballerina
extractFancyNumber({fancyNumber: "10"})
// => 10

extractFancyNumber({fancyNumber: "ten"})
// => 0
```

## 4. Describe a fancy number box

Complete the `describeFancyNumberBox` function, which takes a `FancyNumberBox`, `box`, and returns a description of it, using the number that `extractFancyNumber` gives:

```ballerina
describeFancyNumberBox({fancyNumber: "10"})
// => "This is a fancy box containing the number 10.0"

describeFancyNumberBox({fancyNumber: "four"})
// => "This is a fancy box containing the number 0.0"
```

## 5. Describe anything

This is the main function that Jen needs.

Complete the `describeAnything` function, which takes anything at all, `item`, of type `anydata`, and returns its description, using the functions of the earlier tasks:

- an `int` or a `float` is described as in task 1;
- a `NumberBox` as in task 2;
- a `FancyNumberBox` as in task 4;
- anything else gets the label `"Return to sender"`, so that Jen can send it back where it came from.

```ballerina
describeAnything(12.345)
// => "This is the number 12.3"

describeAnything("some string")
// => "Return to sender"
```
