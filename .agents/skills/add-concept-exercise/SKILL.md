---
name: add-concept-exercise
description: >-
  Scaffold a complete concept exercise for the Exercism Tcl track, given a
  concept slug. Creates the exercise directory under exercises/concept/, all
  student-facing and meta files, and the track-level config.json entry, then
  validates everything. Use when asked to add or scaffold a concept exercise
  for an existing concept.
---

# Add a Concept Exercise (Tcl track)

This track is building out its concept exercises under `exercises/concept/<slug>/`.
This skill walks through adding one cleanly, using `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` and `concepts/<slug>/` as the starting point.

## Inputs

Collect these before starting (ask the user for anything missing):

- **concept slug** (required): one of the slugs in `concepts/` and in the top-level `config.json` `concepts` array.
- **exercise slug** (required): kebab-case, matching `[a-z0-9-]+`, named after the **story/theme**, NOT after the concept (`lasagna`, `bird-count`, `log-line-parser` are good; `quoting-and-substitution` is not).
- **exercise name** (required): display name, e.g. `Lucian's Luscious Lasagna`.
- **story/theme**: a short narrative framing the tasks.
- **author handle**: the user's GitHub/Exercism handle for `.meta/config.json` (check `git config user.name` or existing `.meta/config.json` files and confirm if ambiguous).

Check `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` for the concept slug's **Prerequisites**, **Teaches** list, and **Concept Exercise Idea**.
Prefer reusing an existing Exercism story when one fits the concept: it comes with a ready-made exercise icon and cross-track familiarity.
The canonical story list is at <https://exercism.org/docs/building/tracks/stories>.
A novel story works too, but the exercise will need an icon eventually (see "Follow-ups" below).

## Prerequisites and concept documents

1. Verify that `concepts/<concept-slug>/` exists and is registered in `config.json`.
   If it does not exist, stop and suggest running the `create-concept-docs` skill first.
2. Read `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` and the target concept's `concepts/<concept-slug>/introduction.md` and `about.md` before writing anything.
3. Read [docs/track_topics/tcl-conventions.md](../../../docs/track_topics/tcl-conventions.md) and [docs/track_topics/validation.md](../../../docs/track_topics/validation.md).
4. Treat `concepts/<concept-slug>/` as fixed unless the user instructs you to edit it.
   In the Tcl track, `introduction.md` is concise for the exercise while `about.md` is the full post-exercise reference, so they are intentionally different.

## Choose the topics

The exercise does not need to cover every topic in the concept `about.md`.
Before writing any files, decide which topics from `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` and `concepts/<concept-slug>/introduction.md` the tasks will cover and which are out of scope.
If in doubt about whether to include or exclude a topic, ask the user.

## Step 1: Scaffold the exercise directory

Create `exercises/concept/<slug>/` (kebab-case directory) with these files.
Filenames use kebab-case matching `config.json` (`<slug>.tcl`, `<slug>.test`).

### `<slug>.tcl` -- student stub

- Use guiding comments only: describe the expected procedures or methods, arguments, return values, and structure without spoiling exact solution lines, commented-out answer code, or copy-pasteable expressions (for example, `# return [self]`).
- NEVER include a working solution in the stub.
- Do not include `throw {NOT_IMPLEMENTED} ...` in concept exercise stubs.

### `<slug>.test` -- tests

- Start with:

  ```tcl
  #!/usr/bin/env tclsh
  package require tcltest
  namespace import ::tcltest::*
  source testHelpers.tcl

  source "<slug>.tcl"
  ```

- **Concept exercise tests have NO `skip` directives.**
  `bin/test_one_exercise` skips the unskipped-test check automatically for `exercises/concept/`.
