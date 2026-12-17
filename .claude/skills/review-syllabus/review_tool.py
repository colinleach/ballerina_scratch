#!/usr/bin/env python3
"""Helper for the review-syllabus skill.

Run from the root of the Ballerina track repository:

    review_tool.py prepare OUT [--batch-size N]
    review_tool.py run OUT EXERCISE [SOLUTION.bal]
    review_tool.py verify OUT

prepare  fills OUT, a new or empty directory outside the repository, with:
         - snapshot/   the concepts and concept exercises, without design.md;
         - brief.md    the reviewers' brief, with each concept's prerequisite chain;
         - batches.md  the concepts split into batches, in prerequisite order;
         - reports/    an empty directory for the reviewers' reports.
run      runs an exercise's tests with `bal test --offline` in a temporary
         directory, against SOLUTION, or against the stub if none is given.
         Every test is run, as the test runner does, even one marked
         `enable: false`.
verify   runs every exemplar, which must pass, and every stub, which must
         compile and fail every test.  It also counts the exemplars'
         compiler warnings (check that the instructions explain any), and
         reports Ballerina files that `bal format` would change.

run and verify read only OUT/snapshot, so they work from any directory.
"""

import argparse
import json
import os
import re
import shutil
import signal
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
TIMEOUT = 120


def load_syllabus(config):
    """Return (order, exercises, ancestors); order lists prerequisites first."""
    exercises = {}
    for ex in config["exercises"].get("concept", []):
        if ex.get("status") == "deprecated":
            continue
        for concept in ex["concepts"]:
            exercises[concept] = ex
    listed = [c["slug"] for c in config["concepts"]]
    prereqs = {c: exercises[c]["prerequisites"] if c in exercises else [] for c in listed}

    ancestors = {}

    def find(c, path=()):
        if c in path:
            sys.exit("error: the prerequisites have a cycle: " + " -> ".join(path + (c,)))
        if c not in prereqs:
            sys.exit(f"error: `{path[-1]}` has an unknown prerequisite `{c}`")
        if c not in ancestors:
            ancestors[c] = set(prereqs[c]).union(*(find(p, path + (c,)) for p in prereqs[c]))
        return ancestors[c]

    for c in listed:
        find(c)

    # config.json's order, except that a concept never comes before a
    # prerequisite; concepts with no exercise go last.
    order, waiting = [], [c for c in listed if c in exercises]
    while waiting:
        c = next(c for c in waiting if ancestors[c] <= set(order))
        order.append(c)
        waiting.remove(c)
    order += [c for c in listed if c not in exercises]
    return order, exercises, ancestors


