import ballerina/test;

// Task 1: Replace any hyphens with underscores

@test:Config {groups: ["task-1"]}
function replacesHyphenWithUnderscore() {
    test:assertEquals(transform("-"), "_");
}

@test:Config {groups: ["task-1"]}
function keepsLowercaseLetter() {
    test:assertEquals(transform("a"), "a");
}

@test:Config {groups: ["task-1"]}
function keepsUnderscore() {
    test:assertEquals(transform("_"), "_");
}

@test:Config {groups: ["task-1"]}
function keepsEmoji() {
    test:assertEquals(transform("😀"), "😀");
}

// Task 2: Remove all whitespace

@test:Config {groups: ["task-2"]}
function removesSpace() {
    test:assertEquals(transform(" "), "");
}

@test:Config {groups: ["task-2"]}
function removesTab() {
    test:assertEquals(transform("\t"), "");
}

@test:Config {groups: ["task-2"]}
function removesNewLine() {
    test:assertEquals(transform("\n"), "");
}

// Task 3: Convert camelCase to kebab-case

@test:Config {groups: ["task-3"], dataProvider: capitalLetterCases}
function convertsCapitalLetter(string:Char c, string expected) {
    test:assertEquals(transform(c), expected);
}

function capitalLetterCases() returns map<[string:Char, string]> {
    return {
        "A": ["A", "-a"],
        "D": ["D", "-d"],
        "Z": ["Z", "-z"],
        "Greek Alpha": ["Α", "-α"],
        "Greek Gamma": ["Γ", "-γ"],
        "Greek Omega": ["Ω", "-ω"]
    };
}

// Task 4: Omit characters that are digits

@test:Config {groups: ["task-4"], dataProvider: digitCases}
function omitsDigit(string:Char c) {
    test:assertEquals(transform(c), "");
}

function digitCases() returns map<[string:Char]> {
    return {
        "0": ["0"],
        "4": ["4"],
        "9": ["9"]
    };
}

// Task 5: Replace Greek lowercase letters with question marks

@test:Config {groups: ["task-5"], dataProvider: greekLowercaseCases}
function replacesGreekLowercaseLetter(string:Char c) {
    test:assertEquals(transform(c), "?");
}

function greekLowercaseCases() returns map<[string:Char]> {
    return {
        "alpha": ["α"],
        "beta": ["β"],
        "omega": ["ω"]
    };
}

// Task 6: Combine these operations to operate on a string

@test:Config {groups: ["task-6"], dataProvider: cleanCases}
function cleansIdentifier(string identifier, string expected) {
    test:assertEquals(clean(identifier), expected);
}

function cleanCases() returns map<[string, string]> {
    return {
        "empty string": ["", ""],
        "accented letters unchanged": ["àḃç", "àḃç"],
        "spaces in the middle": ["my   id", "myid"],
        "leading and trailing spaces": ["   my   id  ", "myid"],
        "hyphens": ["my-long-id", "my_long_id"],
        "camelCase": ["myLongId", "my-long-id"],
        "punctuation next to the ranges unchanged": ["a@b[c/d:e", "a@b[c/d:e"],
        "everything at once": ["9 cAbcΔ😀ω", "c-abc-δ😀?"],
        "example from the instructions": ["  a2b Cd-ω😀  ", "ab-cd_?😀"]
    };
}
