---
name: review-concept-exercise
description: >-
  Perform a code review of an Exercism Tcl track concept exercise
  (exercises/concept/<slug>/) across four areas: instructions and hints
  documentation, stub interface, test completeness, and exemplar idiomaticity.
  Strictly read-only: runs read-only validation checks and reports findings
  with concrete suggested edits without modifying files. Use when asked for a
  code review, or to review, audit, or critique a concept exercise (given
  either an exercise slug or a concept slug).
---

# Review Concept Exercise

Review a Tcl track concept exercise (`exercises/concept/<slug>/`) for documentation quality, stub interface accuracy, test completeness, and idiomatic Tcl 9.x exemplar code.

**This is a strictly read-only skill.**
Do not create, edit, or delete any repository files.
Only read files, run read-only validation commands (`bin/test_one_exercise`, `bin/configlet lint`), and report your findings.

## Workflow

### 1. Identify the Exercise and Its Concept Context

1. Determine the target `<exercise-slug>` from the user's input:
   - If the user provides a path or slug that matches `exercises/concept/<slug>/`, use `<slug>` as `<exercise-slug>`.
   - If the user provides a concept slug instead (matching `concepts/<slug>/` or `config.json`'s `.exercises.concept[].concepts`), look up the corresponding exercise in `config.json` under `.exercises.concept` whose `concepts` array includes that concept slug (if multiple exercises match, ask the user which one to review).
   - If the user says something contextual such as "review this", infer `<exercise-slug>` from the exercise or concept most recently created or discussed in the conversation (for example, via `add-concept-exercise`).
   - Only ask the user to clarify if no exercise or concept can be identified from input or context.
2. Read `config.json` in the repository root under `.exercises.concept` to find `<exercise-slug>` and its associated `concepts` array, `prerequisites`, `practices`, and `difficulty`.
3. Read `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` to trace the concept's **Prerequisites**, **Teaches** list, and **Concept Exercise Idea**.
4. Read `concepts/<concept-slug>/introduction.md` (and `concepts/<prereq>/introduction.md` when needed) to establish exactly what the learner knows before starting the exercise.
5. Read [docs/track_topics/tcl-conventions.md](../../../docs/track_topics/tcl-conventions.md), [AGENTS.md](../../../AGENTS.md), and the **Learner Workflow and Persona** section of [review-concept-docs](../review-concept-docs/SKILL.md) so the documentation review adopts the same junior-developer persona.

### 2. Read All Exercise Files

Read the following files under `exercises/concept/<exercise-slug>/`:

1. `.docs/instructions.md`
2. `.docs/hints.md` (if present)
3. `.docs/introduction.md` and `.docs/introduction.md.tpl` (confirm `.docs/introduction.md.tpl` only contains `# Introduction` and `%{concept:<concept-slug>}` without extra/duplicate content, and `.docs/introduction.md` is in sync with `concepts/<concept-slug>/introduction.md`)
4. `.meta/config.json`
5. `<exercise-slug>.tcl` (the student stub)
6. `<exercise-slug>.test` (the test suite)
7. `.meta/exemplar.tcl` (the reference solution)
8. Confirm `testHelpers.tcl` exists and matches `lib/testHelpers.tcl`.

### 3. Run Read-Only Validation Checks

Run the track's read-only validation commands from the repository root and record their exact output:

1. Run `bin/test_one_exercise exercises/concept/<exercise-slug>` to verify `.meta/config.json`, `cleanupTests`, and that `.meta/exemplar.tcl` passes all tests in `<exercise-slug>.test`.
2. If `bin/configlet` is present, run `bin/configlet lint` (or note if `bin/configlet` is not installed, without fetching or installing anything).

### 4. Evaluate Across the Four Review Areas

#### A. Document Review (`.docs/instructions.md`, `.docs/hints.md`, and Metadata)

Check `.docs/instructions.md` (adopting the junior-developer learner persona from [review-concept-docs](../review-concept-docs/SKILL.md)):

- **Learner level and readability**: Evaluate from the perspective of a junior developer who knows basic C-like programming concepts, is new to Tcl, and has only read `concepts/<concept-slug>/introduction.md` and its prerequisites.
  Flag abrupt transitions, unclear or dense sentences, jargon without context, or cognitive overload.
- **Task completeness and clarity**: Opens with a clear story followed by numbered tasks (`## 1. ...`, `## 2. ...`).
  Every task clearly specifies the procedure name(s), parameter names/types/order, return value, edge cases, and error behavior (if any), with short `tcl` code examples where helpful.
- **Prerequisite alignment**: Uses only Tcl concepts, syntax, and terminology taught in `concepts/<concept-slug>/introduction.md` and its prerequisites in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, without assuming untaught concepts.
- **Markdown style (`AGENTS.md`)**:
  - Level-1 heading (`# ...`) and heading levels increase by at most 1.
  - Blank line before and after every heading and every list.
  - Ventilated prose (one sentence per line).
  - Reference-style markdown links (`[label][id]`) rather than inline links.

Check `.docs/hints.md` and metadata:

- `.docs/hints.md` has a `## General` section and task sections mirroring `.docs/instructions.md` headings.
- Hints nudge learners toward commands, options, and syntax patterns without spoiling exact solution lines or copy-pasteable expressions.
- Links point to official Tcl 9.x docs (`tcl9.0` or `tcl9.1`) or track concept docs, using ventilated prose and reference-style links.
- `.meta/config.json` defines `authors`, `files.solution` (`["<exercise-slug>.tcl"]`), `files.test` (`["<exercise-slug>.test"]`), `files.exemplar` (`[".meta/exemplar.tcl"]`), and a one-sentence `blurb`, and matches `config.json`.
- `.docs/introduction.md.tpl` contains `# Introduction` and `%{concept:<concept-slug>}` without duplicated or out-of-sync prose, and `.docs/introduction.md` matches the generated output.

#### B. Stub File Review (`<exercise-slug>.tcl`)

- **Interface match**: Every procedure described in `.docs/instructions.md` and invoked in `<exercise-slug>.test` is defined with the exact procedure name, parameter names, parameter order, and default values (if any).
- **Guiding comments only (no spoilers)**: Each procedure or method has concise guiding comments describing its purpose and structure without spoiling exact solution lines, commented-out answer code, or copy-pasteable expressions (for example, `# return [self]` or `# unexport canDrive`).
- **No solution or NOT_IMPLEMENTED throw**: Never contains working solution code, and does not contain `throw {NOT_IMPLEMENTED} ...` (concept exercise stubs leave procedure bodies with comments only).
- **Formatting**: 4-space indentation and LF line endings.

#### C. Test Suite Review (`<exercise-slug>.test`)

- **Boilerplate and structure**:
  - Starts with `#!/usr/bin/env tclsh`, `package require tcltest`, `namespace import ::tcltest::*`, `source testHelpers.tcl`, and `source "<exercise-slug>.tcl"`.
  - Contains **no `skip` directives** (concept exercise tests must all run).
  - Uses `test <exercise-slug>-<task>.<n> "..." -body { ... } -returnCodes ... -result ...` ordered to match the numbered tasks in `.docs/instructions.md`.
  - Ends with `cleanupTests`.
- **Completeness**:
  - Every procedure and every task in `.docs/instructions.md` has test coverage.
  - Every example shown in `.docs/instructions.md` is consistent with (and ideally covered by) the tests.
  - Boundary and edge cases (empty inputs, single-element inputs, zero/negative values, missing keys, etc.) and any documented error cases are tested.
  - Tests use `-returnCodes error` (and `-result` / `-match` where appropriate) for error cases rather than leaving error paths untested.

#### D. Exemplar Review (`.meta/exemplar.tcl`)

- **Idiomatic Tcl 9.x**:
  - Uses Tcl core libraries only (no external packages).
  - Braces all `expr` expressions (`expr {...}`) and `if` / `while` / `for` conditions to avoid double substitution and enable bytecode compilation.
  - Uses proper list, dictionary, and string commands (`list`, `lindex`, `lrange`, `lset`, `dict`, `string`, `foreach`, `dict for`, etc.) rather than fragile string manipulation on lists or unnecessary C-style loops.
  - Clear variable names, minimal complexity, no dead code or diagnostic `puts` statements.
- **Pedagogical alignment**:
  - Models clean style for learners using the target concept and its prerequisites.
  - Avoids untaught advanced Tcl features from later concepts in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` unless already covered by prerequisites.
- **Formatting**: 4-space indentation and LF line endings.

### 5. Present the Review

Organize the report into these sections:

1. **Summary**: Overall readiness of the exercise and a quick count of findings by severity.
2. **Validation Checks**: Exact commands run and their pass/fail results (or note if `bin/configlet` was unavailable).
3. **Instructions, Hints, and Metadata**: Findings for `.docs/instructions.md`, `.docs/hints.md`, and `.meta/config.json`.
4. **Stub Interface (`<exercise-slug>.tcl`)**: Findings for procedure signatures, comments, and formatting.
5. **Test Completeness (`<exercise-slug>.test`)**: Findings for coverage, edge/error cases, and `tcltest` structure.
6. **Exemplar Idiomaticity (`.meta/exemplar.tcl`)**: Findings for Tcl 9.x idioms, pedagogical alignment, and formatting.

Tag every finding with a severity level:

- **Must Fix**: Correctness bugs, failing tests, interface mismatches, missing task/edge-case coverage, working code or `NOT_IMPLEMENTED` in the stub, or untaught concepts that block learners.
- **Suggestion**: Clarity improvements, more idiomatic Tcl 9.x patterns, better hints, or stronger edge-case tests.
- **Nit**: Minor style, formatting, or ventilated-prose issues.

For every finding, include file path and line numbers, explain the issue clearly, and provide a concrete suggested edit or rewrite (without modifying any files).
If a section has no issues, state `No issues found.` explicitly.
