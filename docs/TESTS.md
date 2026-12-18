# Exercise testing

Follow the steps below to develop a solution for an exercise and test it locally.

## Download the exercise

Open a Command Prompt and execute the command below with the name of the preferred exercise to download it.

```sh
exercism download --track ballerina --exercise <exercise-name>
```

## Develop your solution

1. Execute the command below to navigate to the directory of the newly downloaded exercise.

     >**Tip:** The directory location in the command below depends on your OS and your configured Exercism workspace. You can find out your workspace location by executing the `exercism configure` command.

     ```sh
     cd ~/exercism/ballerina/hello-world/
     ```

2. Follow the provided instructions and develop a solution for the exercise.

## Test your solution

The tests are in the `tests` directory of the exercise.
Run them from the exercise's directory:

```sh
bal test --offline
```

`--offline` uses only the modules that come with Ballerina, as the Exercism test runner does.

### Concept exercises

In a concept exercise, every test is enabled from the start.
The tests of each task are in a group named after it, `task-1`, `task-2` and so on, so you can run only the tasks you have done:

```sh
bal test --offline --groups task-1,task-2
```

### Practice exercises

In a practice exercise, only the first test is enabled at first, so that you can focus on making that one test pass.
Once it passes, enable the next test by removing `enable: false` from its `@test:Config` annotation:

```ballerina
@test:Config {
    enable: false
}
function nextTestCase() {
}
```

Then run the tests again, and repeat until every test is enabled and passes.

If you need any help, do not forget to reach out on the channels below.
- [Ballerina forum](https://forum.exercism.org/c/programming/ballerina/232)
- [Exercism's Discord channel](https://exercism.org/r/discord)
- [Ballerina Discord channel](https://discord.gg/ballerinalang)
