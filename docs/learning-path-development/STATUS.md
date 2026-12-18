# Status, decisions and deferred work

This document records where the concept syllabus stands, what was decided outside the roadmap, and what is left to do.
Like the roadmap, it is for maintainers, and is not shown on the Exercism website.
It was written on 2026-12-18.

## Where things stand

- Every concept in `LEARNING_PATH_ROADMAP.md` is written and marked ✅: 34 concepts, 33 of them with a concept exercise, and `xml` docs only.
- All 33 concept exercises have `"status": "wip"` in `config.json`, so students cannot see them yet.
- A multi-agent student review of the whole syllabus was run on 2026-12-18.
  Its report, `syllabus-review.md` in this directory, lists every finding and, under **Decisions**, what was applied and what was not.
  Its Must Fix items, Suggestions and Nits were all applied (commits `ee41f0b`, `03a8aae` and `0a77e1d`), except those listed under Deferred work below.

## Decisions

These were decided during or after the syllabus review, and are not recorded in the roadmap's own entries.

- **Applied, not changed**:
  - `tables` keeps explaining `readonly` key fields in one line of its introduction, rather than making `readonly` a prerequisite.
  - The `text` and `json` code fences are kept for content that is not Ballerina code, although `CLAUDE.md` asks for `ballerina` fences.
  - `githup-api` keeps its joke task titles, which are inherited from Elm.
  - `cars-assemble` does not practise the conditional expression `?:`: no task needs it, and adding one was judged optional.
- **Track files**: `docs/ABOUT.md`, `LEARNING.md`, `RESOURCES.md` and `INSTALLATION.md` were rewritten in the house style, and the stale "Graphical" key feature in `config.json` was replaced by "Built for integration".
- **Test case names**: `dataProvider` case descriptions must not contain commas, since the test runner shows a comma as `%2C` (see below).
  Every concept exercise was fixed on 2026-12-18, and the `add-concept-exercise` and `review-concept-exercise` skills now say so.
- **`Dependencies.toml`**: generate it with the exemplar in place, in a scratch copy, never with the stub or in the exercise directory.
  A stub that does not import a module leaves it out of the lock file, and the solution then fails offline with `cannot resolve module`.
  The `add-concept-exercise` skill gives the commands.
  The concept exercises' files say `distribution-version = "2201.13.3"`, edited by hand, since the local `bal` writes its own version.

## The test runner

The real runner, `exercism/ballerina-test-runner`, was run in Docker on 2026-12-18 (image with Ballerina 2201.13.3), on copies of exercises, never on the repository:

```sh
docker run --rm --network none \
    -v <solution copy>:/mnt/exercism-iteration -v <output dir>:/mnt/exercism-output \
    exercism/ballerina-test-runner <slug> /mnt/exercism-iteration /mnt/exercism-output
```

- **Passing solutions**: the exemplars of `lasagna`, `annalyns-infiltration`, `captains-log`, `booking-up-for-beauty`, `githup-api`, `regular-chatbot`, `high-score-board`, `currency-exchange`, `elyses-enchantments`, `need-for-speed` and `tisbury-treasure-hunt` all pass.
  This includes the two that import `ballerina/random` and `ballerina/time`.
- **Failures**: `results.json` is version 1, one `pass` or `fail` and one message.
  On a failure, the message lists every test, the passing ones as `<name> || success`, and the failing ones with the assertion's expected and actual values and a long stack trace.
  A stub's message is 13 to 23 KB.
- **Compile errors**: the message is short and clear: `Compile Failed:` and the compiler's `ERROR [...]` lines.
- **Case names**: in a `dataProvider` test, each case is named `<test function>#<description>`, and a comma in the description is shown as `%2C`.
  Of the other characters tried (apostrophe, dot, colon, parentheses, hyphen, slash, question mark, plus and accented letters), none is changed.
- The container writes `target/` directories owned by root into the solution copy, which cannot then be deleted without root.

## Deferred work

Nothing here blocks the syllabus as written, but all of it comes before, or soon after, a launch.

- **Launch settings in `config.json`**:
  - move the concept exercises from `wip` to `beta`, and set `status.concept_exercises` to `true`;
  - fix `ballerina_version`, which says `2201.5.0` (`bin/configlet fmt` without `-e` would delete it, so edit it by hand).
- **Practice exercises**: their `practices` and `prerequisites` are all empty, so every one would be unlocked from the start, and no concept page would list them.
  Filling them in, for example `two-fer` practising `string-templates`, is the main piece of launch work left in `config.json`.
  The user chose to leave practice exercises alone during the review.
- **`xml`**: nothing on the website leads to it, as a docs-only concept; see its roadmap entry.
- **Icons**: every concept exercise is forked from another track (`forked_from` in its `.meta/config.json`), so the existing icons should apply, but this has not been checked against `exercism/website-icons`.
- **Test runner**: version 1 results cannot show tests under their tasks; an upgrade that maps the `task-N` test groups to tasks would help concept exercises.
- **`bin/check-prerequisites`**: `FEATURES` and `ALLOWED` are still empty, so its check that each exemplar uses only concepts up its chain never runs.
- **Syllabus gaps**: concurrency, services and clients, streams, `do { } on fail`, and printing with `io:println`; see the roadmap's open questions.
