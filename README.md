# Ballerina track scratch fork

A private hard fork of [exercism/ballerina][upstream], the Exercism track for [Ballerina][ballerina], used to develop a concept syllabus.
Upstream has 68 practice exercises, but no concepts or concept exercises.

Work goes directly on `main`.
There are no pull requests and no CI here.

## Layout

- `exercises/practice/`: the practice exercises, as upstream.
- `concepts/` and `exercises/concept/`: the concept syllabus, as it is written.
- `docs/learning-path-development/`: the syllabus plan, `LEARNING_PATH_ROADMAP.md`, and the concept tree generated from it.
- `.claude/skills/`: Claude Code skills for designing the syllabus, and for writing and reviewing concepts and concept exercises.
- `CLAUDE.md`: how the track and its tooling work, and the house style for docs.

## Setup

Install Ballerina by following the [installation guide][install].
The test runner uses distribution 2201.13.3.

## Verifying exercises

Run the tests of every practice exercise, or of the ones named, against its reference solution:

```shell
bin/verify-exercises
bin/verify-exercises leap
```

To run an exercise's tests against its stub, run `bal test --offline` in the exercise's directory.

Run Exercism's linter on the track:

```shell
bin/fetch-configlet
bin/configlet lint
```

After changing the prerequisites of concept exercises, also run `bin/check-prerequisites`.

## Tests

Tests use the `ballerina/test` module:

```ballerina
import ballerina/test;

@test:Config
function testHello() {
    test:assertEquals(hello(), "Hello, World!");
}
```

`test:assertEquals` takes the actual value first, then the expected one.

[upstream]: https://github.com/exercism/ballerina
[ballerina]: https://ballerina.io/
[install]: https://ballerina.io/learn/get-started/
