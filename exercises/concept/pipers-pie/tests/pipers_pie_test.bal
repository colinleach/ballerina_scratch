import ballerina/test;

// Task 1: Factorial

@test:Config {groups: ["task-1"]}
function factorialOfZero() {
    test:assertEquals(factorial(0), 1);
}

@test:Config {groups: ["task-1"]}
function factorialOfOne() {
    test:assertEquals(factorial(1), 1);
}

@test:Config {groups: ["task-1"]}
function factorialOfFour() {
    test:assertEquals(factorial(4), 24);
}

@test:Config {groups: ["task-1"]}
function factorialOfTen() {
    test:assertEquals(factorial(10), 3628800);
}

@test:Config {groups: ["task-1"]}
function factorialOfTwentyIsTheLargestThatFits() {
    test:assertEquals(factorial(20), 2432902008176640000);
}

// Task 2: Double factorial

@test:Config {groups: ["task-2"]}
function doubleFactorialOfZero() {
    test:assertEquals(doubleFactorial(0), 1);
}

@test:Config {groups: ["task-2"]}
function doubleFactorialOfOne() {
    test:assertEquals(doubleFactorial(1), 1);
}

@test:Config {groups: ["task-2"]}
function doubleFactorialOfTwo() {
    test:assertEquals(doubleFactorial(2), 2);
}

@test:Config {groups: ["task-2"]}
function doubleFactorialOfFive() {
    test:assertEquals(doubleFactorial(5), 15);
}

@test:Config {groups: ["task-2"]}
function doubleFactorialOfSix() {
    test:assertEquals(doubleFactorial(6), 48);
}

@test:Config {groups: ["task-2"]}
function doubleFactorialOfThirtyThreeIsTheLargestNeeded() {
    test:assertEquals(doubleFactorial(33), 6332659870762850625);
}

// Task 3: Calculate pi

@test:Config {groups: ["task-3"]}
function piWithOneTerm() {
    float result = pipersPi(0);
    test:assertTrue(float:abs(result - 2.0) < 1.0e-12, "expected about 2.0, got " + result.toString());
}

@test:Config {groups: ["task-3"]}
function piWithTwoTerms() {
    float result = pipersPi(1);
    test:assertTrue(float:abs(result - 2.6666666666666665) < 1.0e-12, "expected about 2.6666666666666665, got " + result.toString());
}

@test:Config {groups: ["task-3"]}
function piWithFiveTerms() {
    float result = pipersPi(4);
    test:assertTrue(float:abs(result - 3.098412698412698) < 1.0e-12, "expected about 3.098412698412698, got " + result.toString());
}

@test:Config {groups: ["task-3"]}
function piWithTenTerms() {
    float result = pipersPi(9);
    test:assertTrue(float:abs(result - 3.140578169680336) < 1.0e-12, "expected about 3.140578169680336, got " + result.toString());
}

@test:Config {groups: ["task-3"]}
function piWithSeventeenTermsIsCloseToPi() {
    float result = pipersPi(16);
    test:assertTrue(float:abs(result - 3.1415863960370602) < 1.0e-12, "expected about 3.1415863960370602, got " + result.toString());
}