- Use `test <slug>-1 "..." -body { ... } -returnCodes ok -result ...` and keep test order aligned with the numbered tasks in `.docs/instructions.md`.
- Add a comment with the task ID and title before the first test of each task, matching the numbered task headings in `.docs/instructions.md` (e.g., `# 1. <Task Title>`), with a blank line before and after the comment.
- End the file with `cleanupTests` (required by `bin/test_one_exercise`).
- Tests are hand-written: concept exercises have no `.meta/generator.tmpl` or `.meta/tests.toml`, and `bin/generate-tests` does not apply.

### `testHelpers.tcl` -- test runner helper

Copy it verbatim from `lib/testHelpers.tcl` (or an existing practice exercise), e.g.:

```bash
cp lib/testHelpers.tcl exercises/concept/<slug>/
```

Do not modify it.
`bin/test_one_exercise` expects `testHelpers.tcl` in the exercise directory.

### `.docs/introduction.md` -- concept intro for this exercise

- Introduces the concept(s) the exercise teaches, as the student will see it alongside the exercise.
- Do not write or edit it by hand.
  Create `.docs/introduction.md.tpl` with this content, then generate `.docs/introduction.md`:

  ```markdown
  # Introduction

  %{concept:<concept-slug>}
  ```

  ```bash
  bin/configlet generate -e <slug> -u -y
  ```

  If `bin/configlet` does not exist, run `bin/fetch-configlet` first (only if fetching is acceptable).

- The generated file contains the whole concept introduction, including topics the exercise does not cover.
  That is expected.

### `.docs/instructions.md` -- story and tasks

- Open with the story, then numbered tasks (`## 1. ...`, `## 2. ...`).
- Each task states what procedure(s) to implement, their inputs, and expected return values; include short `tcl` code examples where helpful.
- Follow ventilated prose (`AGENTS.md`): one sentence per line, with a blank line before and after every heading and every list.

### `.docs/hints.md` -- hints

