---
name: add-concept-exercise
description: Write a complete concept exercise for the Exercism Ballerina track, given a concept slug. Creates exercises/concept/<slug>/ with the package files, stub, exemplar, task-by-task tests and all docs, adds the entry to config.json, then verifies it with bal test. Use when asked to add, write, scaffold or port a concept exercise for a concept, or after add-concept has drafted a concept.
---

# Add Concept Exercise

Full documentation is at <https://exercism.org/docs/building/tracks/concept-exercises>.
Follow the Markdown, wording and link style in `CLAUDE.md`: in particular, no contractions.

Once `exercises/concept/lasagna/` (concept `basics`) exists, it is the model for every concept exercise: read it before starting, and copy its structure.
Until then, see `../scheme_scratch/exercises/concept/lasagna/` for the docs and metadata, and any practice exercise, such as `leap`, for the Ballerina files.

## Inputs

Collect these, and ask the user for any that are missing:

- **Concept slug**: a concept in `concepts/` and in `concepts[]` of `config.json`.
- **Exercise slug**: kebab-case, named after the story, not the concept (`lasagna` or `bird-count`, not `basics`).
- **Exercise name**: the display name, such as `Lasagna`.
- **Story**: the short narrative that frames the tasks.
- **Author**: the GitHub username for `.meta/config.json`, `colinleach` unless the user says otherwise.

## Before starting

- The concept must already exist in `concepts/<concept>/` and in `concepts[]` of `config.json`.
  If it does not, run the `add-concept` skill first.
- Each concept is taught by exactly one exercise, so check that no entry in `exercises.concept[]` already lists this concept.
- Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: its **Prerequisites**, **Teaches** list and **Concept Exercise** idea.
  If the concept has no entry, propose one (see `syllabus-design`) and confirm it with the user before continuing.
  The exercise may use only its own concept plus those up its prerequisite chain.
- Find a source exercise to adapt with the `find-concept-exercises` skill.
  Prefer an existing story (Julia and R first) over inventing one: it comes with an icon and is familiar from other tracks.
  Exercism's list of stories is at <https://exercism.org/docs/building/tracks/stories>.
- Read **The test harness** in `CLAUDE.md`, and check that every task's result can be tested with it.
- Treat the concept's files in `concepts/<concept>/` as fixed unless the user asks for changes.
  If the exercise needs something the concept's introduction does not teach, stop and say so.
- Decide which items of the concept's **Teaches** list the tasks will practise, and which are out of scope.
  An exercise need not practise everything in `about.md`.
  If in doubt about an item, ask the user.

## Files to create

In `exercises/concept/<slug>/`, where `<snake>` is the slug with `-` replaced by `_`:

- `Ballerina.toml`:

  ```toml
  [package]
  org = "ballerina_exercism"
  name = "<snake>"
  version = "0.1.0"
  distribution = "2201.13.3"
  ```

- `Dependencies.toml`: generated, never written by hand, and always generated with the **exemplar** in place, not the stub.
  `bal test` writes it from the modules that the solution and the tests import.
  A module that only the exemplar imports, such as `ballerina/random`, is then missing from a file generated from the stub.
  So is its own dependency: `random` needs `time`.
  With such a file, `bal test --offline` fails on every solution that imports the module, with an error such as `cannot resolve module ballerina/time:2.7.0`.
  Once the other files exist, generate it in the scratchpad, and copy it back, with `slug`, `snake`, `dir` and `tmp` set as in **Verify** below:

  ```sh
  cp -r "$dir"/{Ballerina.toml,tests} "$tmp"
  cp "$dir/.meta/reference/$snake.bal" "$tmp/$snake.bal"
  (cd "$tmp" && bal test --offline)
  cp "$tmp/Dependencies.toml" "$dir/"
  ```

  Never run `bal test` in the exercise directory itself: on the stub, it rewrites `Dependencies.toml` without the exemplar's modules.
  Regenerate the file in the same way whenever the exemplar or the tests import a new module.
  `practice/dnd-character` and `concept/captains-log` are examples: their files list `random` and `time`.
