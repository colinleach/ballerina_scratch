---
name: review-concept-exercise
description: Review a Ballerina track concept exercise (exercises/concept/<slug>/) in four areas - instructions, hints and metadata; the stub; test coverage; and the exemplar. Read-only; runs the exercise's tests, bal format and configlet lint, and reports findings tagged Must Fix, Suggestion or Nit, each with a suggested edit. Use when asked to review, audit or critique a concept exercise, given an exercise or concept slug, or after add-concept-exercise has written one.
---

# Review Concept Exercise

Review a concept exercise in `exercises/concept/<slug>/` for documentation, stub, tests and exemplar.

**This skill is read-only.**
Do not create, edit or delete repository files.
You may run the read-only checks listed below, and build in the scratchpad (never in the repository, where `bal test` would write `target/` and could rewrite `Dependencies.toml`).
Report findings; apply them only if the user then asks.

## Workflow

### 1. Find the exercise and its context

1. Take the exercise slug from the user.
   If they give a concept slug instead, find the exercise in `exercises.concept[]` of `config.json` whose `concepts` lists it.
   If they say something like "review this", use the exercise most recently created or discussed.
   Ask only if none of these gives a slug.
2. Read its entry in `config.json`: `concepts`, `prerequisites` and `status`.
3. Read the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`.
4. Read the concept's `introduction.md` and its prerequisites' introductions, to establish what the learner knows.
5. Read the Markdown rules and **The test harness** in `CLAUDE.md`, and **The learner** section of the `review-concept-docs` skill: review the docs as that learner.

### 2. Read every file

In `exercises/concept/<slug>/`, where `<snake>` is the slug with `-` replaced by `_`:

1. `.docs/instructions.md`
2. `.docs/hints.md`
3. `.docs/introduction.md.tpl`, which should contain only `# Introduction` and `%{concept:<concept>}`, and the generated `.docs/introduction.md`
4. `.meta/config.json` and `.meta/design.md`
5. `<snake>.bal` (the stub)
6. `tests/<snake>_test.bal`
7. `.meta/reference/<snake>.bal` (the exemplar)
8. `Ballerina.toml` (`org = "ballerina_exercism"`, `name = "<snake>"`, `distribution = "2201.13.3"`) and `Dependencies.toml`

### 3. Run the checks

Record the exact result of each:

- Follow the **Verify** section of the `add-concept-exercise` skill for the exemplar (passes, without warnings), the stub (compiles, and every test fails), the accretive check (for one or two values of K, with `--groups`), the examples in the instructions, and `bal format` (on copies).
- From the repository root, run the commands below.
  Without `-u`, `generate` and `fmt` only report; they should find nothing outdated or unformatted.

  ```sh
  bin/configlet lint
  bin/configlet generate
  bin/configlet fmt -e <slug>
  bin/check-prerequisites
  ```

  `bin/configlet fmt` without `-e` always reports `config.json` as not formatted, because of its `ballerina_version` key (see `CLAUDE.md`); that is not a finding.

If a check cannot run, say so; never report it as passed.

### 4. Review four areas

#### A. Instructions, hints and metadata

- **Readable for the learner**: no abrupt jumps, dense sentences, jargon without context, or overload.
- **Complete tasks**: a short story, then numbered `## N. Title` tasks.
  Each names the function, gives its parameters in order with their types, what it returns, and any edge cases or errors, with a Ballerina example using `// =>`.
- **Prerequisites only**: nothing in the instructions needs Ballerina the learner has not been taught.
- **Hints**: a `## General` section, then one section per task with the same headings as the instructions.
  Hints point towards the right idea or library function and link to documentation; they never give a line that can be copied into the solution.
- **Common slips**: check the instructions and hints for the slips listed under **Common slips** in the `review-concept-docs` skill.
  In particular, a mention of another concept in `hints.md`, such as "as in the Numbers concept", needs a `concept-` link, and the exercise's data may use only kinds of value up its prerequisite chain.
- **Markdown and wording**: follow `CLAUDE.md` (ventilated prose, blank lines around headings and lists, heading levels, reference-style links with the right label prefixes, no contractions).
- **`.meta/config.json`**: `authors`, `files` (solution `<snake>.bal`; test `tests/<snake>_test.bal`; exemplar `.meta/reference/<snake>.bal`) and a one-sentence `blurb`, consistent with `config.json`.
- **`.meta/design.md`**: each learning objective is taught (in the introduction, instructions or hints) and practised (in a task and its tests).
  Nothing listed under Out of scope is needed by any task.

#### B. Stub

- It declares, as `public function`s, every function the instructions describe and the tests call, with the same parameter names, order and types, and the same return types.
- Each body is `panic error("Please implement the '<name>' function");` or a similar placeholder that compiles and fails the tests, and the stub contains no part of the solution.
- It gives nothing away that the tasks are meant to teach; where a declaration has to, such as a type the tests use, the instructions do not ask for it.

#### C. Tests

- The test file imports `ballerina/test`, and tests the tasks in order.
- Every test is in exactly one group, `task-N`, with its task's number, and no test has `enable: false`.
- Each test function's name says what it tests, in camelCase, under about 60 characters, without the task number: it is all the student sees of a failing test.
- A `dataProvider`'s case descriptions have no commas: the test runner shows a comma as `%2C`.
- The actual value comes first in every `test:assertEquals`, then the expected one.
- The test file declares no top-level name that a student's solution might also declare, such as a helper function, constant or type: the tests share the solution's module, and the clash is a compile error that fails every test.
  Check that the exemplar's names do not clash, and think of names a student might choose.
- Every task, and every example in the instructions, is covered.
- Edge cases (zero, negative numbers, empty strings or arrays, nil, and so on) and any documented error results are tested.
- The comparison really tests the value: `assertEquals` compares `float`s exactly, and `==` on structured values compares their members, not their identity.
- A correct solution written differently from the exemplar passes, for example one that returns an equal value of a different but compatible type.

#### D. Exemplar

- Idiomatic Ballerina, using only the concept and its prerequisites, and only modules bundled with the distribution.
- Clear camelCase names, 4-space indentation, unchanged by `bal format`, no compiler warnings, no dead code or debugging output.
- Models the style the learner should copy.

### 5. Report

Organize the report as:

1. **Summary**: whether the exercise is ready, and the number of findings at each severity.
2. **Checks**: each command run and its result.
3. **Instructions, hints and metadata**
4. **Stub**
5. **Tests**
6. **Exemplar**

Tag each finding with a severity:

- **Must Fix**: a failing check, a wrong or missing test, a mismatch between instructions, stub and tests, solution code in the stub, or something the learner has not been taught that blocks them.
- **Suggestion**: clearer wording, better hints, more idiomatic code, or stronger edge-case tests.
- **Nit**: minor style or Markdown issues.

Give each finding its file and line number, what is wrong, and a concrete suggested edit.
If an area has no findings, write `No issues found.`
