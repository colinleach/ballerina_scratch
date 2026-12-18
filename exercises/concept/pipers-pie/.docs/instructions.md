# Instructions

Piper is an avid pie baker.

No one knows whether she took up pie baking because of her name, or changed her name to match her hobby.
The second seems unlikely, but you see, Piper is absolutely fascinated by pies.
She is always tinkering in the kitchen, tweaking her recipes and improving her craft, to the delight of her friends.

Her latest interest?
Baking pies as circular as possible, to the point of mathematical perfection, with the help of her favorite number: π.

Piper found a delightful formula that calculates π one term at a time, the [Newton/Euler Convergence Transformation][web-mathworld-pi]:

```text
π / 2 = sum for k from 0 to infinity of k! / (2k + 1)!!
```

Help Piper bake her mathematically perfect pie by calculating π.

Write each function with recursion, not with a loop.

## 1. Factorial

The first task is a warm-up.
The factorial of `n`, usually written `n!`, is defined as:

```text
0! = 1
n! = 1 × 2 × 3 × ... × n
```

Implement the `factorial` function, which takes an `int`, `n`, and returns its factorial, an `int`.
`n` is never negative, and never more than 20, since `21!` is too large for an `int`.

```ballerina
factorial(4) // => 24
```

## 2. Double factorial

The double factorial of `n`, usually written `n!!`, multiplies every second number, down from `n`:

```text
0!! = 1
n!! = 1 × 3 × 5 × ... × n, for odd n
n!! = 2 × 4 × 6 × ... × n, for even n
```

Implement the `doubleFactorial` function, which takes an `int`, `n`, and returns its double factorial, an `int`.
`n` is never negative, and never more than 33, since `34!!` and larger are too large for an `int`.

```ballerina
doubleFactorial(5) // => 15
doubleFactorial(6) // => 48
```

## 3. Calculate π

Implement the `pipersPi` function, which takes an `int`, `maxTerm`, and returns an approximation of π, a `float`.
It adds up the terms of the formula for `k` from 0 to `maxTerm`, in place of infinity, and doubles the total.
`maxTerm` is never negative, and never more than 16, since the formula then needs `(2 × 16 + 1)!!`, which is `33!!`, the largest that task 2 handles.

Here is how to work out the first term.
With a `maxTerm` of 0, there is only the term for `k` = 0:

```text
π / 2 ≈ 0! / (2 × 0 + 1)!!
      = 0! / 1!!
      = 1 / 1
      = 1
π     ≈ 2
```

Each extra term improves the approximation.
With a `maxTerm` of 1, the total is `1 + 1/3`, and doubling it gives `8/3`.

```ballerina
pipersPi(0) // => 2.0
pipersPi(1) // => 2.6666666666666665
```

The tests allow for small rounding differences, so the order in which you add up the terms does not matter.

[web-mathworld-pi]: https://mathworld.wolfram.com/PiFormulas.html
