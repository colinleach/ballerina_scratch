import ballerina/test;

// Task 1: Create a badge for an employee

@test:Config {groups: ["task-1"]}
function badgeWithFullData() {
    test:assertEquals(nameBadge(455, "Mary M. Brown", "MARKETING"), "[455] - Mary M. Brown - MARKETING");
}

@test:Config {groups: ["task-1"]}
function badgeUppercasesTheDepartment() {
    test:assertEquals(nameBadge(89, "Jack McGregor", "Procurement"), "[89] - Jack McGregor - PROCUREMENT");
}

@test:Config {groups: ["task-1"]}
function badgeFromTheInstructions() {
    test:assertEquals(nameBadge(67, "Katherine Williams", "Strategic Communication"),
            "[67] - Katherine Williams - STRATEGIC COMMUNICATION");
}

// Task 2: Create a badge for a new employee

@test:Config {groups: ["task-2"]}
function badgeWithoutId() {
    test:assertEquals(nameBadge((), "Barbara White", "SECURITY"), "Barbara White - SECURITY");
}

@test:Config {groups: ["task-2"]}
function badgeWithoutIdUppercasesTheDepartment() {
    test:assertEquals(nameBadge((), "Robert Johnson", "Procurement"), "Robert Johnson - PROCUREMENT");
}

// Task 3: Create a badge for the owner

@test:Config {groups: ["task-3"]}
function badgeForTheOwner() {
    test:assertEquals(nameBadge(1, "Anna Johnson", ()), "[1] - Anna Johnson - OWNER");
}

@test:Config {groups: ["task-3"]}
function badgeForTheOwnerFromTheInstructions() {
    test:assertEquals(nameBadge(204, "Rachel Miller", ()), "[204] - Rachel Miller - OWNER");
}

@test:Config {groups: ["task-3"]}
function badgeForAnOwnerWithoutId() {
    test:assertEquals(nameBadge((), "Rachel Miller", ()), "Rachel Miller - OWNER");
}

// Task 4: Calculate the total salary of employees with no ID

@test:Config {groups: ["task-4"], dataProvider: salariesNoIdCases}
function salariesNoIdTest(int?[] ids, int[] salaries, int expected) {
    test:assertEquals(salariesNoId(ids, salaries), expected);
}

function salariesNoIdCases() returns map<[int?[], int[], int]> {
    return {
        "two employees without an ID": [[201, 217, (), 352, 102, (), 263], [19, 23, 42, 29, 65, 122, 54], 164],
        "every employee has an ID": [[201, 217, 47, 352, 102, 163, 263], [25, 27, 44, 26, 63, 122, 34], 0],
        "from the instructions": [[204, (), 210, 352, (), 263], [23000, 21000, 47000, 35000, 17000, 101000], 38000],
        "no employee has an ID": [[(), ()], [30, 45], 75],
        "no employees": [[], [], 0]
    };
}
