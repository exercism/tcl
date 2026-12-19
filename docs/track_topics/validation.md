# Validation

## Example and exemplar solutions

After changing an exercise's tests, template, or reference solution, verify one exercise from the repository root:

```bash
bin/test_one_exercise exercises/<type>/<slug>
```

For example, `exercises/practice/<slug>` or `exercises/concept/<slug>`.

To verify all exercises:

```bash
bin/test_all_exercises
```

Prerequisites:

- `tclsh`
- `jq`
- `bash` 4.0 or newer (`bin/test_one_exercise` uses `readarray`, which is not available in macOS's default Bash 3.2)

`bin/test_one_exercise` validates `.meta/config.json`, checks the unskipped test count (for practice exercises) and `cleanupTests` call, copies `.meta/example.tcl` (or `.meta/exemplar.tcl`), the test file, `testHelpers.tcl`, and any configured `editor` files into a temporary directory, and runs `RUN_ALL=1 tclsh <test-file>` there without modifying the repository.

## Configuration and metadata

For configuration or metadata changes, run:

```bash
bin/configlet lint
```

Use `bin/configlet fmt` to format `config.json` and exercise metadata when needed.

After changing any concept's `introduction.md` (or a concept exercise's `.docs/introduction.md.tpl`), regenerate the exercise `introduction.md` files before linting:

```bash
bin/configlet generate -u -y
```

Use `bin/fetch-configlet` only when `configlet` is needed and fetching it is acceptable.
Do not install global dependencies without approval.

## CI

Required PR checks are listed in [`.github/required-checks.yml`](../../.github/required-checks.yml), and workflows live in `.github/workflows/`:

- [`required-checks.yml`](../../.github/workflows/required-checks.yml) (`Required checks` / `Validate required checks`): verifies on pull requests to `main` that every check listed in `.github/required-checks.yml` ran.
- [`test-runner.yml`](../../.github/workflows/test-runner.yml) (`Test Runner` / `test-runner / test-runner`): runs the example or exemplar solution of each exercise changed in a pull request through `exercism/tcl-test-runner:latest`.
  It uses the shared workflow in `exercism/github-actions`.
  Changes to `.docs/`, `.approaches/`, and `.articles/` don't count, and neither do exercises with the status `wip` or `deprecated` in `config.json`.
  An exercise is also tested when its status changes from `wip` or `deprecated` to a live one.
- [`ci.yml`](../../.github/workflows/ci.yml) (`tcl / ci-test-all`): runs `bin/verify-in-test-runner.tcl` across all `exercises/practice/*` after a push to `main`.
- [`configlet.yml`](../../.github/workflows/configlet.yml) (`Configlet`): runs `configlet` linting and formatting checks (`fmt: true`) on pull requests and pushes to `main`.
- [`i18n-completeness.yml`](../../.github/workflows/i18n-completeness.yml) (`i18n completeness`): fails on pull requests to `main` when changed English text has no translation in `exercism/i18n`.
- [`no-important-files-changed.yml`](../../.github/workflows/no-important-files-changed.yml): runs on opened pull requests to `main` that modify exercise files outside `.approaches/`, `.articles/`, `.docs/`, and `.meta/`.
- [`i18n-queue.yml`](../../.github/workflows/i18n-queue.yml): opens a translation issue in `exercism/i18n` when a maintainer adds the `ready-to-translate` label to a pull request.
- [`links.yml`](../../.github/workflows/links.yml) and [`run-configlet-sync.yml`](../../.github/workflows/run-configlet-sync.yml): run on the 15th of each month (and on manual dispatch) to check links and sync `problem-specifications` docs and metadata.

`test-runner.yml` does not test changes to `bin/` or `lib/`, or other changes to the track's `config.json`, and it doesn't check that `.test` files match `.meta/generator.tmpl`, so verify those locally.
