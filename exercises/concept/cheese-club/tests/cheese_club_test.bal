import ballerina/test;

// Task 1: Classify customers

@test:Config {groups: ["task-1"]}
function ratingsOfOnly1And5AreEmphatic() {
    test:assertTrue(isEmphatic([1, 5, 5, 1, 5]));
}

@test:Config {groups: ["task-1"]}
function ratingsWithNuanceAreNotEmphatic() {
    test:assertFalse(isEmphatic([2, 3, 4, 4, 1]));
}

@test:Config {groups: ["task-1"]}
function oneRatingThatIsNot1Or5IsNotEmphatic() {
    test:assertFalse(isEmphatic([1, 5, 3, 5, 1]));
}

@test:Config {groups: ["task-1"]}
function allRatingsOf1AreEmphatic() {
    test:assertTrue(isEmphatic([1, 1, 1]));
}

@test:Config {groups: ["task-1"]}
function singleRatingOf4IsNotEmphatic() {
    test:assertFalse(isEmphatic([4]));
}

// Task 2: Pick out the emphatic customers

@test:Config {groups: ["task-2"]}
function picksOutSomeEmphaticCustomers() {
    test:assertEquals(emphatics([[2, 3, 5, 1, 1], [1, 1, 5, 5, 1], [4, 5, 5, 3, 2], [5, 5, 1, 1, 5]]),
            [[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]]);
}

@test:Config {groups: ["task-2"]}
function picksOutNoCustomersWhenNoneAreEmphatic() {
    test:assertEquals(emphatics([[2, 3, 5, 1, 1], [4, 5, 5, 3, 2]]), []);
}

@test:Config {groups: ["task-2"]}
function picksOutEveryCustomerWhenAllAreEmphatic() {
    test:assertEquals(emphatics([[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]]), [[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]]);
}

@test:Config {groups: ["task-2"]}
function picksOutNothingFromNoCustomers() {
    test:assertEquals(emphatics([]), []);
}

// Task 3: Change ratings to binary

@test:Config {groups: ["task-3"]}
function changesMixedRatingsToBinary() {
    test:assertEquals(toBinary([1, 1, 5, 5, 1]), [0, 0, 1, 1, 0]);
}

@test:Config {groups: ["task-3"]}
function changesAllRatingsOf5ToBinary() {
    test:assertEquals(toBinary([5, 5, 5]), [1, 1, 1]);
}

@test:Config {groups: ["task-3"]}
function changesSingleRatingOf1ToBinary() {
    test:assertEquals(toBinary([1]), [0]);
}

@test:Config {groups: ["task-3"]}
function toBinaryLeavesRatingsUnchanged() {
    int[] ratings = [1, 5, 5];
    _ = toBinary(ratings);
    test:assertEquals(ratings, [1, 5, 5]);
}

@test:Config {groups: ["task-3"]}
function changesNoRatingsToBinary() {
    test:assertEquals(toBinary([]), []);
}

// Task 4: Make a matrix of ratings

@test:Config {groups: ["task-4"]}
function makesMatrixForTwoCustomers() {
    test:assertEquals(toBinaryMatrix([[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]]), [[0, 0, 1, 1, 0], [1, 1, 0, 0, 1]]);
}

@test:Config {groups: ["task-4"]}
function makesMatrixForOneCustomer() {
    test:assertEquals(toBinaryMatrix([[5, 1, 5]]), [[1, 0, 1]]);
}

@test:Config {groups: ["task-4"]}
function makesMatrixForThreeCustomers() {
    test:assertEquals(toBinaryMatrix([[1, 5], [5, 5], [1, 1]]), [[0, 1], [1, 1], [0, 0]]);
}

@test:Config {groups: ["task-4"]}
function makesMatrixForNoCustomers() {
    test:assertEquals(toBinaryMatrix([]), []);
}

// Task 5: Score the cheeses

@test:Config {groups: ["task-5"]}
function scoresCheesesForThreeCustomers() {
    test:assertEquals(cheeseScores([[0, 0, 1, 1, 0], [1, 1, 0, 0, 1], [1, 0, 1, 0, 1]]), [2, 1, 2, 1, 2]);
}

@test:Config {groups: ["task-5"]}
function scoresCheesesForTwoCustomers() {
    test:assertEquals(cheeseScores([[0, 0, 1, 1, 0], [1, 1, 0, 0, 1]]), [1, 1, 1, 1, 1]);
}

@test:Config {groups: ["task-5"]}
function scoresCheesesForOneCustomer() {
    test:assertEquals(cheeseScores([[1, 0, 1]]), [1, 0, 1]);
}

@test:Config {groups: ["task-5"]}
function scoresCheesesThatNobodyLikes() {
    test:assertEquals(cheeseScores([[0, 0], [0, 0], [0, 0]]), [0, 0]);
}

@test:Config {groups: ["task-5"]}
function scoresSingleCheese() {
    test:assertEquals(cheeseScores([[1], [1], [0], [1]]), [3]);
}
