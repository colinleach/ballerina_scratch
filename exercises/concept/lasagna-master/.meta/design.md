# Design

## Goal

Teach the `function-parameters` concept: default values, named arguments, rest parameters, and spreading an array into rest arguments.

## Learning objectives

- Read a parameter's default value, and know that a call can leave its argument out.
- Read and write calls with named arguments, in any order, after any positional ones.
- Read a rest parameter's declaration, and use it as an array inside the function.
- Pass an array's members to a rest parameter with `...`.
- Write calls that leave out a defaultable argument, and that spread an array into a rest parameter (task 5).
- Know that an array parameter is shared with the caller, so changing its members changes the caller's array, while building a new array leaves it alone.

## Out of scope

- Writing a default value or a rest parameter: the stub must declare both, since the tests call `preparationTime` without `averageTime`, and `quantities` with separate arguments, which would otherwise not compile.
- Included record parameters, which `about.md` covers: `records` is not a prerequisite.
- Spreading a tuple, and defaults that use earlier parameters, which `about.md` covers but no task needs.
- Parameters being final, which the introduction mentions, but no test can check: assigning to a parameter is a compile error.

## Concepts

- `function-parameters`: default parameter values, named arguments, rest parameters and spreading arrays.

## Prerequisites

- `tuples`, for the result of `quantities`, and for `strings` and `arrays` up its chain.
- `loops`, for looping over the layers and the amounts.

## Notes for maintainers

- Adapted from `go/lasagna-master`, with its four tasks and its test values.
- Task 5, `planLasagna`, is new: tasks 1 and 2 have the student read a default and a rest parameter, but only the tests make the calls, so task 5 has the student's own code call `preparationTime` without `averageTime`, and `quantities` with a spread array.
- Go has no default values, so its `PreparationTime` treats an average time of 0 as 2; here `averageTime` has a real default value of 2.
- Go's `Quantities` takes a slice; here `quantities` takes a rest parameter, as Swift's version of the exercise does, and the tests call it both with separate arguments and with a spread array.
- Go returns two values; here `quantities` returns a tuple, `[int, float]`.
- The tests call `preparationTime` and `addSecretIngredient` with named arguments, so the stub's parameter names matter.
- Sauce amounts and scaled amounts are compared with a tolerance, since `0.2` added three times is `0.6000000000000001`.
- Tests were added for no layers, a one-item list in task 3, and the original amounts being left unchanged in task 4.
