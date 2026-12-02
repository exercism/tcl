# Exercism Tcl Track

[![CI](https://github.com/exercism/tcl/actions/workflows/ci.yml/badge.svg)](https://github.com/exercism/tcl/actions/workflows/ci.yml)

Exercism exercises in [Tcl](https://www.tcl-lang.org/).

## Setup

Tcl installation is described in the [INSTALLATION](docs/INSTALLATION.md) document.

## Contributing

Please read the [CONTRIBUTING](CONTRIBUTING.md) doc.

## Exercise Tests

At the most basic level, Exercism is all about the tests. You can read more about how we think about test suites in [the Exercism documentation](https://exercism.org/docs/using/solving-exercises/tdd).

Tcl test files use the [`tcltest`](https://www.tcl-lang.org/man/tcl8.6/TclCmd/tcltest.htm) core package. Here are two excellent introductory overviews:

* [Getting started with tcltest](https://web.archive.org/web/20080617153002/www.tclscripting.com/articles/apr06/article1.html)
* [Getting Started with tcltest](https://wuhrr.wordpress.com/2011/03/28/getting-started-with-tcltest/) (goes more in-depth)


## Opening an Issue

If you plan to make significant or breaking changes, please [create a topic on the forum](https://forum.exercism.org/c/programming/tcl/117) so we can discuss it first.

## Submitting a Pull Request

Pull requests should be focused on a single exercise, issue, or conceptually cohesive change. Please refer to Exercism's [pull request guidelines](https://exercism.org/docs/building/github/contributors-pull-request-guide).

Please follow the existing coding style for Tcl. (_TODO: reference one..._)

### Verifying Your Change

Before submitting your pull request, you'll want to verify the changes in two ways:

* Run all the tests for the Tcl exercises
* Run an Exercism-specific linter to verify the track

All the tests for Tcl exercises can be run from the top level of the repo with:

```sh
bin/test_all_exercises
```

To test a single exercise:

```sh
bin/test_one_exercise exercises/practice/<slug>
```

To run the linter, use the [`configlet`](https://exercism.org/docs/building/configlet) tool (you can fetch it with `bin/fetch-configlet` if needed):

```sh
bin/configlet lint
```

## Contributing a New Exercise

Please see [CONTRIBUTING.md](CONTRIBUTING.md#creating-a-new-practice-exercise) and the documentation about [adding new exercises](https://exercism.org/docs/building/tracks/practice-exercises/add).

Note that:

- Each exercise must stand on its own. Do not reference files outside the exercise directory. They will not be included when the user fetches the exercise.
- Exercises should use only the Tcl core libraries.
- Exercises must conform to the Exercism-wide standards described in [the documentation](https://exercism.org/docs/building/tracks/practice-exercises).
- Each exercise should have a test suite, an example solution and a stub file for the real implementation. Use the `canonical-data.json` file for the exercise from the [problem-specifications](https://github.com/exercism/problem-specifications) repo to guide your test implementation.
- Exercises follow this layout:

        exercises/practice/
        └── hello-world/            # (dir name == "slug" name)
            ├── .docs/
            │   └── instructions.md
            ├── .meta/
            │   ├── config.json
            │   ├── example.tcl
            │   └── tests.toml
            ├── hello-world.tcl     # "slug".tcl
            ├── hello-world.test    # "slug".test
            └── testHelpers.tcl

- Use `bin/add-practice-exercise <slug>` to scaffold the exercise directory and add it to `config.json`.