- `<snake>.bal`: the stub.
  Declare every function the tests call as a `public function`, with its full signature: parameter names from the instructions, types and return type.
  Declare any type the tests use, such as a record or an enum, unless writing it is part of a task.
  Give each body a placeholder that compiles and fails the tests: `panic error("Please implement the '<name>' function");`.
  Every function must be there, in `lasagna` too: a missing one, or a body with no `return`, is a compile error, which fails every task at once.
  A panic fails only the tests of that function, so the student can work through the tasks in order.
- `.meta/reference/<snake>.bal`: the exemplar, at the path `config.json` gives for `exemplar`.
  It should be idiomatic, compile without warnings, and use only the concept and its prerequisites.
- `tests/<snake>_test.bal`: the tests, written by hand, in task order.

  ```ballerina
  import ballerina/test;

  // Task 1: <task title>

  @test:Config {groups: ["task-1"]}
  function expectedMinutesInOvenIs40() {
      test:assertEquals(expectedMinutesInOven(), 40);
  }

  // Task 2: <task title>

  @test:Config {groups: ["task-2"]}
  function ...
  ```

  The actual value comes first in `test:assertEquals`, then the expected one.
  Put each task's tests in the group `task-N`, and leave every test enabled: no `enable: false`.
  A test's function name is all the student sees of it on the website, so make it say what is tested, in camelCase, under about 60 characters, without the task number.
  Aim for 3 or more tests per task, including edge cases from the instructions.
  For a table of cases, use a `dataProvider` that returns a map from a short description of each case to its arguments and expected result, as `annalyns-infiltration` does: each case is reported as `<test function>#<description>`, which names the failing case for the student.
  Write descriptions without commas: the test runner URL-encodes them, so `"archer awake, with dog"` reaches the student as `archer awake%2C with dog`; write `"archer awake with dog"` instead.
  Where a task returns an error, test that the result `is error`, and its `message()` if the instructions specify it.
  Declare nothing at the top level of the test file that a student might also declare, such as a helper function, a constant or a type: the tests share the solution's module, and a name in both is a compile error, which fails every test.
  Write values inline instead; where a declaration cannot be avoided, give it a name no student would choose, such as `testTabCharacter`.
- `.docs/introduction.md.tpl`: exactly these lines, which pull in the concept's `introduction.md`:

  ```markdown
  # Introduction

  %{concept:<concept>}
  ```

  If the concept's `introduction.md` is still a stub, write it first.
  Then generate `.docs/introduction.md` with `bin/configlet generate -e <slug> -u -y`; never edit the generated file by hand.
  Whenever the concept's `introduction.md` changes, run the same command again.
- `.docs/instructions.md`: a short story, then a `## N. Title` section per task.
  Each section names the function, gives its parameters and return type, and shows an example as a `ballerina` code block with `// =>` before the result.
- `.docs/hints.md`: a `## General` section, then a section per task with the same `## N. Title` headings as the instructions.
  Hints point towards the right idea or library function and link to documentation.
  Where a hint mentions another concept, as in "as in the Numbers concept", link it with a `concept-` label (see **Links between concepts** in `CLAUDE.md`).
  They never give a line, or part of a line, that can be copied into the solution.
- `.meta/design.md`: the sections Goal, Learning objectives, Out of scope, Concepts, Prerequisites.
  Each learning objective must be taught (in the introduction, instructions or hints) and, where practical, practised (in a task and its tests).
  Reword or drop an objective that is neither.
- `.meta/config.json`: `authors`, `contributors`, `files` (solution `<snake>.bal`; test `tests/<snake>_test.bal`; exemplar `.meta/reference/<snake>.bal`), `blurb`, and `forked_from` (for example `["julia/lasagna"]`) if adapted from another track.

