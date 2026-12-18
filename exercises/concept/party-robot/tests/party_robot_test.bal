import ballerina/test;

// Task 1: Welcome a new guest to the party

@test:Config {groups: ["task-1"]}
function welcomesChristiane() {
    test:assertEquals(welcome("Christiane"), "Welcome to my party, Christiane!");
}

@test:Config {groups: ["task-1"]}
function welcomesChihiro() {
    test:assertEquals(welcome("Chihiro"), "Welcome to my party, Chihiro!");
}

@test:Config {groups: ["task-1"]}
function welcomesGuestWithNonAsciiName() {
    test:assertEquals(welcome("Xuân Jing"), "Welcome to my party, Xuân Jing!");
}

@test:Config {groups: ["task-1"]}
function welcomesGuestWithLongName() {
    test:assertEquals(welcome("Akachi Chikondi"), "Welcome to my party, Akachi Chikondi!");
}

// Task 2: Welcome a new guest to the party whose birthday is today

@test:Config {groups: ["task-2"]}
function wishesFrankHappyBirthday() {
    test:assertEquals(happyBirthday("Frank", 58), "Happy birthday Frank! You are now 58 years old!");
}

@test:Config {groups: ["task-2"]}
function wishesChihiroHappyBirthday() {
    test:assertEquals(happyBirthday("Chihiro", 61), "Happy birthday Chihiro! You are now 61 years old!");
}

@test:Config {groups: ["task-2"]}
function wishesGuestWithNonAsciiNameHappyBirthday() {
    test:assertEquals(happyBirthday("Xuân Jing", 17), "Happy birthday Xuân Jing! You are now 17 years old!");
}

@test:Config {groups: ["task-2"]}
function wishesCentenarianHappyBirthday() {
    test:assertEquals(happyBirthday("Renée", 100), "Happy birthday Renée! You are now 100 years old!");
}

// Task 3: Give directions

@test:Config {groups: ["task-3"]}
function givesDirectionsFromTheExample() {
    test:assertEquals(assignTable("Christiane", 27, "Frank", "on the left", 23.7834298),
            "Welcome to my party, Christiane!\n"
            + "You have been assigned to table 027. Your table is on the left, exactly 23.8 meters from here.\n"
            + "You will be sitting next to Frank.");
}

@test:Config {groups: ["task-3"]}
function givesDirectionsWithTwoDigitTable() {
    test:assertEquals(assignTable("Chihiro", 22, "Akachi Chikondi", "straight ahead", 9.2394381),
            "Welcome to my party, Chihiro!\n"
            + "You have been assigned to table 022. Your table is straight ahead, exactly 9.2 meters from here.\n"
            + "You will be sitting next to Akachi Chikondi.");
}

@test:Config {groups: ["task-3"]}
function givesDirectionsWithOneDigitTable() {
    test:assertEquals(assignTable("Xuân Jing", 4, "Renée", "by the façade", 23.470103),
            "Welcome to my party, Xuân Jing!\n"
            + "You have been assigned to table 004. Your table is by the façade, exactly 23.5 meters from here.\n"
            + "You will be sitting next to Renée.");
}

@test:Config {groups: ["task-3"]}
function givesDirectionsWithThreeDigitTable() {
    test:assertEquals(assignTable("Paula", 101, "Chioma", "on the right", 100.0),
            "Welcome to my party, Paula!\n"
            + "You have been assigned to table 101. Your table is on the right, exactly 100.0 meters from here.\n"
            + "You will be sitting next to Chioma.");
}

@test:Config {groups: ["task-3"]}
function givesDirectionsToNearbyTable() {
    test:assertEquals(assignTable("Christiane", 7, "Frank", "on the left", 0.04),
            "Welcome to my party, Christiane!\n"
            + "You have been assigned to table 007. Your table is on the left, exactly 0.0 meters from here.\n"
            + "You will be sitting next to Frank.");
}

@test:Config {groups: ["task-3"]}
function givesDistanceRoundedUpToWholeNumber() {
    test:assertEquals(assignTable("Frank", 58, "Paula", "by the window", 9.96),
            "Welcome to my party, Frank!\n"
            + "You have been assigned to table 058. Your table is by the window, exactly 10.0 meters from here.\n"
            + "You will be sitting next to Paula.");
}
