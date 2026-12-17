import ballerina/test;

// Task 1: Determine the total number of birds that you counted so far

@test:Config {groups: ["task-1"], dataProvider: totalBirdCountCases}
function totalBirdCountTest(int[] birdsPerDay, int expected) {
    test:assertEquals(totalBirdCount(birdsPerDay), expected);
}

function totalBirdCountCases() returns map<[int[], int]> {
    return {
        "one week": [[9, 0, 8, 4, 5, 1, 3], 30],
        "a single day": [[2], 2],
        "no days": [[], 0],
        "a long list": [[2, 8, 4, 1, 3, 5, 0, 4, 1, 6, 0, 3, 0, 1, 5, 4, 1, 1, 2, 6], 57],
        "from the instructions": [[2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1], 34]
    };
}

// Task 2: Calculate the number of visiting birds in a specific week

@test:Config {groups: ["task-2"], dataProvider: birdsInWeekCases}
function birdsInWeekTest(int[] birdsPerDay, int week, int expected) {
    test:assertEquals(birdsInWeek(birdsPerDay, week), expected);
}

function birdsInWeekCases() returns map<[int[], int, int]> {
    return {
        "the first week": [[3, 0, 5, 1, 0, 4, 1, 0, 3, 4, 3, 0, 8, 0], 1, 14],
        "a week in the middle of the log": [[4, 7, 3, 2, 1, 1, 2, 0, 2, 3, 2, 7, 1, 3, 0, 6, 5, 3, 7, 2, 3], 2, 18],
        "the last week of the log": [[4, 7, 3, 2, 1, 1, 2, 0, 2, 3, 2, 7, 1, 3, 0, 6, 5, 3, 7, 2, 3], 3, 26],
        "only one week": [[3, 0, 3, 3, 2, 1, 0], 1, 12],
        "from the instructions": [[2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1], 2, 12]
    };
}

// Task 3: Check for a day without birds

@test:Config {groups: ["task-3"], dataProvider: hasDayWithoutBirdsCases}
function hasDayWithoutBirdsTest(int[] birdsPerDay, boolean expected) {
    test:assertEquals(hasDayWithoutBirds(birdsPerDay), expected);
}

function hasDayWithoutBirdsCases() returns map<[int[], boolean]> {
    return {
        "a day without birds in the middle": [[2, 5, 0, 7, 4, 1], true],
        "no day without birds": [[4, 5, 9, 10, 9, 4, 3], false],
        "a day without birds at the start": [[0, 2, 1], true],
        "a day without birds at the end": [[3, 1, 0], true],
        "several days without birds": [[0, 0, 3, 0], true],
        "no days": [[], false]
    };
}

// Task 4: Fix a counting mistake

@test:Config {groups: ["task-4"], dataProvider: fixBirdCountLogCases}
function fixBirdCountLogTest(int[] birdsPerDay, int[] expected) {
    test:assertEquals(fixBirdCountLog(birdsPerDay), expected);
}

function fixBirdCountLogCases() returns map<[int[], int[]]> {
    return {
        "an even number of days": [[3, 0, 5, 1, 0, 4, 1, 0, 3, 4, 3, 0], [4, 0, 6, 1, 1, 4, 2, 0, 4, 4, 4, 0]],
        "two days": [[4, 2], [5, 2]],
        "one day": [[7], [8]],
        "an odd number of days": [[2, 5, 0, 7, 4], [3, 5, 1, 7, 5]],
        "a long list": [
            [2, 8, 4, 1, 3, 5, 0, 4, 1, 6, 0, 3, 0, 1, 5, 4, 1, 1, 2, 6],
            [3, 8, 5, 1, 4, 5, 1, 4, 2, 6, 1, 3, 1, 1, 6, 4, 2, 1, 3, 6]
        ],
        "from the instructions": [[2, 5, 0, 7, 4, 1], [3, 5, 1, 7, 5, 1]]
    };
}

@test:Config {groups: ["task-4"]}
function fixBirdCountLogChangesTheLogItWasGiven() {
    int[] birdsPerDay = [2, 5, 0, 7];
    _ = fixBirdCountLog(birdsPerDay);
    test:assertEquals(birdsPerDay, [3, 5, 1, 7]);
}