Run `bal format` on the stub, the exemplar and the tests.

Then add an entry to `exercises.concept[]` in `config.json` (add the `concept` list if there is not one yet), in syllabus order:

```json
{
  "slug": "<slug>",
  "name": "<Title Case Name>",
  "uuid": "<from bin/configlet uuid>",
  "concepts": ["<concept>"],
  "prerequisites": ["<concept>", ...],
  "status": "wip"
}
```

## Verify

Run each of these from the repository root unless noted, and fix anything that fails.
Report which checks ran and their results; if one could not run, say so, and never report it as passed.

1. For each learning objective in `.meta/design.md`, name the files that teach it and the task that practises it.
   Check that no task needs anything listed under Out of scope.

2. The exemplar passes, and compiles without warnings.
   Run it in a directory in the scratchpad, as `bin/verify-exercises` does for practice exercises:

   ```sh
   slug=<slug>; snake=${slug//-/_}; dir=exercises/concept/$slug; tmp=<new directory in the scratchpad>
   cp -r "$dir"/{Ballerina.toml,Dependencies.toml,tests} "$tmp"
   cp "$dir/.meta/reference/$snake.bal" "$tmp/$snake.bal"
   (cd "$tmp" && bal test --offline)
   ```

   The output should end with `N passing`, `0 failing`, `0 skipped`, and show no `WARNING [` or `ERROR [` lines.

3. The stub compiles, and fails cleanly.
   Copy `$dir/$snake.bal` over `$tmp/$snake.bal`, and run `bal test --offline` again: there should be no compile error, and every test should fail.
   Note any tests that pass on the stub, and why.
   Running the stub may rewrite `$tmp/Dependencies.toml`, so copy `$dir/Dependencies.toml` back into `$tmp` before each later run.

4. The exercise is accretive: for each task K, a solution with tasks 1..K done and the rest still stubs passes every test for tasks 1..K.
   Write each partial solution to `$tmp/$snake.bal`, never over the stub, and run `bal test --offline --groups task-1,...,task-K`: it should report `0 failing`.

5. Each example in the instructions gives the result shown, with the exemplar.

6. `bal format` changes none of the stub, the exemplar and the tests (run it on copies, and `diff`).

7. `bin/configlet fmt -e <slug> -u -y` formats the exercise's `.meta/config.json`; then `bin/configlet lint` passes, and `bin/configlet generate` reports nothing outdated.
   Never run `bin/configlet fmt -u` without `-e`: it would also rewrite the top-level `config.json`, and delete its `ballerina_version` key (see `CLAUDE.md`).

8. `git status` and `git diff` show changes only in `exercises/concept/<slug>/`, the exercise's entry in `config.json`, and the roadmap.
   `target/` should not appear: it is gitignored.
   Nothing under `concepts/` should have changed unless the user asked for it.

To try the real test runner where Docker is available, run `exercism/ballerina-test-runner` on a copy of the exercise with the exemplar in place, never with `bin/verify-exercises-in-docker` (see `CLAUDE.md`).
Its `results.json` is version 1 only: it shows pass or fail, not tasks.

## Finish

Update the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: mark it ✅, and correct its **Teaches** list or **Concept Exercise** line if the exercise turned out different from the plan.

Summarize the exercise for the user: the tasks, the prerequisites, the source it was adapted from, anything that did not fit Ballerina, and the checks that ran.
Leave the changes uncommitted for the user to review, and offer a review with the `review-concept-exercise` skill.

Mention these follow-ups, but do them only if asked:

- If the story is new rather than forked from another track, the exercise needs an icon: the `request-exercise-icon` skill opens an issue in the `exercism/website-icons` repository.
- When the exercise is ready for students, change its `status` from `wip` to `beta`.
  When the first concept exercise reaches `beta`, also set `status.concept_exercises` to `true` at the top of `config.json`.
