# Tests

To run the tests, run the command `bal test --offline` from within the exercise directory.

## Concept exercises

In a concept exercise, every test is enabled.
The tests of each task are in a group named after it, such as `task-1`, so you can run the tests of some tasks only:

```sh
bal test --offline --groups task-1,task-2
```

## Skipped tests in practice exercises

In a practice exercise, only the first test is enabled at first.
This is to encourage you to solve the exercise one step at a time.
Once you get the first test passing, remove the `enable: false` property from the next test and work on getting that test passing.
