# Syllabus review

## Method

- **Date**: 2026-12-18.
- **Commit**: `f9da10b` (Add the xml concept), working tree clean.
- **Scope**: the whole concept syllabus, 34 concepts (33 with a concept exercise, plus the docs-only `xml`); practice exercises left out.
- **Reviewers**: seven student reviewers, each a fresh agent that read only the snapshot (no `design.md`, roadmap, skills or git history), attempted each exercise from the docs before opening the exemplar or tests, and knew only the concepts up each chain; and one structure reviewer.

  | Batch | Concepts (exercises) |
  | ----- | -------------------- |
  | batch-1 | basics, booleans, numbers, conditionals, strings |
  | batch-2 | arrays, loops, match, nil, records |
  | batch-3 | union-types, errors, tuples, maps, string-templates |
  | batch-4 | code-points, function-parameters, higher-order-functions, sorting, enums |
  | batch-5 | decimal, query-expressions, query-aggregation, tables, readonly |
  | batch-6 | objects, object-types, json, regular-expressions, bitwise-operations |
  | batch-7 | recursion, randomness, dates-times, xml (docs only) |
  | structure | order, docs-only concepts, track files, consistency, difficulty, checks, readiness |

- **Raw reports**: kept only in a temporary scratch directory, not in the repository.
- **Checking findings**: every Must Fix was reproduced with `bal run --offline` or checked against the files (see the table). No finding was dropped; one detail was corrected (the structure reviewer gave the corrupted hints file as 55 KB; it is 497 KB).

## Summary

The syllabus is in good shape.
Every exemplar passes and every stub compiles and fails cleanly; `bal format`, `configlet lint` and `bin/check-prerequisites` are all clean; and every example the reviewers ran, several hundred in all, gave the result its docs show, apart from the items below.

**30 of 33 exercises were solved on the first run**, and the other 3 on the second:

- `inventory-management` and `high-score-board`: `removeIfHasKey(...)` called as a statement, giving `variable assignment is required`;
- `party-robot`: a variable named `table`, a reserved word.

**What blocks a launch**:

1. `authentication-system/.docs/hints.md` is corrupted, and committed so (since `b5495ec`).
2. A handful of wrong statements and examples in the docs (the Must Fix table).
3. The shared docs (`tests.md`, `TESTS.md`, `INSTALLATION.md`) contradict concept exercises and the distribution.
4. Launch settings in `config.json`: `status`, practice exercises' `practices`/`prerequisites`, and `ballerina_version`.

## Must Fix

| # | File | Problem | Fix | Confirmed |
| - | ---- | ------- | --- | --------- |
| 1 | `exercises/concept/authentication-system/.docs/hints.md` | 11,147 lines, 497 KB: the new task 4/5 hints were inserted between every character of the original. No `# Hints`, `## General` or tasks 1 to 3; `[concept-booleans]` undefined. | Rebuild: `# Hints`, General, tasks 1 to 5, link definitions. Splitting the file on the repeated block recovers the original text. | `wc`; `git log` shows it so since `b5495ec` |
| 2 | `concepts/basics/about.md:94-95` | `final int limit = 100;` is a syntax error (`invalid token 'limit'`), not the error shown. | Rename, e.g. `maxCount`. | `bal run` |
| 3 | `concepts/readonly/about.md:17-18` | The same `limit` example. | Rename, e.g. `maxTries`. | `bal run` |
| 4 | `exercises/concept/authentication-system/.docs/instructions.md:66-72` (task 5) | "whether it is read-only or not" invites `if identity is readonly { ... identity.eyeColor ... }`, which crashes the 2201.13 compiler (`Oh no, something really went wrong`). Only `about.md` warns. | Say in the task (or its hint) that no `is readonly` test is needed, or repeat the warning there. | `bal run`: crash reproduced |
| 5 | `concepts/errors/introduction.md:17` (and generated `factory-sensors/.docs/introduction.md`) | `[concept-union-types]` is used but never defined. | Add the definition; rerun `bin/configlet generate -e factory-sensors -u -y`. | `grep` |
| 6 | `concepts/match/about.md:33` | "`match` in Rust and Kotlin": Kotlin has `when`. | "`match` in Rust and `when` in Kotlin". | read |
| 7 | `concepts/regular-expressions/about.md:103` | `matchAt` must also run to the end of the string: ``re `b`.matchAt("abc", 1)`` is nil. | "like `isFullMatch`, but starting at index `i`". | `bal run` |
| 8 | `concepts/bitwise-operations/about.md:121` | `>>` and `>>>` on a `byte` give a `byte`, and `&` gives a `byte` if either operand is one. | Reword as batch-6 suggests. | `bal run` |
| 9 | `config.json` (`secrets` prerequisites), `concepts/bitwise-operations/introduction.md:64`, `secrets/.docs/hints.md:29` | Task 5 needs `==`/`!=`, taught in `conditionals`, which is not up the chain (`numbers` only). | Add `conditionals` as a prerequisite (roadmap too), or teach `==`/`!=` in one sentence. | `config.json` |
| 10 | `concepts/dates-times/introduction.md:42-46`, `booking-up-for-beauty/.docs/hints.md:36` | `utcAddSeconds` takes a `time:Seconds` (a `decimal`); an `int` variable or `const int` gives `expected '...:Seconds', found 'int'`, which the learner cannot decode. The hint's "24 × 60 × 60" invites it. | Say so in the introduction; show a literal in the hint. (Batch-7 graded this "close to Must Fix".) | `bal run` |
| 11 | `exercises/shared/.docs/tests.md:5-9`, `docs/TESTS.md:29-61` | Say only the first test is enabled; concept exercises enable all. | Cover both kinds; document `--offline` and `--groups task-N`. | read |
| 12 | `docs/INSTALLATION.md:5` | "2201.5.0 and above"; exercises need 2201.13. | 2201.13.x (with `ballerina_version`). | read |

