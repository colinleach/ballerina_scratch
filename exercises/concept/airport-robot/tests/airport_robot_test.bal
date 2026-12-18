import ballerina/test;

// A greeter written for the tests, which fits Greeter without including it.
class AirportTestGerman {
    public function languageName() returns string {
        return "German";
    }

    public function greet(string name) returns string {
        return "Hallo " + name + "!";
    }
}

// Task 1: Create the greeting functionality

@test:Config {groups: ["task-1"]}
function saysHelloInGerman() {
    test:assertEquals(sayHello("Dietrich", new AirportTestGerman()), "I can speak German: Hallo Dietrich!");
}

@test:Config {groups: ["task-1"]}
function saysHelloToAnotherVisitorInGerman() {
    test:assertEquals(sayHello("Liesel", new AirportTestGerman()), "I can speak German: Hallo Liesel!");
}

@test:Config {groups: ["task-1"]}
function saysHelloWithEmptyName() {
    test:assertEquals(sayHello("", new AirportTestGerman()), "I can speak German: Hallo !");
}

// Task 2: Implement Italian

@test:Config {groups: ["task-2"]}
function italianLanguageName() {
    test:assertEquals(new Italian().languageName(), "Italian");
}

@test:Config {groups: ["task-2"]}
function italianGreeting() {
    test:assertEquals(new Italian().greet("Flora"), "Ciao Flora!");
}

@test:Config {groups: ["task-2"]}
function saysHelloInItalian() {
    test:assertEquals(sayHello("Tomaso", new Italian()), "I can speak Italian: Ciao Tomaso!");
}

// Task 3: Implement Portuguese

@test:Config {groups: ["task-3"]}
function portugueseLanguageName() {
    test:assertEquals(new Portuguese().languageName(), "Portuguese");
}

@test:Config {groups: ["task-3"]}
function portugueseGreeting() {
    test:assertEquals(new Portuguese().greet("Rafaela"), "Olá Rafaela!");
}

@test:Config {groups: ["task-3"]}
function saysHelloInPortuguese() {
    test:assertEquals(sayHello("Martim", new Portuguese()), "I can speak Portuguese: Olá Martim!");
}

// Task 4: Greet in every language

@test:Config {groups: ["task-4"]}
function saysHelloInThreeLanguages() {
    Greeter[] greeters = [new Italian(), new Portuguese(), new AirportTestGerman()];
    string[] expected = [
        "I can speak Italian: Ciao Ana!",
        "I can speak Portuguese: Olá Ana!",
        "I can speak German: Hallo Ana!"
    ];
    test:assertEquals(sayHelloInEveryLanguage("Ana", greeters), expected);
}

@test:Config {groups: ["task-4"]}
function saysHelloInOneLanguage() {
    Greeter[] greeters = [new Portuguese()];
    test:assertEquals(sayHelloInEveryLanguage("Ana", greeters), ["I can speak Portuguese: Olá Ana!"]);
}

@test:Config {groups: ["task-4"]}
function saysNothingWithoutGreeters() {
    test:assertEquals(sayHelloInEveryLanguage("Ana", []), []);
}
