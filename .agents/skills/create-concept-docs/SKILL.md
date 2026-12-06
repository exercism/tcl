---
name: create-concept-docs
description: >-
  Create Exercism concept documentation (concepts/<slug>/about.md,
  introduction.md, links.json, .meta/config.json) and register the concept in
  config.json based on docs/learning-path-development/LEARNING_PATH_ROADMAP.md. Use when asked to create,
  draft, or scaffold concept docs for a topic in the Tcl track learning path.
---

# Create Concept Docs

Create the Exercism concept documentation and `config.json` registration for a
concept in the Tcl track learning path.

## Guiding Principles

- **Pathway to fluency**: Concepts are the things a programmer needs to
  understand to be fluent in Tcl, ordered in the concept map from simple to
  complex ideas.
- **Right-sized concepts**: The corresponding Concept Exercise will practice
  what the concept document covers.
  Concept Exercises are intended to be easy for a Tcl expert and challenging—but
  not too difficult—for someone learning Tcl.
  Keep each concept focused on a single cohesive slice so it does not force the
  exercise to become too large.
- **Tone and voice**: Align the tone with the concept docs in the Exercism
  `jq` and `bash` tracks—clear, direct, practical, and idiomatic, without
  unnecessary fluff.
- **Suggest splitting when too large**: In Step 1 (or while drafting), if a
  concept's **Teaches** list covers too many distinct commands, idioms, or
  mental models for one exercise, **stop and suggest splitting it into multiple
  smaller concepts** before writing the files.

## Workflow

### 0. Check the current branch

Before starting, check the current git branch (e.g., `git branch --show-current`).
If you are on `main`, suggest creating a new branch named `concept-<slug>` before making any changes.

### 1. Look up the concept in the roadmap

1. Read `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` to locate the requested concept slug.
2. Note its **Prerequisites**, **Teaches** list (including Tcl 9.x features),
   and **Concept Exercise Idea**.
3. If the topic is not in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, stop and confirm the
   slug, prerequisites, and scope with the user before writing files.
4. Check whether `concepts/<slug>/` already exists so you do not overwrite
   existing work unintentionally.

### 2. Gather metadata

1. Determine the author handle for `.meta/config.json`:
   - Check `git config user.name` (or existing `.meta/config.json` files) and
     confirm the GitHub handle if it is ambiguous.
2. Generate a lowercase UUID v4 for `config.json`:
   - Run `bin/configlet uuid` (or `uuidgen | tr '[:upper:]' '[:lower:]'`).

### 3. Write `concepts/<slug>/introduction.md`

`introduction.md` is shown to learners before and during the Concept Exercise.

- Keep it concise and focused on what the learner needs to solve the exercise.
- Target experienced developers: explain Tcl's mental model and Tcl 9.x idioms
  clearly without over-explaining basic programming concepts.
- Include short, runnable Tcl 9.x code examples in fenced `tcl` code blocks.
- Do not spoil the exercise solution.
- Follow **ventilated prose** (`AGENTS.md`):
  - One sentence per line.
  - Blank line before and after every heading and every list.

### 4. Write `concepts/<slug>/about.md`

`about.md` is shown to learners after completing the Concept Exercise as a
lasting reference.

- Cover the full scope listed in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` for `<slug>`,
  including nuances, edge cases, common pitfalls, and Tcl 9.x features.
- Stay at the Tcl scripting layer (do not dive into the C API unless a concept
  explicitly calls for it).
- Include clear `tcl` code examples.
- Follow **ventilated prose** (`AGENTS.md`):
  - One sentence per line.
  - Blank line before and after every heading and every list.

### 5. Curate `concepts/<slug>/links.json`

Create `concepts/<slug>/links.json` as a JSON array of objects with `url` and
`description` keys:

```json
[
  {
    "url": "https://www.tcl-lang.org/man/tcl9.0/...",
    "description": "Concise description of the linked Tcl documentation."
  }
]
```

- Prefer official Tcl 9.x (`tcl-lang.org/man/tcl9.0/` or `tcl9.1/`) manual
  pages and authoritative Tcl documentation.
- Verify that every URL is real and accurate before writing it; never invent or
  guess documentation URLs.

### 6. Write `concepts/<slug>/.meta/config.json`

Create `concepts/<slug>/.meta/config.json`:

```json
{
  "authors": [
    "<github-handle>"
  ],
  "contributors": [],
  "blurb": "<Concise one-sentence summary of the concept.>"
}
```

### 7. Register the concept in `config.json`

1. Read `config.json` and check if `"concepts"` exists at the top level.
   - If not, add `"concepts": []`.
2. Add an entry for `<slug>` if it is not already present:

```json
{
  "uuid": "<generated-uuid>",
  "slug": "<slug>",
  "name": "<Human Readable Title>"
}
```

### 8. Validate

1. Run `bin/configlet fmt` if formatting of `config.json` or concept metadata
   is needed.
2. Run `bin/configlet lint` and ensure it exits with code 0.
3. Inspect `git status` and `git diff` to verify all created and modified files.

### 9. Pull Request

When creating a PR for new concept documents, add these labels to the PR:

- `x:action/create`
- `x:module/concept`
- `x:type/content`
- `x:rep/large`