## Themes

1. **A result that must be used.**
   `removeIfHasKey` cost two reviewers a run (maps, tables). The maps and tables introductions show it only as an expression with `// =>`; tables even says it "does nothing" if the key is missing. Show `_ = m.removeIfHasKey(k);` in both.
2. **Reserved words as names.**
   `limit` in two `about.md` examples (Must Fix 2, 3), and `table` as the natural variable in `party-robot`. A hint in party-robot, and perhaps a note in basics' about.md on reserved words, would help.
3. **Introductions that lean on `about.md` or other branches.**
   String indexing (code-points relies on `strings/about.md`), `?.` (tables introduction; only `records/about.md` teaches it), the `import` rule (only sorting and regular-expressions explain why `array:` needs one and `int:` does not), and `abs` (decimal).
   `arrays/about.md` and `loops/about.md` assume Strings, which is on another branch.
4. **A rule stated in words only, where the exercise needs code.**
   `is` on a record type (union-types: a literal passed as `anydata` is a `map`, so `is NumberBox` is false), `e.detail().temperature` (errors), record literals in `select` (query-expressions), `return check x.id` being a compile error (json), compound assignment to an array member or field (loops, records), and `sum`/`count` giving 0 on no values (query-aggregation).
5. **Compiler messages the student cannot connect to the rule.**
   `undefined function 'sum'` (query-aggregation), the `isolated` errors for sort keys (sorting), the `readonly` crash (Must Fix 4), `Seconds` versus `int` (Must Fix 10). Quote the message beside the rule in the introduction.
6. **Instruction examples that are not tests.**
   squeaky-clean, lasagna-master, factory-sensors and party-robot each have an example in the instructions that no test checks.
7. **Thin failure messages.**
   `assertTrue` with no message in pipers-pie task 3 shows only "Assertion Failed!".

## Findings by concept

Must Fix items are in the table above and not repeated.

### basics / lasagna

Ready; 10/10 first run.
- Nit: `about.md:59` says a missing `return` is always a compile error; for `int?` it is a warning.

### booleans / annalyns-infiltration

Ready; 30/30 first run.
- Nit: the exemplar's second branch omits `!petDogIsPresent`; a literal reading of the instructions may be easier to compare.

### numbers / currency-exchange

Ready; 28/28 first run.
- Suggestion: `introduction.md:38`, simplify "except by `*`, `/` and `%`".
- Nit: exemplar, bracket `(<int>float:floor(amount)) / denomination`.

### conditionals / cars-assemble

Ready; 21/21 first run.
- Suggestion: `introduction.md:18-19`, say that `price == 2` is a compile error (a literal is not converted for a comparison), which numbers' introduction otherwise seems to contradict.
- Suggestion: `?:` is taught but not practised.

### strings / log-levels

