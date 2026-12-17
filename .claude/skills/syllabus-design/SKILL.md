---
name: syllabus-design
description: Propose an ordered syllabus of concepts and concept exercises for the Exercism Ballerina track, based on the syllabi of other tracks. Use when asked to plan, outline, extend or reorder the Ballerina syllabus, or to decide which concept comes next.
---

# Syllabus design

This never starts from a blank sheet.
Many other tracks have a syllabus, and they are not all equally successful.

## Tracks to copy from, best first

Clones are under `../../exclones/<track>/`; read `config.json` (`concepts[]` and `exercises.concept[]`) and `concepts/`.

1. **Julia** and **R**: the user wrote most of these, so they show the user's style, and how they keep to one concept per exercise.
2. **Scheme**, in `../scheme_scratch/`: the syllabus the user finished most recently.
   Its content is less relevant, but its `docs/learning-path-development/` shows the planning documents this track should end up with: the roadmap, `DECISIONS.md`, `REVIEW_GUIDE.md` and `REVIEW_TRACKER.md`.
   `../fortran_scratch/` is a syllabus in progress, planned the same way.
3. For content, the tracks whose languages are closest to Ballerina: **Go** (errors as values, structs, maps), **TypeScript** (union types, structural typing, nil-like values), and **Java** or **C#** (syntax, classes, objects).

To see which tracks teach a concept, use the `find-concept-exercises` skill or `../../exclones/concept_exercises.md`.
Ballerina by Example, <https://ballerina.io/learn/by-example/>, is ordered roughly as a learner meets the language, and is a good check that nothing is missing.

## Rules

These are enforced by `bin/configlet lint` or are track policy:

- The first concept is `basics`, taught by an exercise named `lasagna` (not a longer name such as `lucians-luscious-lasagna`).
- Concepts and concept exercises are strictly 1:1, as in Julia, R and Scheme: each exercise teaches exactly one concept, and each concept is taught by at most one exercise (none, if it is docs only).
- Every exercise except `lasagna` has one or more `prerequisites`, and each prerequisite must be a concept taught by some other exercise.
- The prerequisite graph has no cycles.
- Each exercise must be solvable with its own concept plus those up its prerequisite chain.

The 1:1 rule makes the start of the syllabus harder to design: `conditionals` and `numbers` tend to compete for which comes first.
On Scheme the user chose `booleans`, then `conditionals` and `numbers`, both depending only on `booleans`.
That choice has not been made for Ballerina: put it to the user.

## Ballerina-specific constraints

- Everything must run with Ballerina 2201.13.3 and `bal test --offline`, with no network, using only the modules bundled with the distribution (see **Ballerina** in `CLAUDE.md`).
  Nothing can come from Ballerina Central.
- `basics` already needs a lot: every solution is a module of `public function`s with typed parameters and return types, so it must cover enough to read a stub, and to replace a `panic` placeholder with a `return`.
- The test harness, `ballerina/test` as the test runner reports it, limits what an exercise can do: see **The test harness** in `CLAUDE.md`.
  Unlike Fortran, tests can check error values and panics, so an exercise can ask for errors.
  But the runner reports only pass or fail with a message, not tests under their tasks.
- Ballerina has features few other tracks teach, which need their own concepts and their own stories: for example nil and optional types, union types and type narrowing, error values and `check`, open and closed records, tables, `readonly` and immutability, query expressions, string templates, `decimal`, XML and JSON values, objects and classes, and concurrency (workers, `isolated`).
- Its network features (services, listeners and clients) are the language's selling point, and the track's existing practice exercises cover them; decide with the user whether the syllabus reaches them, since they test badly without a network.
- Ballerina has no exceptions, inheritance or `null`; stories built on these need adapting, or leaving out.

## What to produce

The plan lives in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, which the other skills read.
If it exists, read it first, and propose changes to it rather than starting again.
If not, this is the first run: create it once the user agrees to a proposal, modelled on `../scheme_scratch/docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, with its sections **Design principles**, **Open questions** and **Concepts**.

1. Show the proposal as an ordered table with the columns: concept slug, exercise slug, prerequisites, source track/exercise to adapt.
2. Once the user agrees, write it into the roadmap: one entry per concept, in syllabus order, in exactly this format, which the `flowchart` skill and `bin/check-prerequisites` parse:

   ```markdown
   ### `basics`

   - **Prerequisites**: None
   - **Teaches**: ...
   - **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): ...
   - **Note**: (only where needed)
   ```

   A concept without an exercise has `- **Concept Exercise**: None: docs only`.
   A finished concept has ` ✅` at the end of its heading.
   Do not change entries marked ✅ without asking, since their docs and exercise already exist.
   Record undecided choices under **Open questions**.
3. After changing the roadmap, run the `flowchart` skill to regenerate `docs/learning-path-development/flowchart.md`.
4. On request, a draft of `concepts[]` and `exercises.concept[]` for `config.json`, with `status: "wip"` and placeholder UUIDs that `bin/configlet uuid` will replace.
