# Creating the Tcl Track Learning Path

(Yes, this was written by an LLM (two actually), but I did direct it through a few revisions.)

For a long time, the Exercism Tcl track had 140 practice exercises and a working test runner, but no structured learning path.
Like many volunteer-maintained tracks, adding 30 or 40 concepts and concept exercises by hand felt hard to fit into spare hours.

Between December 2 and December 5, 2026, I built a learning path of 39 concepts and concept exercises for Tcl 9.x, using a coding agent guided by small, track-specific documentation files and repeatable workflow skills.
This is the story of how that went, in case it is useful to maintainers considering something similar on another Exercism track.

## Laying the Groundwork

Rather than asking the agent to generate concepts right away, I first gave it (and any human contributor) the context to see how the track fits together.
I added general working rules in [AGENTS.md][agents], arranged as described in [LLM_GUIDELINES.md][llm-guidelines], and short factual docs in [docs/track_topics/][track-topics] covering repository layout, Tcl conventions, and how to run the tests and `configlet`.
I also wrote a [roadmap][roadmap]: a granular concept graph, inspired by the Elixir track, with each concept's prerequisites, scope, and an exercise idea.

Three choices shaped that roadmap:

- **Teach the mental model early.**
  Command syntax, quoting and substitution, and variables come first, since those are what trip up newcomers from C- or Python-style languages.
- **Target Tcl 9.x directly**, rather than treating Tcl 8.6 as the default.
- **Reuse [Exercism stories][stories] when they fit**, and write custom stories only for Tcl-specific features.

## Building the Workflow

I started slowly, so I could see where the rough edges were.
The first skill, [`create-concept-docs`][skill-create-docs], turned a roadmap entry into concept documentation.
I wrote the second, [`add-concept-exercise`][skill-add-exercise], while building the first concept exercise.

Those early exercises exposed gaps in the tooling.
The CI verification script only knew about practice exercises, and the [test runner needed an upgrade][test-runner-pr55] to [interface version 3][test-runner-v3] so that test results could be grouped by task in Exercism's web editor.

They also exposed flaws in the agent's output, such as hints that all but gave away the answer.
Whenever I had to clean something up by hand, I updated the relevant skill at the same time so the problem would not come back on the next concept.

## Adjusting the Roadmap

A syllabus looks clean on paper until you try to write a focused exercise for each node.
My early plan made Tcl's (in)famous "everything is a string" philosophy the third concept, but interpreter internals are background reading, not something a beginner should have to pass first.
I moved that material into a [history article][history-doc] and taught variables instead.

The original strings concept also tried to cover far too much for one exercise, so I split it into several smaller ones.
With single-purpose concepts, the work went much more smoothly.

## Adding Reviews

After the first 12 concepts, I paused to check whether subtle problems were piling up.
A prompt that both writes and judges its own work tends to miss things, so I wrote two review skills with narrower perspectives:

- [`review-concept-docs`][skill-review-docs] reads a concept as a junior developer who has only completed its prerequisites.
  It caught examples that used commands not yet taught.
- [`review-concept-exercise`][skill-review-exercise] checks instructions, hints, stubs, tests, and example solutions against each other.

They caught enough real issues that I applied them to the existing work and made them part of the routine for every concept after that.

## Working Through the Branches

From then on, each concept followed the same sequence:

1. Create a branch.
2. Draft the concept docs, run every Tcl snippet through `tclsh`, and review.
3. Scaffold the exercise, run its tests and `configlet lint`, and review.
4. Update the roadmap, open a pull request, and wait for translation and CI before merging.

Translation was handled by Exercism's `exercism/i18n` workflow, and it was inexpensive: the reported cost for this effort's pull requests was about \$5.40 in total.

Partway through, I reshaped the prerequisite graph to be deeper and narrower, chaining related topics instead of hanging many concepts off the same parent, so that the syllabus would render cleanly on the Exercism site.
Near the end, I moved two optional topics to a list of future ideas.

## Tying Up Loose Ends

With all the concepts merged, I connected the learning path to the rest of the track.
I removed old exercise notes that the concepts had made redundant, updated the tutorial links, and mapped the practice exercises to the concepts they practice.

In all, the effort took 55 pull requests in `exercism/tcl` (#491 through #545) and one in the test runner.
Two working documents from it are kept in this directory:

- [LEARNING_PATH_ROADMAP.md][roadmap]: the concept graph, per-concept scope, exercise ideas, and cleanup checklist.
- [practice_exercise_concepts.md][practice-mapping]: the concepts demonstrated by each practice exercise's example solution.

## Going forward

I do need to take a run through the learning path, closely reading the docs, and giving everything a final polish.
There are some bespoke exercises in here: I need to find icons for them.
Maintainers need to be asked to give it a look.
Then I can flip the concept exercises on and promote their statuses to "beta".

## Takeaways for Other Track Maintainers

- **Write down track conventions first**, so you don't repeat them in every prompt.
- **Check your test runner for task_id support early**, since concept exercises need it.
- **Turn the steps into skills, and update them as soon as you see a flaw.**
- **Run every code block and test.**
  Prose can sound plausible while subtly misstating behavior.
- **Review separately from authoring**, especially for untaught material.
- **Treat the roadmap as a living draft.**

[roadmap]: LEARNING_PATH_ROADMAP.md
[practice-mapping]: practice_exercise_concepts.md
[history-doc]: ../HISTORY.md
[track-topics]: ../track_topics/README.md
[agents]: ../../AGENTS.md
[llm-guidelines]: ../../LLM_GUIDELINES.md
[skill-create-docs]: ../../.agents/skills/create-concept-docs/SKILL.md
[skill-add-exercise]: ../../.agents/skills/add-concept-exercise/SKILL.md
[skill-review-docs]: ../../.agents/skills/review-concept-docs/SKILL.md
[skill-review-exercise]: ../../.agents/skills/review-concept-exercise/SKILL.md
[stories]: https://exercism.org/docs/building/tracks/stories
[test-runner-pr55]: https://github.com/exercism/tcl-test-runner/pull/55
[test-runner-v3]: https://exercism.org/docs/building/tooling/test-runners/interface