def split(items, size):
    """Split items into runs of at most size, as even as possible."""
    count = -(-len(items) // size)
    base, extra = divmod(len(items), count)
    result, start = [], 0
    for i in range(count):
        end = start + base + (i < extra)
        result.append(items[start:end])
        start = end
    return result


def prepare(out, size):
    if not Path("config.json").exists() or not Path("exercises/concept").is_dir():
        sys.exit("error: run this from the root of the track repository")
    repo = Path.cwd().resolve()
    out = out.resolve()
    if out == repo or repo in out.parents:
        sys.exit("error: OUT must be outside the repository")
    if out.exists() and any(out.iterdir()):
        sys.exit(f"error: {out} is not empty")

    order, exercises, ancestors = load_syllabus(json.loads(Path("config.json").read_text()))
    snapshot = out / "snapshot"
    ignore = shutil.ignore_patterns("design.md", "target")
    shutil.copytree("concepts", snapshot / "concepts", ignore=ignore)
    shutil.copytree("exercises/concept", snapshot / "exercises/concept", ignore=ignore)
    shutil.copy("config.json", snapshot)
    (out / "reports").mkdir()

    table = ["| Concept | Exercise | Concepts the learner knows |", "| --- | --- | --- |"]
    for c in order:
        if c in exercises:
            known = ", ".join(a for a in order if a in ancestors[c]) or "(none)"
            table.append(f"| {c} | {exercises[c]['slug']} | {known} |")
        else:
            table.append(f"| {c} | (docs only) | (no prerequisites in config.json) |")

    brief = (HERE / "brief.md").read_text()
    for key, value in {"{{OUT}}": str(out), "{{TOOL}}": str(Path(__file__).resolve()),
                       "{{REPO}}": str(repo), "{{CHAINS}}": "\n".join(table)}.items():
        brief = brief.replace(key, value)
    (out / "brief.md").write_text(brief)

    lines = ["# Batches", ""]
    batches = split(order, size)
    for i, batch in enumerate(batches, 1):
        lines += [f"## batch-{i}", ""]
        first = set.intersection(*([ancestors[c] for c in batch if c in exercises] or [set()]))
        before = [a for a in order if a in first and a not in batch]
        lines.append("Known to the learner in every concept of this batch: " + (", ".join(before) or "nothing") + ".")
        lines.append("")
        for c in batch:
            lines.append(f"- {c} ({exercises[c]['slug'] if c in exercises else 'docs only'})")
            unrelated = [d for d in batch if d != c and d in exercises and c in exercises
                         and d not in ancestors[c] and c not in ancestors[d]]
            if unrelated:
                lines.append(f"  - on another branch from: {', '.join(unrelated)}")
        lines.append("")
        (out / f"batch-{i}").mkdir()
    (out / "structure").mkdir()
    (out / "batches.md").write_text("\n".join(lines))

    taught = sum(c in exercises for c in order)
    print(f"{taught} concepts with an exercise, {len(order) - taught} docs only, "
          f"{len(batches)} batches")
    print(f"Wrote {out}/: snapshot/, brief.md, batches.md, reports/")


def run_command(command, cwd):
    """Return (exit status or None for a timeout, output)."""
    # A new session, so that a timeout also kills the JVM that bal started.
    process = subprocess.Popen(command, cwd=cwd, stdout=subprocess.PIPE,
                               stderr=subprocess.STDOUT, text=True, errors="replace",
                               start_new_session=True)
    try:
        text, _ = process.communicate(timeout=TIMEOUT)
    except subprocess.TimeoutExpired:
        os.killpg(process.pid, signal.SIGKILL)
        process.communicate()
        return None, f"timed out after {TIMEOUT} seconds\n"
    # Leave out the JVM's own warnings, which are not about the code.
    text = "".join(line for line in text.splitlines(keepends=True)
                   if not line.startswith("WARNING: "))
    return process.returncode, text


def build_and_run(out, slug, solution):
    """Return (exit status or None for a timeout, output)."""
    source = out.resolve() / "snapshot/exercises/concept" / slug
    if not source.is_dir():
        sys.exit(f"error: no concept exercise `{slug}` in the snapshot")
    snake = slug.replace("-", "_")
    with tempfile.TemporaryDirectory() as tmp:
        for name in ("Ballerina.toml", "Dependencies.toml"):
            if (source / name).exists():
                shutil.copy(source / name, tmp)
        shutil.copytree(source / "tests", Path(tmp) / "tests")
        shutil.copy(solution or source / f"{snake}.bal", Path(tmp) / f"{snake}.bal")
        for test in (Path(tmp) / "tests").rglob("*.bal"):
            test.write_text(re.sub(r"\benable:\s*false\b\s*,?", "", test.read_text()))
        return run_command(["bal", "test", "--offline"], tmp)


def unformatted(source):
    """Return the Ballerina files of an exercise that `bal format` would change."""
    changed = []
    for path in sorted(source.rglob("*.bal")):
        with tempfile.TemporaryDirectory() as tmp:
            copy = Path(tmp) / path.name
            shutil.copy(path, copy)
            run_command(["bal", "format", str(copy)], tmp)
            if copy.read_text() != path.read_text():
                changed.append(str(path.relative_to(source)))
    return changed


def counts(text):
    """Return (passing, failing) from bal test's output, or None."""
    passing = re.search(r"^\s*(\d+) passing", text, re.M)
    failing = re.search(r"^\s*(\d+) failing", text, re.M)
    if not passing or not failing:
        return None
    return int(passing.group(1)), int(failing.group(1))


def verify(out):
    bad = 0
    root = out.resolve() / "snapshot/exercises/concept"
    for source in sorted(p for p in root.iterdir() if p.is_dir()):
        slug = source.name
        snake = slug.replace("-", "_")
        problems, notes = [], []
        status, text = build_and_run(out, slug, source / ".meta/reference" / f"{snake}.bal")
        result = counts(text)
        if status != 0 or not result or result[1] != 0:
            problems.append("exemplar fails")
        warned = len(re.findall(r"^WARNING \[", text, re.M))
        status, text = build_and_run(out, slug, None)
        result = counts(text)
        if re.search(r"^ERROR \[|compilation contains errors", text, re.M):
            problems.append("stub does not compile")
        elif status is None or not result:
            problems.append("stub does not run to the end")
        else:
            if result[0]:
                notes.append(f"stub passes {result[0]} of {sum(result)}")
            if not result[1]:
                problems.append("stub passes every test")
        if warned:
            notes.append(f"exemplar gives {warned} compiler warnings")
        changed = unformatted(source)
        if changed:
            notes.append("bal format would change " + ", ".join(changed))
        print(f"{slug}: {'; '.join(problems) or 'ok'}{' (' + '; '.join(notes) + ')' if notes else ''}")
        bad += bool(problems)
    print(f"\n{bad} exercises with problems")
    return 1 if bad else 0


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)
    p = commands.add_parser("prepare")
    p.add_argument("out", type=Path)
    p.add_argument("--batch-size", type=int, default=5)
    p = commands.add_parser("run")
    p.add_argument("out", type=Path)
    p.add_argument("exercise")
    p.add_argument("solution", type=Path, nargs="?")
    p = commands.add_parser("verify")
    p.add_argument("out", type=Path)
    args = parser.parse_args()
    if args.command == "prepare":
        if args.batch_size < 1:
            parser.error("--batch-size must be at least 1")
        prepare(args.out, args.batch_size)
        return 0
    if args.command == "run":
        status, text = build_and_run(args.out, args.exercise, args.solution)
        print(text, end="")
        return 1 if status is None else status
    return verify(args.out)


if __name__ == "__main__":
    sys.exit(main())
