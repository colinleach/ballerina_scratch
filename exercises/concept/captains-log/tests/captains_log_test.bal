import ballerina/test;

// Each test calls the function many times, since its results are random.

// Task 1: Generate a random planet

@test:Config {groups: ["task-1"]}
function randomPlanetIsAPlanetClass() returns error? {
    string[] classes = ["D", "H", "J", "K", "L", "M", "N", "R", "T", "Y"];
    foreach int i in 0 ..< 1000 {
        string planet = check randomPlanet();
        test:assertTrue(classes.indexOf(planet) is int, "not a planet class: " + planet);
    }
}

@test:Config {groups: ["task-1"]}
function randomPlanetGivesEveryPlanetClass() returns error? {
    string[] classes = ["D", "H", "J", "K", "L", "M", "N", "R", "T", "Y"];
    string[] seen = [];
    foreach int i in 0 ..< 1000 {
        string planet = check randomPlanet();
        if seen.indexOf(planet) is () {
            seen.push(planet);
        }
    }
    test:assertEquals(seen.sort(), classes);
}

// Task 2: Generate a random starship registry number

@test:Config {groups: ["task-2"]}
function registryNumberStartsWithNcc() returns error? {
    foreach int i in 0 ..< 1000 {
        string registry = check randomShipRegistryNumber();
        test:assertTrue(registry.startsWith("NCC-"), "wrong prefix: " + registry);
    }
}

@test:Config {groups: ["task-2"]}
function registryNumberIsFrom1000To9999() returns error? {
    foreach int i in 0 ..< 1000 {
        string registry = check randomShipRegistryNumber();
        test:assertEquals(registry.length(), 8, "wrong length: " + registry);
        int number = check int:fromString(registry.substring(4));
        test:assertTrue(number >= 1000 && number <= 9999, "number out of range: " + registry);
    }
}

@test:Config {groups: ["task-2"]}
function registryNumbersAreSpreadOverTheRange() returns error? {
    int lowest = 10000;
    int highest = 0;
    foreach int i in 0 ..< 1000 {
        string registry = check randomShipRegistryNumber();
        int number = check int:fromString(registry.substring(4));
        lowest = int:min(lowest, number);
        highest = int:max(highest, number);
    }
    test:assertTrue(lowest < 1500, "no number below 1500");
    test:assertTrue(highest > 9500, "no number above 9500");
}

// Task 3: Generate a random stardate

@test:Config {groups: ["task-3"]}
function stardateIsFrom41000UpTo42000() {
    foreach int i in 0 ..< 1000 {
        float stardate = randomStardate();
        test:assertTrue(stardate >= 41000.0 && stardate < 42000.0, "stardate out of range: " + stardate.toString());
    }
}

@test:Config {groups: ["task-3"]}
function stardatesAreSpreadOverTheRange() {
    float lowest = 42000.0;
    float highest = 41000.0;
    foreach int i in 0 ..< 1000 {
        float stardate = randomStardate();
        lowest = float:min(lowest, stardate);
        highest = float:max(highest, stardate);
    }
    test:assertTrue(lowest < 41050.0, "no stardate below 41050.0");
    test:assertTrue(highest > 41950.0, "no stardate above 41950.0");
}

@test:Config {groups: ["task-3"]}
function stardatesHaveFractionalParts() {
    int whole = 0;
    foreach int i in 0 ..< 1000 {
        float stardate = randomStardate();
        if stardate == stardate.floor() {
            whole += 1;
        }
    }
    test:assertTrue(whole < 10, "too many stardates are whole numbers");
}

// Task 4: Generate a rounded stardate

@test:Config {groups: ["task-4"]}
function roundedStardateIsFrom41000To42000() returns error? {
    foreach int i in 0 ..< 1000 {
        float stardate = check randomRoundedStardate();
        test:assertTrue(stardate >= 41000.0 && stardate <= 42000.0, "stardate out of range: " + stardate.toString());
    }
}

@test:Config {groups: ["task-4"]}
function roundedStardateHasOneDecimalPlace() returns error? {
    foreach int i in 0 ..< 1000 {
        float stardate = check randomRoundedStardate();
        float tenths = stardate * 10.0;
        test:assertTrue(float:abs(tenths - tenths.round()) < 1.0e-6, "more than one decimal place: " + stardate.toString());
    }
}

@test:Config {groups: ["task-4"]}
function roundedStardatesHaveDifferentTenths() returns error? {
    int[] seen = [];
    foreach int i in 0 ..< 1000 {
        float stardate = check randomRoundedStardate();
        int tenth = <int>(stardate * 10.0) % 10;
        if seen.indexOf(tenth) is () {
            seen.push(tenth);
        }
    }
    test:assertEquals(seen.length(), 10, "not every digit after the decimal point appears");
}

@test:Config {groups: ["task-4"]}
function roundedStardatesAreSpreadOverTheRange() returns error? {
    float lowest = 42000.0;
    float highest = 41000.0;
    foreach int i in 0 ..< 1000 {
        float stardate = check randomRoundedStardate();
        lowest = float:min(lowest, stardate);
        highest = float:max(highest, stardate);
    }
    test:assertTrue(lowest < 41050.0, "no stardate below 41050.0");
    test:assertTrue(highest > 41950.0, "no stardate above 41950.0");
}

// Task 5: Pick some random starships

@test:Config {groups: ["task-5"]}
function picksTheNumberOfStarshipsNeeded() returns error? {
    string[] starships = ["NCC-5011", "NCC-1228", "NCC-7039", "NCC-3978", "NCC-1476"];
    foreach int needed in 0 ... 5 {
        string[] picked = check pickStarships(starships, needed);
        test:assertEquals(picked.length(), needed);
    }
}

@test:Config {groups: ["task-5"]}
function picksDifferentStarshipsFromTheList() returns error? {
    string[] starships = ["NCC-5011", "NCC-1228", "NCC-7039", "NCC-3978", "NCC-1476"];
    foreach int i in 0 ..< 200 {
        string[] picked = check pickStarships(starships, 3);
        string[] earlier = [];
        foreach string starship in picked {
            test:assertTrue(starships.indexOf(starship) is int, "not in the list: " + starship);
            test:assertTrue(earlier.indexOf(starship) is (), "picked twice: " + starship);
            earlier.push(starship);
        }
    }
}

@test:Config {groups: ["task-5"]}
function picksEveryStarshipSometimes() returns error? {
    string[] starships = ["NCC-5011", "NCC-1228", "NCC-7039", "NCC-3978", "NCC-1476"];
    string[] seen = [];
    foreach int i in 0 ..< 200 {
        string[] picked = check pickStarships(starships, 1);
        if seen.indexOf(picked[0]) is () {
            seen.push(picked[0]);
        }
    }
    test:assertEquals(seen.length(), 5, "some starships are never picked");
}

@test:Config {groups: ["task-5"]}
function picksAllStarshipsInAnyOrder() returns error? {
    string[] starships = ["NCC-5011", "NCC-1228", "NCC-7039", "NCC-3978", "NCC-1476"];
    string[] picked = check pickStarships(starships, 5);
    test:assertEquals(picked.sort(), starships.sort());
}

@test:Config {groups: ["task-5"]}
function leavesTheListOfStarshipsUnchanged() returns error? {
    string[] starships = ["NCC-5011", "NCC-1228", "NCC-7039", "NCC-3978", "NCC-1476"];
    _ = check pickStarships(starships, 3);
    test:assertEquals(starships, ["NCC-5011", "NCC-1228", "NCC-7039", "NCC-3978", "NCC-1476"]);
}
