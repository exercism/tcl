---
name: review-concept-docs
description: >-
  Review Exercism Tcl track concept documents (introduction.md and about.md)
  from the perspective of a junior developer who has completed prerequisite
  concepts in the learning path. Strictly read-only: reports confusing
  sections, untaught ideas, and hard-to-read sentences without editing files.
  Use when asked to review, critique, or audit concept docs for readability
  and prerequisite alignment.
---

# Review Concept Docs

Review a concept's documentation (`concepts/<slug>/introduction.md` and `concepts/<slug>/about.md`) from the perspective of a junior developer learning Tcl.

**This is a strictly read-only skill.**
Do not create, edit, or delete any files, and do not run any commands that modify the repository.
Only read files and report your findings.

## Learner Workflow and Persona

Keep the Exercism learner's workflow in mind throughout the review:

1. The learner has completed all prerequisite concepts in the learning path graph.
2. The learner reads `concepts/<slug>/introduction.md` before and during the Concept Exercise.
3. The learner completes the Concept Exercise.
4. The learner optionally reads `concepts/<slug>/about.md` afterward as a deeper reference.

Adopt this persona while reading:

- You are a junior developer who is comfortable with basic programming concepts in another language, but new to Tcl.
- You understand general programming conventions from C-like languages -- such as double-quoted strings (`"..."`), braces (`{...}`) for grouping blocks, variables, functions, and basic arithmetic -- even though you do not yet know Tcl's specific quoting, substitution, or evaluation rules.
- You only know the Tcl syntax, commands, and idioms taught in the prerequisite concepts (and their transitive prerequisites) in the graph.
- You do not yet know Tcl concepts that appear later in the graph or in unrelated branches.

## Workflow

### 1. Identify the Concept and Its Prerequisites

1. Determine the target `<slug>` from the user's input.
   - If the user provides a concept slug, use it directly.
   - If the user says something contextual such as "review this", infer `<slug>` from the concept most recently created or discussed in the conversation (for example, via `create-concept-docs`).
   - Only ask the user to clarify `<slug>` if none was provided and none can be inferred from context.
2. Read `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` to find `<slug>`, its **Prerequisites**, its **Teaches** list, and its **Concept Exercise Idea**.
3. Trace the prerequisite graph in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` (and check existing `concepts/<prereq>/introduction.md` or `about.md` files when needed) to establish what the learner already knows.

### 2. Read the Concept Documents

1. Read `concepts/<slug>/introduction.md` carefully from start to finish as a first-time learner.
2. Read `concepts/<slug>/about.md` (if present) as a learner who has just finished the exercise and is looking for a clear reference.
3. Check `config.json` in the repository root under `.exercises.concept` for an exercise whose `concepts` array includes `<slug>`.
   If a matching exercise exists at `exercises/concept/<exercise-slug>/`, optionally skim `.docs/instructions.md` to check whether `introduction.md` prepares the learner for the exercise without spoiling the solution.

### 3. Evaluate and Collect Findings

Look for issues in four categories:

1. **Hard-to-understand sections**:
   - Mental models, examples, or transitions that feel abrupt, ambiguous, or under-explained for a junior Tcl learner.
   - Code examples whose output or behavior is not obvious without extra context.
   - In `introduction.md`, anything missing that a learner would need before attempting the exercise, or anything overly detailed that belongs in `about.md` instead.
2. **Untaught ideas**:
   - Tcl commands, flags, syntax rules, error behaviors, or terminology used without explanation that have not been taught in `<slug>`'s prerequisite concepts.
   - Implicit assumptions about Tcl semantics (such as quoting, substitution, variable scoping, or list representation) that were not covered earlier in the graph.
3. **Hard-to-read sentences**:
   - Long, dense, or multi-clause sentences that are difficult to parse on a first read.
   - Unclear pronouns, jargon without context, or awkward phrasing.
   - Sentences that break the repository's readability conventions (such as multiple sentences combined onto one line).
4. **Too much information**:
   - Whether the concept introduces too many Tcl commands, subcommands, flags, or distinct mental models for one concept and exercise.
   - Flag where the cognitive load feels overwhelming for a junior developer learning Tcl, and note whether parts of it might belong in a separate concept or be deferred from `introduction.md` to `about.md`.

### 4. Present the Review

Organize your report clearly by document (`introduction.md` first, then `about.md` if reviewed) and by category:

- **Summary**: Overall impression from the junior developer's perspective and whether the document fits its role in the Exercism workflow.
- **Hard-to-Understand Sections**: Quote or reference the section/line numbers, explain what felt confusing and why, and suggest a concrete change to improve it.
- **Untaught Ideas**: List each unintroduced command, syntax, or concept, where it appears, whether it belongs in a prerequisite concept or needs a brief inline explanation, and suggest how to revise the text.
- **Hard-to-Read Sentences**: Quote the sentence (with line numbers), explain what makes it hard to read, and suggest a simpler phrasing.
- **Too Much Information**: Note if the concept or document covers too many commands, subcommands, or ideas at once, and suggest what could be split into another concept or moved from `introduction.md` to `about.md`.

For every finding, include a concrete suggested edit or rewrite in the report (without modifying any files unless the user asks you to apply the changes).
If a document has no issues in a category, state that explicitly.
