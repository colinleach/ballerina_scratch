# Instructions

You have been hired as a Regular Expression Specialist by a company that is developing a chatbot.

The chatbot is at a very early stage of development, so your mission is to use regular expressions to improve its ability to understand and produce natural language.

~~~~exercism/note
For learning purposes, please solve these tasks with regular expressions.

We know that other ways are sometimes possible, and may even be faster.
~~~~

## 1. Check valid command

As well as being smart, the chatbot is a loyal assistant.

To ask the chatbot something, the user must say the word "Chatbot" at the very start of the command.
It does not matter whether the word is in uppercase or lowercase: what matters is its position.

Implement the `isValidCommand` function, which takes a message, a `string`, and returns `true` if it is a command, and `false` otherwise.

```ballerina
isValidCommand("Chatbot, play a song from the 80s.")                  // => true
isValidCommand("Hey Chatbot, where is the closest pharmacy?")         // => false
isValidCommand("CHATBOT, do you have a solution for this challenge?") // => true
```

## 2. Remove encrypted emojis

The chatbot has a hard time understanding how humans use emojis to express their emotions.

When the chatbot receives a message, each emoji appears as the word `emoji` followed by its ID number.

Implement the `removeEmoji` function, which takes a message, a `string`, and returns it with every encrypted emoji removed.
Remove only the emoji itself, and do not change the spaces around it.
A message without emojis is returned unchanged.

```ballerina
removeEmoji("I love playing videogames emoji3465 it is one of my hobbies")
// => "I love playing videogames  it is one of my hobbies"
```

## 3. Check valid phone number

The chatbot is going to be available as a mobile app, so it asks users for their phone numbers during the conversation.

The problem is that the chatbot can read a number only in one format: `(+##) ###-###-###`, where each `#` is a digit.

Implement the `checkPhoneNumber` function, which takes a phone number, a `string`.
If the whole string is a number in this format, it returns `"Thanks! You can now download me to your phone."`.
Otherwise, it returns `"Oops, it seems like I cannot reach out to "` followed by the number.

```ballerina
checkPhoneNumber("(+34) 659-771-594") // => "Thanks! You can now download me to your phone."
checkPhoneNumber("659-771-594")       // => "Oops, it seems like I cannot reach out to 659-771-594"
```

## 4. Get website links

The chatbot is a really curious piece of software.
Even though it can search the internet about a topic, it likes to ask users about cool websites where it can find relevant information.

A website link is one or more words, each followed by a dot, and then one more word, such as `exercism.org` or `www.exercism.org`.
Here a word is one or more letters, digits or underscores.

Implement the `getUrls` function, which takes a message, a `string`, and returns an array of the links in it, a `string[]`, in the order they appear.

```ballerina
getUrls("I learned a lot from exercism.org") // => ["exercism.org"]
getUrls("Try ballerina.io, then www.exercism.org.")
// => ["ballerina.io", "www.exercism.org"]
```

## 5. Greet the user

The chatbot gets the user's full name from their profile, written as the surname, a comma and a space, and then the first name, such as `"Smith, John"`.
Both names are single words, but they may contain letters with accents, such as `"Müller, Jürgen"`.

The chatbot wants to be really polite and make a good impression.

Implement the `niceToMeetYou` function, which takes the full name, a `string`, and returns a greeting with the first name before the surname.
If the full name is not in that form, the chatbot greets the user with the full name as it is.

```ballerina
niceToMeetYou("Smith, John") // => "Nice to meet you, John Smith"
niceToMeetYou("Cher")        // => "Nice to meet you, Cher"
niceToMeetYou("Smith, John Paul") // => "Nice to meet you, Smith, John Paul"

```
