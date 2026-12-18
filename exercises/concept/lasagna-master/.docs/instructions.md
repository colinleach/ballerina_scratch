# Instructions

In this exercise, you will write some more code to help you prepare and cook your brilliant lasagna from your favorite cookbook.

You have five tasks.
The first is about the cooking itself, the next three are about preparing the perfect lasagna, and the last brings the first two together.

## 1. Estimate the preparation time

For the next lasagna that you prepare, you want to be sure that you have reserved enough time to enjoy the cooking.
You have already planned which layers your lasagna will have.
Now you want to estimate how long the preparation will take.

Implement the `preparationTime` function, which takes the layers, a `string[]`, and the average preparation time per layer in minutes, an `int` named `averageTime`.
It returns the total preparation time in minutes, an `int`.

Most layers take 2 minutes, so the stub already gives `averageTime` a default value of 2: a call that leaves it out uses 2.

```ballerina
string[] layers = ["sauce", "noodles", "sauce", "meat", "mozzarella", "noodles"];
preparationTime(layers, 3)               // => 18
preparationTime(layers, averageTime = 3) // => 18
preparationTime(layers)                  // => 12
```

## 2. Compute the amounts of noodles and sauce needed

Besides reserving the time, you also want to be sure that you have enough noodles and sauce to cook the lasagna of your dreams.
For each noodle layer in your lasagna, you will need 50 grams of noodles.
For each sauce layer, you will need 0.2 liters of sauce.

Implement the `quantities` function, which takes the layers as a rest parameter, so that each layer is a separate `string` argument.
The stub already declares the rest parameter, `string... layers`.
It returns a tuple, `[int, float]`, of the grams of noodles and the liters of sauce needed.

```ballerina
quantities("sauce", "noodles", "sauce", "meat", "mozzarella", "noodles")
// => [100, 0.4]

string[] layers = ["noodles", "sauce", "noodles"];
quantities(...layers)
// => [100, 0.2]
```

The amount of sauce is a `float`, so it may be very slightly different from the amount shown, such as `0.6000000000000001` instead of `0.6`; the tests allow for this.

## 3. Add the secret ingredient

A while ago, you visited a friend and ate lasagna there.
It was amazing, and had something special to it.
Your friend sent you their list of ingredients, and told you that the last item on the list is the "secret ingredient" that made the meal so special.
Now you want to add that secret ingredient to your own recipe.

Implement the `addSecretIngredient` function, which takes two `string[]` lists of ingredients: your friend's list, `friendsList`, and your own, `myList`.
The last item of your list is always `"?"`.
Replace it with the last item of your friend's list.

The function returns nothing: it changes `myList` itself.
It must not change your friend's list.

```ballerina
string[] friendsList = ["noodles", "sauce", "mozzarella", "kampot pepper"];
string[] myList = ["noodles", "meat", "sauce", "mozzarella", "?"];

addSecretIngredient(friendsList, myList);
myList // => ["noodles", "meat", "sauce", "mozzarella", "kampot pepper"]
```

The function can also be called with named arguments, in either order:

```ballerina
addSecretIngredient(myList = myList, friendsList = friendsList);
```

## 4. Scale the recipe

The amounts in your cookbook are enough for only two portions.
Since you want to cook for more people next time, you want to work out the amounts for any number of portions.

Implement the `scaleRecipe` function, which takes the amounts for two portions, a `float[]`, and the number of portions you want to cook, an `int`.
It returns a new `float[]` of the amounts for that number of portions.

You want to keep the original recipe, so the function must not change the array it is given.

```ballerina
float[] amounts = [1.2, 3.6, 10.5];
scaleRecipe(amounts, 4) // => [2.4, 7.2, 21.0]
amounts                 // => [1.2, 3.6, 10.5], unchanged
```

## 5. Plan the lasagna

Before you start, you want everything you need to know about a lasagna in one place.

Implement the `planLasagna` function, which takes the layers, a `string[]`.
It returns a tuple, `[int, int, float]`, of the preparation time in minutes, the grams of noodles and the liters of sauce.
The preparation time uses the usual average of 2 minutes per layer.

Use your functions from tasks 1 and 2 to do the work.

```ballerina
planLasagna(["noodles", "sauce", "noodles"]) // => [6, 100, 0.2]
```

