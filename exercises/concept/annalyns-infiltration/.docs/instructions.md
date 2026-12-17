# Instructions

In this exercise, you will write some logic for a video game a friend is developing.
The game's main character is Annalyn, a brave girl with a fierce and loyal pet dog.
Unfortunately, disaster strikes: her best friend is kidnapped while searching for berries in the forest.
Annalyn will try to find and free her friend, perhaps taking her dog with her on this quest.

Annalyn eventually finds the camp in which her friend is imprisoned.
It turns out there are two kidnappers: a mighty knight and a cunning archer.

The player is offered some options for what to do next.
For each of the four options, you need to write a function that tells the game whether to show that option.
Each function takes `boolean` parameters and returns a `boolean`.

## 1. Check if the 'Fast Attack' option should be shown

If the knight is sleeping, Annalyn can make a quick attack into the camp before he can wake up properly and get his armor on.

Complete the `canDoFastAttack` function, which takes one parameter: whether the knight is awake.
It returns `true` if the 'Fast Attack' option is available, and `false` otherwise.

```ballerina
canDoFastAttack(true)
// => false
```

## 2. Check if the 'Spy' option should be shown

The group can be spied upon if at least one of them is awake.
Otherwise, spying is a waste of time.

Complete the `canSpy` function, which takes three parameters: whether the knight, the archer and the prisoner, in that order, are awake.
It returns `true` if the 'Spy' option is available, and `false` otherwise.

```ballerina
canSpy(false, true, false)
// => true
```

## 3. Check if the 'Signal Prisoner' option should be shown

The prisoner can be signaled with bird sounds if she is awake and the archer is sleeping.
If the archer is awake, the prisoner cannot be safely signaled, because the archer is also trained in bird signaling.

Complete the `canSignalPrisoner` function, which takes two parameters: whether the archer and the prisoner, in that order, are awake.
It returns `true` if the 'Signal Prisoner' option is available, and `false` otherwise.

```ballerina
canSignalPrisoner(false, true)
// => true
```

## 4. Check if the 'Free Prisoner' option should be shown

Annalyn can try sneaking into the camp to free her friend.
This is risky, and can succeed in only two ways:

- If Annalyn has her pet dog with her, she can rescue the prisoner if the archer is asleep.
  The knight is scared of the dog, and the archer will not have time to get ready before Annalyn and her friend escape.
- If Annalyn does not have her dog, she and the prisoner must be very sneaky!
  Annalyn can free the prisoner if the prisoner is awake and the knight and the archer are both sleeping.
  A sleeping prisoner cannot be rescued: she would be startled by Annalyn's sudden appearance, and wake up the knight and the archer.

Complete the `canFreePrisoner` function, which takes four parameters.
The first three say whether the knight, the archer and the prisoner, in that order, are awake.
The last says whether Annalyn's pet dog is present.
It returns `true` if the 'Free Prisoner' option is available, and `false` otherwise.

```ballerina
canFreePrisoner(false, true, false, false)
// => false
```
