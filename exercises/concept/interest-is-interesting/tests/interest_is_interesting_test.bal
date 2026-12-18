import ballerina/test;

// Task 1: Calculate the interest rate

@test:Config {groups: ["task-1"], dataProvider: interestRateCases}
function calculatesInterestRate(decimal balance, float expected) {
    test:assertEquals(interestRate(balance), expected);
}

function interestRateCases() returns map<[decimal, float]> {
    return {
        "empty balance": [0d, 0.5],
        "small positive balance": [0.000001d, 0.5],
        "positive balance just under 1000": [999.9999d, 0.5],
        "balance of exactly 1000": [1000.0d, 1.621],
        "balance just over 1000": [1000.0001d, 1.621],
        "balance just under 5000": [4999.9990d, 1.621],
        "balance of exactly 5000": [5000.0000d, 2.475],
        "balance just over 5000": [5000.0001d, 2.475],
        "huge positive balance": [5639998.742909d, 2.475],
        "small negative balance": [-0.000001d, 3.213],
        "negative balance": [-0.123d, 3.213],
        "large negative balance": [-152964.231d, 3.213]
    };
}

// Task 2: Calculate the interest

@test:Config {groups: ["task-2"], dataProvider: interestCases}
function calculatesInterest(decimal balance, decimal expected) {
    test:assertEquals(interest(balance), expected);
}

function interestCases() returns map<[decimal, decimal]> {
    return {
        "negative balance": [-10000.0d, -321.3d],
        "small balance": [555.55d, 2.77775d],
        "medium balance": [4999.99d, 81.0498379d],
        "large balance": [34600.80d, 856.3698d]
    };
}

// Task 3: Calculate the annual balance update

@test:Config {groups: ["task-3"], dataProvider: annualBalanceUpdateCases}
function updatesAnnualBalance(decimal balance, decimal expected) {
    test:assertEquals(annualBalanceUpdate(balance), expected);
}

function annualBalanceUpdateCases() returns map<[decimal, decimal]> {
    return {
        "empty balance": [0.0d, 0d],
        "small positive balance": [0.000001d, 0.000001005d],
        "average positive balance": [1000.0d, 1016.21d],
        "large positive balance": [1000.0001d, 1016.210101621d],
        "huge positive balance": [898124017.826243404425d, 920352587.26744292868451875d],
        "small negative balance": [-0.123d, -0.12695199d],
        "large negative balance": [-152964.231d, -157878.97174203d]
    };
}

// Task 4: Calculate the years before reaching the desired balance

@test:Config {groups: ["task-4"], dataProvider: yearsBeforeDesiredBalanceCases}
function calculatesYearsBeforeDesiredBalance(decimal balance, decimal targetBalance, int expected) {
    test:assertEquals(yearsBeforeDesiredBalance(balance, targetBalance), expected);
}

function yearsBeforeDesiredBalanceCases() returns map<[decimal, decimal, int]> {
    return {
        "small start balance": [100.0d, 125.80d, 47],
        "average start balance": [1000.0d, 1100.0d, 6],
        "large start balance": [8080.80d, 9090.90d, 5],
        "large difference between start and target": [2345.67d, 12345.6789d, 85],
        "start balance equal to target": [1000.0d, 1000.0d, 0],
        "start balance above target": [1200.0d, 1000.0d, 0]
    };
}

// Task 5: Round the balance for the statement

@test:Config {groups: ["task-5"], dataProvider: statementBalanceCases}
function roundsStatementBalance(decimal balance, decimal expected) {
    test:assertEquals(statementBalance(balance), expected);
}

function statementBalanceCases() returns map<[decimal, decimal]> {
    return {
        "many digits": [1016.210101621d, 1016.21d],
        "half rounds down to even": [2.345d, 2.34d],
        "half rounds up to even": [2.355d, 2.36d],
        "negative half": [-0.125d, -0.12d],
        "half a cent above a whole number": [1.005d, 1.00d],
        "already in cents": [12.5d, 12.5d]
    };
}
