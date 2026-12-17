import ballerina/test;

// Task 1: Calculate the value of any given card

@test:Config {groups: ["task-1"], dataProvider: parseCardCases}
function parseCardTest(string card, int expected) {
    test:assertEquals(parseCard(card), expected);
}

function parseCardCases() returns map<[string, int]> {
    return {
        "ace": ["ace", 11],
        "two": ["two", 2],
        "three": ["three", 3],
        "four": ["four", 4],
        "five": ["five", 5],
        "six": ["six", 6],
        "seven": ["seven", 7],
        "eight": ["eight", 8],
        "nine": ["nine", 9],
        "ten": ["ten", 10],
        "jack": ["jack", 10],
        "queen": ["queen", 10],
        "king": ["king", 10],
        "other": ["joker", 0],
        "an empty string": ["", 0]
    };
}

// Task 2: Implement the decision logic for the first turn

@test:Config {groups: ["task-2"], dataProvider: firstTurnCases}
function firstTurnTest(string card1, string card2, string dealerCard, string expected) {
    test:assertEquals(firstTurn(card1, card2, dealerCard), expected);
}

function firstTurnCases() returns map<[string, string, string, string]> {
    return {
        "pair of aces": ["ace", "ace", "ace", "P"],
        "pair of jacks": ["jack", "jack", "ace", "S"],
        "pair of kings": ["king", "king", "ace", "S"],
        "pair of twos": ["two", "two", "ace", "H"],
        "pair of fives": ["five", "five", "ace", "H"],
        "blackjack with ace for dealer": ["ace", "jack", "ace", "S"],
        "blackjack with queen for dealer": ["king", "ace", "queen", "S"],
        "blackjack with five for dealer": ["ace", "ten", "five", "W"],
        "blackjack with nine for dealer": ["ace", "king", "nine", "W"],
        "score of 20": ["ten", "king", "ace", "S"],
        "score of 19": ["ten", "nine", "ace", "S"],
        "score of 18": ["ten", "eight", "ace", "S"],
        "score of 17": ["seven", "king", "ace", "S"],
        "score of 16 with six for dealer": ["ten", "six", "six", "S"],
        "score of 16 with seven for dealer": ["ten", "six", "seven", "H"],
        "score of 16 with ace for dealer": ["ten", "six", "ace", "H"],
        "score of 15 with six for dealer": ["ten", "five", "six", "S"],
        "score of 15 with seven for dealer": ["ten", "five", "seven", "H"],
        "score of 15 with king for dealer": ["ten", "five", "king", "H"],
        "score of 14 with six for dealer": ["ten", "four", "six", "S"],
        "score of 14 with seven for dealer": ["ten", "four", "seven", "H"],
        "score of 14 with queen for dealer": ["ten", "four", "queen", "H"],
        "score of 13 with six for dealer": ["ten", "three", "six", "S"],
        "score of 13 with seven for dealer": ["ten", "three", "seven", "H"],
        "score of 13 with queen for dealer": ["ten", "three", "queen", "H"],
        "score of 12 with six for dealer": ["ten", "two", "six", "S"],
        "score of 12 with seven for dealer": ["ten", "two", "seven", "H"],
        "score of 12 with queen for dealer": ["ten", "two", "queen", "H"],
        "score of 11 with queen for dealer": ["nine", "two", "queen", "H"],
        "score of 10 with two for dealer": ["eight", "two", "two", "H"],
        "score of 5 with queen for dealer": ["three", "two", "queen", "H"],
        "score of 4 with five for dealer": ["two", "two", "five", "H"],
        "score of 11 with ace for dealer": ["six", "five", "ace", "H"],
        "pair of aces with jack for dealer": ["ace", "ace", "jack", "P"],
        "blackjack with ten for dealer": ["queen", "ace", "ten", "S"],
        "score of 15 with ace for dealer": ["five", "queen", "ace", "H"]
    };
}
