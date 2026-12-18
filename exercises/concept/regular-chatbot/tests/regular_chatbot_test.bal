import ballerina/test;

// Task 1: Check valid command

@test:Config {groups: ["task-1"]}
function commandStartingWithChatbot() {
    test:assertTrue(isValidCommand("Chatbot, play a song from the 80s."));
}

@test:Config {groups: ["task-1"]}
function commandWithChatbotNotAtTheStart() {
    test:assertFalse(isValidCommand("Hey Chatbot, where is the closest pharmacy?"));
}

@test:Config {groups: ["task-1"]}
function commandStartingWithChatbotInUppercase() {
    test:assertTrue(isValidCommand("CHATBOT, do you have a solution for this challenge?"));
}

@test:Config {groups: ["task-1"]}
function commandStartingWithChatbotInMixedCase() {
    test:assertTrue(isValidCommand("chatBot, what time is it?"));
}

@test:Config {groups: ["task-1"]}
function commandThatIsOnlyChatbot() {
    test:assertTrue(isValidCommand("chatbot"));
}

@test:Config {groups: ["task-1"]}
function emptyMessageIsNotACommand() {
    test:assertFalse(isValidCommand(""));
}

// Task 2: Remove encrypted emojis

@test:Config {groups: ["task-2"]}
function removesOneEmoji() {
    test:assertEquals(removeEmoji("I love playing videogames emoji3465 it is one of my hobbies"),
            "I love playing videogames  it is one of my hobbies");
}

@test:Config {groups: ["task-2"]}
function removesSeveralEmojis() {
    test:assertEquals(removeEmoji("emoji1 Good morning emoji22 emoji333"), " Good morning  ");
}

@test:Config {groups: ["task-2"]}
function messageWithoutEmojisIsUnchanged() {
    test:assertEquals(removeEmoji("What is the weather like today?"), "What is the weather like today?");
}

@test:Config {groups: ["task-2"]}
function wordEmojiWithoutANumberIsUnchanged() {
    test:assertEquals(removeEmoji("Send me an emoji, please"), "Send me an emoji, please");
}

// Task 3: Check valid phone number

@test:Config {groups: ["task-3"]}
function acceptsAValidPhoneNumber() {
    test:assertEquals(checkPhoneNumber("(+34) 659-771-594"), "Thanks! You can now download me to your phone.");
}

@test:Config {groups: ["task-3"]}
function rejectsANumberWithoutTheCountryCode() {
    test:assertEquals(checkPhoneNumber("659-771-594"), "Oops, it seems like I cannot reach out to 659-771-594");
}

@test:Config {groups: ["task-3"]}
function rejectsANumberWithoutDashes() {
    test:assertEquals(checkPhoneNumber("(+34) 659771594"), "Oops, it seems like I cannot reach out to (+34) 659771594");
}

@test:Config {groups: ["task-3"]}
function rejectsACountryCodeWithThreeDigits() {
    test:assertEquals(checkPhoneNumber("(+345) 659-771-594"),
            "Oops, it seems like I cannot reach out to (+345) 659-771-594");
}

@test:Config {groups: ["task-3"]}
function rejectsANumberWithALetter() {
    test:assertEquals(checkPhoneNumber("(+34) 659-771-59a"), "Oops, it seems like I cannot reach out to (+34) 659-771-59a");
}

@test:Config {groups: ["task-3"]}
function rejectsANumberWithTextAround() {
    test:assertEquals(checkPhoneNumber("call (+34) 659-771-594 now"),
            "Oops, it seems like I cannot reach out to call (+34) 659-771-594 now");
}

// Task 4: Get website links

@test:Config {groups: ["task-4"]}
function findsOneLink() {
    test:assertEquals(getUrls("I learned a lot from exercism.org"), ["exercism.org"]);
}

@test:Config {groups: ["task-4"]}
function findsSeveralLinksInOrder() {
    test:assertEquals(getUrls("Try ballerina.io, then www.exercism.org and learn.example.com."),
            ["ballerina.io", "www.exercism.org", "learn.example.com"]);
}

@test:Config {groups: ["task-4"]}
function findsNoLinks() {
    test:assertEquals(getUrls("I do not know any good websites"), []);
}

// Task 5: Greet the user

@test:Config {groups: ["task-5"]}
function greetsAUserByName() {
    test:assertEquals(niceToMeetYou("Smith, John"), "Nice to meet you, John Smith");
}

@test:Config {groups: ["task-5"]}
function greetsAnotherUserByName() {
    test:assertEquals(niceToMeetYou("Lovelace, Ada"), "Nice to meet you, Ada Lovelace");
}

@test:Config {groups: ["task-5"]}
function greetsAUserWithAccentedLetters() {
    test:assertEquals(niceToMeetYou("Müller, Jürgen"), "Nice to meet you, Jürgen Müller");
}

@test:Config {groups: ["task-5"]}
function greetsAUserWithOnlyOneName() {
    test:assertEquals(niceToMeetYou("Cher"), "Nice to meet you, Cher");
}

@test:Config {groups: ["task-5"]}
function greetsAUserWithTwoFirstNamesByFullName() {
    test:assertEquals(niceToMeetYou("Smith, John Paul"), "Nice to meet you, Smith, John Paul");
}