- A `## General` section, then one section per task mirroring the instruction headings.
- Nudge learners toward the right commands, options, and syntax patterns (e.g., `[...]`, `${...}`) without giving away exact solution lines or copy-pasteable expressions.
- Link to relevant reference docs (official Tcl 9.x manual pages at `https://www.tcl-lang.org/man/tcl9.0/` or `tcl9.1/`, and the track's own concept pages).
- Follow ventilated prose (`AGENTS.md`).

### `.meta/config.json` -- exercise metadata

```json
{
  "authors": [
    "<author-handle>"
  ],
  "files": {
    "solution": [
      "<slug>.tcl"
    ],
    "test": [
      "<slug>.test"
    ],
    "exemplar": [
      ".meta/exemplar.tcl"
    ]
  },
  "blurb": "<One-sentence description of what the exercise teaches.>"
}
```

Note the key is `exemplar`, not `example` -- concept exercises use an _exemplar_ solution, and the track-level `config.json` `files` section already maps `"exemplar": [".meta/exemplar.tcl"]`.

### `.meta/exemplar.tcl` -- reference solution

- The reference solution; must pass every test in `<slug>.test`.
- Follow [docs/track_topics/tcl-conventions.md](../../../docs/track_topics/tcl-conventions.md): 4-space indentation, Tcl core libraries only, LF line endings.
- Use idiomatic Tcl 9.x features where appropriate, and model clean style for learners.

### `.meta/design.md` -- design document

Follow ventilated prose (`AGENTS.md`) with this structure:

```markdown
# Design

## Goal

The goal of this exercise is to introduce <concept>.

## Learning objectives

- <specific, testable things the student learns>

## Out of scope

- <related things deliberately not covered>

## Concepts

The Concepts this exercise unlocks are:

- `<concept-slug>`

## Prerequisites

- `<prerequisite-concept-slug>`
```

Every learning objective must be addressable in the exercise itself.
For each objective, be able to point to where the student learns it (`.docs/introduction.md`, instructions, hints, stub comments) and, where practical, where the student practices it (a task in `.docs/instructions.md` and its tests).
If an objective is neither taught nor exercised, reword the objective or change the exercise.

## Step 2: Register the exercise in the track config

Edit the top-level `config.json`:

1. If there is no `exercises.concept` key yet, add it; otherwise append to it.
   Concept exercises are listed in syllabus order (prerequisites first):

   ```json
   "concept": [
     {
       "slug": "<slug>",
       "name": "<Exercise Name>",
       "uuid": "<new uuid>",
       "concepts": [
         "<concept-slug>"
       ],
       "prerequisites": [
         "<prereq-slug>"
       ],
       "status": "wip"
     }
   ]
   ```

2. Generate the UUID with `bin/configlet uuid` (or `uuidgen | tr '[:upper:]' '[:lower:]'`).
   Never reuse or invent non-random UUIDs.
3. New exercises start as `"status": "wip"`.
   Flip to `"beta"` (and later `"active"`) once reviewed.
4. `status.concept_exercises` at the top level stays `false` until the first concept exercise ships as `beta`/`active`; set it to `true` at that point.
5. Do not touch `exercises.practice` or `exercises.foregone`.
6. Preserve LF line endings and use `bin/configlet fmt` if formatting is needed.

## Step 3: Validate

Run these in order and report the results honestly (see [docs/track_topics/validation.md](../../../docs/track_topics/validation.md)):

1. **Learning objectives coverage review (manual):**
   For each learning objective in `.meta/design.md`, name the file(s) that address it (introduction, instructions task, hints, stub, or tests).
   Confirm no task requires knowledge listed under "Out of scope".
   Resolve any objective that is neither taught nor exercised before proceeding.

2. **Exercise tests against the exemplar:**

   ```bash
   bin/test_one_exercise exercises/concept/<slug>
   ```

   This copies `.meta/exemplar.tcl` over the stub name in a temp dir and runs `<slug>.test` with `RUN_ALL=1 tclsh`.
   It must pass all tests with zero skips.

3. **Configlet** (metadata/config consistency and formatting):

   ```bash
   bin/configlet fmt
   bin/configlet lint
   ```

   If `bin/configlet` cannot be run, say so -- never claim it passed.
   Lint fails if the generated `.docs/introduction.md` is missing.

4. **Review the diff:**
   Run `git status` and `git diff`.
   Changes should be limited to `exercises/concept/<slug>/` and the `exercises.concept` / `status` entries in `config.json`, with nothing under `concepts/` unless the user asked for it.

## Gotchas

- `tcltest` compares `-body` return values against `-result`.
  If temporary debugging output is needed, write to stderr (`puts stderr ...`) and remove it before finishing.
- Concept exercises have no `skip` directives and no `tests.toml` / `generator.tmpl`.
- `.docs/introduction.md` is generated.
  After changing an exercise's `.docs/introduction.md.tpl`, or when a concept introduction it references has changed, run `bin/configlet generate -e <exercise> -u -y`.
  To find exercises that reference a concept: `grep -l '%{concept:<concept-slug>}' exercises/concept/*/.docs/introduction.md.tpl`.
- Keep LF line endings everywhere and ventilated prose in all Markdown files.
- The stub must remain comments-only -- do not let exemplar code leak into it.
- If the user requests a change that alters `.meta/design.md` learning objectives or relies on a concept not covered in `.docs/introduction.md`, stop and point this out before making the edit, and ask if they want to proceed.

## Follow-ups (mention these to the user; do only if asked)

- Update `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` if the chosen story or scope differs from the roadmap note.
- If the story is novel (not forked from another track), the exercise needs an icon: open an issue in the `exercism/website-icons` repository.
- When the exercise (and enough of the syllabus) is ready for students, change its status from `wip` to `beta` and set top-level `status.concept_exercises` to `true`.

## Pull Request

When creating a PR for a new concept exercise, add these labels to the PR:

- `x:action/create`
- `x:module/concept-exercise`
- `x:type/content`
- `x:rep/large`
