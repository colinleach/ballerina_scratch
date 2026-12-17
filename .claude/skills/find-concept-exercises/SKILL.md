---
name: find-concept-exercises
description: Search the other Exercism tracks for concept exercises and concept docs that teach a given concept, and recommend which to adapt for the Ballerina track. Use when asked which tracks have an exercise for a concept, what another track did for it, or where to start on a new Ballerina concept.
---

# Find Existing Concept Exercises

`../../exclones/` (that is, `/home/colin/Dropbox/code/exclones/`) holds read-only clones of every Exercism track.
Its `CLAUDE.md` describes the layout.

## Search the index

Two index files sit at the top of `../../exclones/`:

- `concept_exercises.md`: one line per concept, `concept [N]: track/exercise, ...`.
  Search it with `grep -i '^<slug>' concept_exercises.md`.
- `concept_exercises.tsv`: one row per exercise, with columns `track`, `exercise`, `status`, `concepts`.

Concept slugs are kept as each track spells them (`string` and `strings` are separate entries).
Keep searches loose: try singular and plural, synonyms (`conditionals` / `if-statements`), and a partial match.

If the index looks stale, it can be refreshed with `./update-all.sh && python3 concept_exercises.py` in `../../exclones/`; ask before running it, since it pulls every clone.

## Read the content, not only the slug

For each promising candidate, read `exercises/concept/<exercise>/.docs/instructions.md` and `.meta/design.md` in that track.
The finished Scheme syllabus in `../scheme_scratch/` and the Fortran one in progress in `../fortran_scratch/` (`concepts/` and `exercises/concept/` in each) are other sources, and newer than their clones.
Many tracks reuse the same story (`lasagna`, `log-levels`, `mixed-juices`, `cars-assemble`).
A story that fits Ballerina matters more than an exact slug match.

Also note whether the candidate teaches one concept or several: the Ballerina syllabus keeps one concept per exercise.

## What to return

1. A short table of candidates: track, exercise, concepts taught, status (`wip`, `beta`, ...).
2. A recommendation of which to adapt, and why.
   Prefer Julia and R: they are in the user's own style.
   For content, also look at tracks whose languages are closest to Ballerina: Go (errors as values, structs), TypeScript (union types, structural typing), and Java or C# (syntax, classes).
   Flag exercises that teach several concepts at once, since they would need splitting, and stories that depend on something Ballerina lacks, such as exceptions, inheritance or `null`, or that need anything outside the modules bundled with the distribution.
   A story that already has a website icon saves requesting one: see `../scheme_scratch/docs/website-icon-descriptions.md`.
