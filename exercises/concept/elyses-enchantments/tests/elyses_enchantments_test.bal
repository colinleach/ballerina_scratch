import ballerina/test;

// Task 1: Retrieve a card from a stack

@test:Config {groups: ["task-1"], dataProvider: getItemCases}
function getItemTest(int[] stack, int position, int expected) {
    test:assertEquals(getItem(stack, position), expected);
}

function getItemCases() returns map<[int[], int, int]> {
    return {
        "the first card": [[1, 2, 3], 0, 1],
        "the middle card": [[4, 5, 6], 1, 5],
        "the last card": [[9, 8, 7], 2, 7],
        "from the instructions": [[1, 2, 4, 1], 2, 4]
    };
}

// Task 2: Exchange a card in the stack

@test:Config {groups: ["task-2"], dataProvider: setItemCases}
function setItemTest(int[] stack, int position, int replacementCard, int[] expected) {
    test:assertEquals(setItem(stack, position, replacementCard), expected);
}

function setItemCases() returns map<[int[], int, int, int[]]> {
    return {
        "replace the first card with a 7": [[1, 2, 3], 0, 7, [7, 2, 3]],
        "replace the middle card with a 5": [[2, 2, 2], 1, 5, [2, 5, 2]],
        "replace the last card with a 7": [[7, 7, 6], 2, 7, [7, 7, 7]]
    };
}

@test:Config {groups: ["task-2"]}
function setItemChangesTheStackItWasGiven() {
    int[] stack = [1, 2, 4, 1];
    _ = setItem(stack, 2, 6);
    test:assertEquals(stack, [1, 2, 6, 1]);
}

// Task 3: Insert a card at the top of the stack

@test:Config {groups: ["task-3"], dataProvider: insertItemAtTopCases}
function insertItemAtTopTest(int[] stack, int newCard, int[] expected) {
    test:assertEquals(insertItemAtTop(stack, newCard), expected);
}

function insertItemAtTopCases() returns map<[int[], int, int[]]> {
    return {
        "onto an empty stack": [[], 3, [3]],
        "a second card": [[1], 5, [1, 5]],
        "a third card": [[1, 5], 9, [1, 5, 9]],
        "a fourth card": [[1, 5, 9], 2, [1, 5, 9, 2]],
        "a different fourth card": [[1, 5, 9], 8, [1, 5, 9, 8]]
    };
}

// Task 4: Remove a card from the stack

@test:Config {groups: ["task-4"], dataProvider: removeItemCases}
function removeItemTest(int[] stack, int position, int[] expected) {
    test:assertEquals(removeItem(stack, position), expected);
}

function removeItemCases() returns map<[int[], int, int[]]> {
    return {
        "the card at the bottom": [[1, 2, 3, 4], 0, [2, 3, 4]],
        "the card at the top": [[1, 2, 3, 4], 3, [1, 2, 3]],
        "the second card": [[1, 2, 3, 4], 1, [1, 3, 4]],
        "the only card": [[5], 0, []]
    };
}

// Task 5: Remove the top card from the stack

@test:Config {groups: ["task-5"], dataProvider: removeItemFromTopCases}
function removeItemFromTopTest(int[] stack, int[] expected) {
    test:assertEquals(removeItemFromTop(stack), expected);
}

function removeItemFromTopCases() returns map<[int[], int[]]> {
    return {
        "the only card": [[1], []],
        "from three cards": [[1, 2, 3], [1, 2]],
        "from the instructions": [[3, 2, 6, 4, 8], [3, 2, 6, 4]]
    };
}

// Task 6: Insert a card at the bottom of the stack

@test:Config {groups: ["task-6"], dataProvider: insertItemAtBottomCases}
function insertItemAtBottomTest(int[] stack, int newCard, int[] expected) {
    test:assertEquals(insertItemAtBottom(stack, newCard), expected);
}

function insertItemAtBottomCases() returns map<[int[], int, int[]]> {
    return {
        "under an empty stack": [[], 3, [3]],
        "a second card": [[1], 5, [5, 1]],
        "a third card": [[5, 1], 9, [9, 5, 1]],
        "a fourth card": [[9, 5, 1], 2, [2, 9, 5, 1]],
        "a different fourth card": [[9, 5, 1], 8, [8, 9, 5, 1]]
    };
}

// Task 7: Remove a card from the bottom of the stack

@test:Config {groups: ["task-7"], dataProvider: removeItemAtBottomCases}
function removeItemAtBottomTest(int[] stack, int[] expected) {
    test:assertEquals(removeItemAtBottom(stack), expected);
}

function removeItemAtBottomCases() returns map<[int[], int[]]> {
    return {
        "the only card": [[1], []],
        "from three cards": [[1, 2, 3], [2, 3]],
        "from the instructions": [[8, 5, 9, 7, 1], [5, 9, 7, 1]]
    };
}

// Task 8: Check the size of the stack

@test:Config {groups: ["task-8"], dataProvider: checkSizeOfStackCases}
function checkSizeOfStackTest(int[] stack, int stackSize, boolean expected) {
    test:assertEquals(checkSizeOfStack(stack, stackSize), expected);
}

function checkSizeOfStackCases() returns map<[int[], int, boolean]> {
    return {
        "empty stack and size 0": [[], 0, true],
        "empty stack and size 1": [[], 1, false],
        "one card and size 0": [[7], 0, false],
        "one card and size 1": [[7], 1, true],
        "one card and size 2": [[7], 2, false],
        "four cards and size 3": [[2, 4, 6, 8], 3, false],
        "four cards and size 4": [[2, 4, 6, 8], 4, true],
        "four cards and size 15": [[2, 4, 6, 8], 15, false]
    };
}
