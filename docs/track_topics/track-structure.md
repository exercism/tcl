# Track structure

How the Tcl track repository is organized.
Read this before adding, moving, or editing track content.

## Repository hierarchy

- `concepts/<slug>/`: concept documentation (`about.md`, `introduction.md`, `links.json`, `.meta/config.json`).
- `exercises/concept/<slug>/`: concept exercises (currently work-in-progress; `"concept_exercises": false` in `config.json`).
- `exercises/practice/<slug>/`: practice exercises.
- `exercises/shared/.docs/`: shared exercise documentation (`help.md`, `tests.md`).
- `config.json`: track-level configuration, concept and exercise lists, difficulty ratings, and default file patterns.
- `docs/`: track-level documentation (`ABOUT.md`, `INSTALLATION.md`, `LEARNING.md`, `RESOURCES.md`, `SIGN_UP_SNIPPET.txt`, `SNIPPET.txt`, `TESTS.md`, `config.json`, `track_topics/`).
- `bin/`: track tooling (`add-practice-exercise`, `configlet`, `fetch-configlet`, `generate-tests`, `missing-templates`, `test_all_exercises`, `test_one_exercise`, `verify-in-test-runner.tcl`).
- `lib/`: shared test helpers (`testHelpers.tcl`), starter generator template (`generator.tmpl`), and the bundled `Ornament/` template package.
- `canonical-data/`: local cache of `problem-specifications` JSON files used by `bin/generate-tests`.
- `mentor_tools/`: mentoring utilities (`mentcl`, `mentclrc.tcl.sample`).
- `CONTRIBUTING.md`: contributor guide covering exercise creation, test generation, and test helpers.
- `LEARNING_PATH_ROADMAP.md`: proposed Concept Tree and Concept Exercise roadmap for the Tcl track.
- `notes-on-unimplemented-exercises.md`: notes on foregone or unimplemented `problem-specifications` exercises.
- `.github/workflows/`: CI and track maintenance workflows.

## Practice exercise layout

Practice exercises live in `exercises/practice/<slug>/`.
Read each exercise's `.meta/config.json` to confirm its configured filenames.

- `<slug>.tcl`: student-facing stub file; normally remains incomplete and throws `NOT_IMPLEMENTED`.
- `<slug>.test`: `tcltest` suite for the exercise.
- `testHelpers.tcl`: per-exercise test helper file with required `skip` and `cleanupTests` overrides and any needed custom matchers from `lib/testHelpers.tcl`.
- `.meta/example.tcl`: reference solution; must pass all tests.
- `.meta/generator.tmpl`: Ornament test-generation template, when the exercise uses `bin/generate-tests` (or `.meta/generator.txt` explaining why tests are hand-written).
- `.meta/tests.toml`: canonical test selection and metadata.
- `.meta/config.json`: exercise metadata and file mappings.
- `.docs/`: student-facing instructions and documentation (including `.docs/instructions.append.md` for Tcl-specific notes where present).

## Concept exercise layout

Concept exercises live in `exercises/concept/<slug>/`.
Read each exercise's `.meta/config.json` to confirm its configured filenames.

- `<slug>.tcl`: student-facing stub file; normally remains incomplete and throws `NOT_IMPLEMENTED`.
- `<slug>.test`: `tcltest` suite for the exercise (without `skip` calls).
- `testHelpers.tcl`: per-exercise test helper file with required `skip` and `cleanupTests` overrides and any needed custom matchers from `lib/testHelpers.tcl`.
- `.meta/exemplar.tcl`: reference solution; must pass all tests.
- `.meta/config.json`: exercise metadata and file mappings.
- `.meta/design.md`: exercise design notes.
- `.docs/`: student-facing documentation (`hints.md`, `instructions.md`, `introduction.md`, `introduction.md.tpl`).