Ready; 24/24 first run.
- Nit: `about.md:9` says quoted identifiers are not covered; basics' about.md covers them.
- Nit: `about.md:100-101` abbreviates panic messages.

### arrays / elyses-enchantments

Ready; 36/36 first run.
- Suggestion: `about.md:8,13,49,95` assume Strings (off the chain).
- Nit: `about.md:23` uses `io:println` and `toString()` untaught.

### loops / bird-watcher

Ready; 23/23 first run.
- Suggestion: `introduction.md:21-26`, show `counts[i] += 1`.
- Nit: `about.md:48` compares with `substring` (Strings is off the chain).

### match / blackjack

Minor fixes; 51/51 first run.
- Nit: show a guard on a constant pattern (`21 if dealer < 10`) in the introduction.

### nil / name-badges

Ready; 13/13 first run. No findings.

### records / need-for-speed

Minor fixes; 17/17 first run.
- Suggestion: `introduction.md:17` says a type used by the tests "must be" `public`; the tests share the module, and a non-public type only warns (`attempt to expose non-public symbol`).
- Nit: `about.md:175` redeclares `x`, `y`.
- Nit: show `p.y += 1` in the introduction.

### union-types / sorting-room

Minor fixes; 28/28 first run.
- Suggestion: `introduction.md:29`, an example of `is NumberBox`, and the caveat that an untyped literal is a `map`.
- Suggestion: `introduction.md:48-51`, a code example for `anydata`.
- Nit: `instructions.md:20` "rounded to the nearest" (it rounds halves to even).

### errors / factory-sensors

Ready (apart from Must Fix 5); 18/18 first run.
- Suggestion: `introduction.md:105`, show `e.detail().temperature` in code.
- Nit: the instructions' `monitorMachine` examples are not tests.

### tuples / tisbury-treasure-hunt

Minor fixes; 23/23 first run.
- Suggestion: rename `azaraRecord`, `compareRecords`, `createRecord` and "Combine matched records" to "entry", since "record" is a Ballerina type kind.
- Nit: `[string, int][]` appears only in about.md.

### maps / inventory-management

Minor fixes; passed on run 2.
- Suggestion: `introduction.md:48-54`, show `_ = stock.removeIfHasKey(...)`.
- Suggestion: narrowing across `&&` (`x is int && x > 0`) is used by the exemplar but not taught.
- Nit: hints say "nilable"; the syllabus says "optional type".
- Nit: no example of `get`.

### string-templates / party-robot

Minor fixes; passed on run 2.
- Suggestion: hint for task 3 that `table` is reserved.
- Nit: the instructions' examples are not tests.

### code-points / squeaky-clean

Minor fixes; 27/27 first run.
- Suggestion: `introduction.md:20` relies on string indexing, which the Strings introduction does not show.
- Nit: the instructions' `clean` example is not a test.
- Nit: string `+=` is used without comment.

### function-parameters / lasagna-master

Minor fixes; 20/20 first run.
- Suggestion: the student never writes a default, named argument, rest parameter or spread; add a task whose solution makes such calls.
- Nit: `scaleRecipe` example not tested.

### higher-order-functions / cheese-club

Ready; 23/23 first run. No findings.

### sorting / ordering-ordeal

Minor fixes; 18/18 first run.
- Suggestion: `introduction.md:68-69`, quote the `isolated` errors, and say a named key function must be `isolated function`.
- Suggestion: `introduction.md:17-25`, explain why `array:` needs an import and `int:` does not.
- Suggestion: task 4 repeats task 3; make it a two-level order.
- Nit: `about.md:21` cites an `io` import the Basics introduction lacks.
- Nit: `instructions.md:9`, the story's reason does not hold.

### enums / logs-logs-logs

Ready; 22/22 first run.
- Nit: the introduction shows `enum`, the stub `public enum`.

### decimal / interest-is-interesting

Minor fixes; 35/35 first run.
- Suggestion: `instructions.md:46-52`, a negative balance makes the natural loop endless; say the balance is positive.
- Nit: `introduction.md:21`, `*` accepts an `int` on either side.
- Nit: `introduction.md:60`, `abs` untaught.
- Nit: `about.md:94` relies on Strings and errors.

### query-expressions / boutique-suggestions

Ready; 17/17 first run.
- Suggestion: `introduction.md:39`, show a record literal in `select`.
- Nit: `withTax` holds `price * 2`.

