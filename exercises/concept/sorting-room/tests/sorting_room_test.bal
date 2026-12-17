import ballerina/test;

// Task 1: Describe simple numbers

@test:Config {groups: ["task-1"], dataProvider: describeNumberCases}
function describeNumberTest(int|float number, string expected) {
    test:assertEquals(describeNumber(number), expected);
}

function describeNumberCases() returns map<[int|float, string]> {
    return {
        "a positive integer": [7, "This is the number 7.0"],
        "zero": [0, "This is the number 0.0"],
        "a negative integer": [-4, "This is the number -4.0"],
        "a float with one decimal place": [3.2, "This is the number 3.2"],
        "a float rounded to one decimal place": [-12.345, "This is the number -12.3"],
        "a float that is a whole number": [20.0, "This is the number 20.0"]
    };
}

// Task 2: Describe a number box

@test:Config {groups: ["task-2"], dataProvider: describeNumberBoxCases}
function describeNumberBoxTest(int|float number, string expected) {
    NumberBox box = {number};
    test:assertEquals(describeNumberBox(box), expected);
}

function describeNumberBoxCases() returns map<[int|float, string]> {
    return {
        "an integer": [12, "This is a box containing the number 12.0"],
        "a negative integer": [-3, "This is a box containing the number -3.0"],
        "a float": [4.1, "This is a box containing the number 4.1"],
        "a float rounded to one decimal place": [12.345, "This is a box containing the number 12.3"]
    };
}

// Task 3: Extract the number from a fancy number box

@test:Config {groups: ["task-3"], dataProvider: extractFancyNumberCases}
function extractFancyNumberTest(string fancyNumber, int expected) {
    FancyNumberBox box = {fancyNumber};
    test:assertEquals(extractFancyNumber(box), expected);
}

function extractFancyNumberCases() returns map<[string, int]> {
    return {
        "a number": ["10", 10],
        "a negative number": ["-7", -7],
        "zero": ["0", 0],
        "not a number": ["ten", 0],
        "an empty string": ["", 0],
        "a number with a decimal point": ["4.5", 0]
    };
}

// Task 4: Describe a fancy number box

@test:Config {groups: ["task-4"], dataProvider: describeFancyNumberBoxCases}
function describeFancyNumberBoxTest(string fancyNumber, string expected) {
    FancyNumberBox box = {fancyNumber};
    test:assertEquals(describeFancyNumberBox(box), expected);
}

function describeFancyNumberBoxCases() returns map<[string, string]> {
    return {
        "a number": ["10", "This is a fancy box containing the number 10.0"],
        "a negative number": ["-2", "This is a fancy box containing the number -2.0"],
        "not a number": ["four", "This is a fancy box containing the number 0.0"]
    };
}

// Task 5: Describe anything

@test:Config {groups: ["task-5"]}
function describeAnythingWithAnInteger() {
    test:assertEquals(describeAnything(42), "This is the number 42.0");
}

@test:Config {groups: ["task-5"]}
function describeAnythingWithAFloat() {
    test:assertEquals(describeAnything(-12.345), "This is the number -12.3");
}

@test:Config {groups: ["task-5"]}
function describeAnythingWithANumberBox() {
    NumberBox box = {number: 12.345};
    test:assertEquals(describeAnything(box), "This is a box containing the number 12.3");
}

@test:Config {groups: ["task-5"]}
function describeAnythingWithAFancyNumberBox() {
    FancyNumberBox box = {fancyNumber: "10"};
    test:assertEquals(describeAnything(box), "This is a fancy box containing the number 10.0");
}

@test:Config {groups: ["task-5"]}
function describeAnythingWithAFancyNumberBoxOfText() {
    FancyNumberBox box = {fancyNumber: "four"};
    test:assertEquals(describeAnything(box), "This is a fancy box containing the number 0.0");
}

@test:Config {groups: ["task-5"]}
function describeAnythingWithAString() {
    test:assertEquals(describeAnything("some string"), "Return to sender");
}

@test:Config {groups: ["task-5"]}
function describeAnythingWithABoolean() {
    test:assertEquals(describeAnything(true), "Return to sender");
}

@test:Config {groups: ["task-5"]}
function describeAnythingWithNil() {
    test:assertEquals(describeAnything(()), "Return to sender");
}

@test:Config {groups: ["task-5"]}
function describeAnythingWithAnArrayOfNumbers() {
    test:assertEquals(describeAnything([1, 2, 3]), "Return to sender");
}
