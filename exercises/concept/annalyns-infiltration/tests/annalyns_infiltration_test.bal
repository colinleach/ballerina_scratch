import ballerina/test;

// Task 1: Check if the 'Fast Attack' option should be shown

@test:Config {groups: ["task-1"]}
function cannotFastAttackWhenKnightIsAwake() {
    test:assertFalse(canDoFastAttack(true));
}

@test:Config {groups: ["task-1"]}
function canFastAttackWhenKnightIsAsleep() {
    test:assertTrue(canDoFastAttack(false));
}

// Task 2: Check if the 'Spy' option should be shown

@test:Config {groups: ["task-2"], dataProvider: spyOptionCases}
function spyOption(boolean knightIsAwake, boolean archerIsAwake, boolean prisonerIsAwake, boolean expected) {
    test:assertEquals(canSpy(knightIsAwake, archerIsAwake, prisonerIsAwake), expected);
}

function spyOptionCases() returns map<[boolean, boolean, boolean, boolean]> {
    return {
        "nobody awake": [false, false, false, false],
        "prisoner awake": [false, false, true, true],
        "archer awake": [false, true, false, true],
        "archer and prisoner awake": [false, true, true, true],
        "knight awake": [true, false, false, true],
        "knight and prisoner awake": [true, false, true, true],
        "knight and archer awake": [true, true, false, true],
        "everyone awake": [true, true, true, true]
    };
}

// Task 3: Check if the 'Signal Prisoner' option should be shown

@test:Config {groups: ["task-3"], dataProvider: signalPrisonerOptionCases}
function signalPrisonerOption(boolean archerIsAwake, boolean prisonerIsAwake, boolean expected) {
    test:assertEquals(canSignalPrisoner(archerIsAwake, prisonerIsAwake), expected);
}

function signalPrisonerOptionCases() returns map<[boolean, boolean, boolean]> {
    return {
        "nobody awake": [false, false, false],
        "prisoner awake": [false, true, true],
        "archer awake": [true, false, false],
        "archer and prisoner awake": [true, true, false]
    };
}

// Task 4: Check if the 'Free Prisoner' option should be shown

@test:Config {groups: ["task-4"], dataProvider: freePrisonerOptionCases}
function freePrisonerOption(boolean knightIsAwake, boolean archerIsAwake, boolean prisonerIsAwake, boolean petDogIsPresent, boolean expected) {
    test:assertEquals(canFreePrisoner(knightIsAwake, archerIsAwake, prisonerIsAwake, petDogIsPresent), expected);
}

function freePrisonerOptionCases() returns map<[boolean, boolean, boolean, boolean, boolean]> {
    return {
        "nobody awake without dog": [false, false, false, false, false],
        "nobody awake with dog": [false, false, false, true, true],
        "prisoner awake without dog": [false, false, true, false, true],
        "prisoner awake with dog": [false, false, true, true, true],
        "archer awake without dog": [false, true, false, false, false],
        "archer awake with dog": [false, true, false, true, false],
        "archer and prisoner awake without dog": [false, true, true, false, false],
        "archer and prisoner awake with dog": [false, true, true, true, false],
        "knight awake without dog": [true, false, false, false, false],
        "knight awake with dog": [true, false, false, true, true],
        "knight and prisoner awake without dog": [true, false, true, false, false],
        "knight and prisoner awake with dog": [true, false, true, true, true],
        "knight and archer awake without dog": [true, true, false, false, false],
        "knight and archer awake with dog": [true, true, false, true, false],
        "everyone awake without dog": [true, true, true, false, false],
        "everyone awake with dog": [true, true, true, true, false]
    };
}