### query-aggregation / boutique-inventory

Minor fixes; 18/18 first run.
- Suggestion: `introduction.md:72`, quote `undefined function 'sum'`.
- Suggestion: `introduction.md:83`, `sum` and `count` give 0 on no values.
- Suggestion: test a negative limit.
- Nit: "panics" is not defined on this branch.
- Nit: `about.md:113`, `avg`'s `decimal` is off the chain.
- Structure: the longest introduction (five clauses); the likeliest "too much at once". The roadmap already split the query concept in two (2026-12-17).

### tables / high-score-board

Minor fixes; passed on run 2.
- Suggestion: `introduction.md:73`, `removeIfHasKey` returns a value that must be used.
- Suggestion: `introduction.md:52`, `?.` is untaught here.
- Nit: `about.md:57` abbreviates an error.

### readonly / authentication-system

Needs work (Must Fix 1, 3, 4); 17/17 first run.

### objects / jedliks-toys

Ready; 17/17 first run.
- Nit: `about.md:65` wording.
- Nit: `introduction.md:53` unlinked "arrays".
- Nit: test a zero battery drain.

### object-types / airport-robot

Ready; 12/12 first run.
- Nit: `about.md:75`, "as its first line" is a convention.
- Nit: say a class with no fields needs no `init`.
- Structure: the deepest exercise is one of the lightest.

### json / githup-api

Minor fixes; 24/24 first run.
- Suggestion: `introduction.md:42`, say `return check comment.id;` is a compile error.
- Suggestion: `introduction.md:11`, "constructors" → "literals".
- Nit: double blank line at 32-33.
- Nit: unlinked records and nil.
- Nit: long sentence at line 8.
- Nit: joke task titles (inherited from Elm).

### regular-expressions / regular-chatbot

Minor fixes; 23/23 first run.
- Suggestion: `about.md:77`, `includesMatch` is a `string` method.
- Suggestion: say in the introduction that `\w` matches accented letters, unlike JavaScript.
- Suggestion: anchor the exemplar's `(\w+), (\w+)`; `"Smith, John Paul"` currently matches (confirmed). Add a test.
- Nit: group 0 is a `Span`, not `Span?`.

### bitwise-operations / secrets

Minor fixes (Must Fix 8, 9); 24/24 first run.
- Nit: quote the `0b1010` error, `undefined symbol 'b1010'`.

### recursion / pipers-pie

Minor fixes; 16/16 first run.
- Suggestion: task 3 tests need failure messages.
- Suggestion: say a private helper is allowed.
- Nit: task 2's reason should be "`34!!` and larger".
- Nit: `about.md:4` "list".
- Nit: `about.md:123` array slices.

### randomness / captains-log

Minor fixes; 17/17 first run.
- Suggestion: the instructions omit the `|error` return types; booking-up-for-beauty states them.
- Nit: `foreach int _`.

### dates-times / booking-up-for-beauty

Minor fixes (Must Fix 10); 26/26 first run.
- Suggestion: task 4, the day has no leading zero; add a morning example.
- Suggestion: the exemplar should pad with `padZero(2)`.
- Nit: `check ... < ...` in `hasPassed`.
- Nit: two test names differ only by "WhenChecked".
- Nit: stray blank line in `about.md:60-62`.
- Nit: "if run during 2025".

### xml (docs only)

Minor fixes.
- Suggestion: `introduction.md:42`, show `check book.id` rather than deferring to about.md.
- Suggestion: `introduction.md:14`, show a `${}` example.
- Nit: `about.md:46`, the `` xml `` `` span is not valid CommonMark.
- Nit: `about.md:6`, "XML literals" against "XML templates".
- Prerequisites: two reviewers found that its docs assume `string-templates` and errors as well as `query-expressions` (the roadmap lists only `query-expressions`). Nothing links to it, and as a docs-only concept no exercise can unlock it. The roadmap decided docs only on 2026-12-17; the structure reviewer suggests `practices: ["xml"]` on `basics-transformation-xml`, a link from `json/about.md`, or dropping it from `concepts[]` until it has an exercise.

## Structure and readiness

- **Order**: sensible for a newcomer; no introduction uses a feature from outside its chain without explaining it.
- **Gaps**: concurrency, services and clients, and streams. The roadmap left concurrency out on purpose, but two of the track's six `key_features` depend on them, and 9 practice exercises are services. `do { } on fail` and printing with `io:println` are taught nowhere.
- **`tables`** relies on `readonly` key fields without the `readonly` concept; its introduction explains them in a line, which works.
- **Track files**:
  - Suggestion: `exercises/shared/.docs/help.md:5` links to a 404 (`/learn/get-started-with-ballerina/`) and has "you're".
  - Suggestion: every practice exercise has empty `practices` and `prerequisites`, so all would unlock at once.
  - Nit: `docs/ABOUT.md`, `LEARNING.md` and `RESOURCES.md` are stale ("graphical", "transactional"), with inline links and trailing spaces; the "Graphical" key feature is stale too.
  - Nit: every concept exercise's `Dependencies.toml` says `distribution-version = "2201.13.2"` (the local `bal`); the practice ones say 2201.13.3.
  - Nit: `recursion/links.json` has only Wikipedia links; `randomness` and `dates-times` do not link the module API docs.
  - Nit: some fences are `text` or `json`.
  - Suggestion: `bin/check-prerequisites` still has empty `FEATURES`/`ALLOWED`, so its exemplar heuristic never runs.
- **Consistency**: placeholders, instruction and hint layout, task groups, `// =>` results and terms are uniform; no contractions; `bal format` clean everywhere.
- **Difficulty**: rises steadily but gently (exemplars of 11 to 45 lines). Light for their place: `airport-robot`, `captains-log`, `lasagna-master`, `ordering-ordeal`. Heavy: `boutique-inventory`, `githup-api`.
- **Readiness**:
  1. fix the Must Fix items;
  2. in `config.json`, set `status.concept_exercises` to `true` and move the exercises from `wip` to `beta`;
  3. decide on `xml`;
  4. fill in the practice exercises' `practices` and `prerequisites`;
  5. fix `ballerina_version`;
  6. check that icons exist for the forked slugs (not confirmed);
  7. plan a test runner upgrade beyond version 1, so that results can show under tasks.

  No exercise has yet been run on the real test runner in Docker.

## Checks

| Check | Result |
| ----- | ------ |
| `review_tool.py verify` (every exemplar and stub, `bal format`) | 33 exercises ok, 0 with problems |
| `bin/configlet lint` | passes (it does not detect Must Fix 1 or 5) |
| `bin/configlet generate` | every introduction up to date |
| `bin/configlet fmt` | only `config.json` (the known `ballerina_version` key) |
| `bin/check-prerequisites`, `--strict` | 0 errors, 0 warnings |
| External links (structure reviewer) | 165 load; 1 is a 404 (`help.md`) |
| Must Fix reproductions (`bal run --offline`) | `limit`, `matchAt`, `byte` shifts, the readonly crash, `Seconds` versus `int`, and the unanchored regex all reproduced |
| Real test runner (Docker) | not run |

## Decisions

On 2026-12-18 the user chose to apply the Must Fix items and the Suggestions, but not the Nits, and to leave practice exercises alone for now.

### Applied

- All 12 Must Fix items.
  - Must Fix 1: the hints file was rebuilt from the original text recovered from the corrupted file. The corruption came from a scripted replacement whose search string was empty, so the new text went in between every character.
  - Must Fix 9: `secrets` now has `conditionals` as its prerequisite, in `config.json` and the roadmap, in place of `numbers`. The bitwise-operations introduction links the Conditionals concept for `==` and `!=`.
- Suggestions to concept docs: numbers, conditionals, arrays (`about.md` no longer assumes Strings), loops, records, union-types (an `anydata` example, and the caveat about `is` on a record literal), errors, maps, code-points, sorting (`isolated` key functions, and why `array` needs an import), query-expressions, query-aggregation, tables, json, regular-expressions (`includesMatch` and `\w`), and xml. `json/about.md` now links the XML concept.
- Suggestions to exercises:
  - `tisbury-treasure-hunt`: "record" is renamed to "entry" throughout.
  - `lasagna-master`: a new task 5, `planLasagna`, makes the student's own code call `preparationTime` with its default and `quantities` with a spread array. The task 4 example is now a test case.
  - `ordering-ordeal`: task 4 is now "by customer, then by arrival", which needs two sorts and relies on stability. The story's reason for scheduling big orders first is reworded.
  - Hints: `inventory-management` (narrowing across `&&`), `party-robot` (`table` is reserved), `pipers-pie` (a helper function is allowed), and `booking-up-for-beauty` (write `time:Seconds` directly).
  - Tests: a negative limit (`boutique-inventory`), failure messages in task 3 (`pipers-pie`), and a non-matching two-word first name (`regular-chatbot`, whose exemplar pattern is now anchored).
  - Instructions: `captains-log` gives its `|error` return types, `booking-up-for-beauty` says the day has no leading zero and shows a morning example, and `interest-is-interesting` says the balance is positive.
  - Exemplar: `booking-up-for-beauty` pads with `padZero(2)`.
- Track files: `exercises/shared/.docs/tests.md` and `docs/TESTS.md` now describe concept and practice exercises, with `--offline` and `--groups`. `docs/INSTALLATION.md` gives 2201.13. `help.md` has its 404 link and its contraction fixed. The `lasagna` hint uses `bal test --offline`.
- The roadmap gives `xml` the prerequisites `query-expressions`, `string-templates` and `errors`, and its introduction links the last two.

### Nits, applied later

- The `34!!` slip in `pipers-pie` was fixed in `03a8aae`.
- On 2026-12-18 the user had the other Nits applied, again leaving practice exercises alone:
  - concept docs: basics, strings, arrays, loops, match, records, tuples, maps, code-points, sorting, enums, decimal, query-expressions, query-aggregation, tables, objects, object-types, json, regular-expressions, bitwise-operations, recursion, dates-times and xml;
  - exemplars: annalyns-infiltration, currency-exchange, captains-log and booking-up-for-beauty;
  - tests: the instructions' examples added to factory-sensors, party-robot and squeaky-clean; a zero battery drain in jedliks-toys; a clearer test name in booking-up-for-beauty;
  - instructions: sorting-room (rounding halves to even) and booking-up-for-beauty (the year in an example);
  - track files: `docs/ABOUT.md`, `LEARNING.md`, `RESOURCES.md` and `INSTALLATION.md` rewritten in the house style; the stale "Graphical" key feature replaced by "Built for integration"; `distribution-version` set to 2201.13.3 in every concept exercise's `Dependencies.toml`; module API links added to `randomness` and `dates-times`, and a Ballerina by Example link to `recursion`; the rule for imports added to the dates-times introduction.
- Left as they are, as judgement calls:
  - the `text` and `json` fences, which mark content that is not Ballerina code;
  - githup-api's joke task titles, which are inherited from Elm.

### After the review

- Test case names without commas, after a run of the real test runner (2026-12-18): see `STATUS.md`.
- Deferred work, and decisions not recorded in the roadmap, are collected in `STATUS.md`.

### Not applied
- Suggestions about practice exercises (`practices` and `prerequisites`, and `practices: ["xml"]`), as the user chose.
- Practising `?:` in `cars-assemble`: the reviewer marked this optional, and no existing task needs it.
- Gaps that would extend the syllabus: concurrency, services and clients, streams, `do { } on fail`, and printing with `io:println`. These need `syllabus-design`, not a fix. The roadmap left concurrency out on purpose.
- Making `readonly` a prerequisite of `tables`: the reviewer offered keeping the one-line explanation as an equal option, and it is kept.
- Filling in `FEATURES` and `ALLOWED` in `bin/check-prerequisites`: this is a tooling task, left for a separate request.
- Launch settings (`status`, `ballerina_version`, icons, test runner version): these are decisions for the launch, not fixes.

### Checks after applying

| Check | Result |
| ----- | ------ |
| `review_tool.py verify` on a fresh snapshot | 33 exercises ok, 0 with problems |
| Exemplars of the changed exercises | all pass, with no warnings: lasagna-master 25, ordering-ordeal 19, regular-chatbot 24, boutique-inventory 19, pipers-pie 16, tisbury-treasure-hunt 23, booking-up-for-beauty 26 |
| Accretive check for the new tasks | lasagna-master tasks 1 to 4 (21 passing), ordering-ordeal tasks 1 to 3 (14 passing) |
| New and changed doc examples (`bal run --offline`) | all give the results shown |
| `bin/configlet generate` | 15 introductions regenerated; all up to date |
| `bin/configlet lint` | passes |
| `bin/configlet fmt` | only `config.json` (the known key) |
| `bin/check-prerequisites --strict` | 0 errors, 0 warnings |
| Flowchart | regenerated: the `secrets` arrow now comes from `conditionals` |
