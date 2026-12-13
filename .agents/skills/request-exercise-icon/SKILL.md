---
name: request-exercise-icon
description: >-
  Request an icon for an Exercism track concept exercise by opening an
  issue in exercism/website-icons.
  Helps invent the icon's visual "scene" by proposing three distinct options
  based on the exercise's story, then creates the issue with the exercise
  name, a link to its instructions, and the chosen scene.
  Only creates the issue; it does not follow up on the resulting PR.
  Use when asked to request, create or file an icon for a concept exercise.
---

# Request an Exercise Icon

Icons are requested by creating an issue in [exercism/website-icons][repo].
An agent answers the issue with a PR containing an initial PNG, and humans discuss changes in that PR.
This skill only creates the issue.

The hard part of a request is the **scene**: a short description of what the icon should show.
Most of this skill is about proposing good scenes.

## Inputs

Run the commands from the root of the track repository.
These placeholders come from the project, not from the user:

- `<track>` and `<Language>`: the output of `jq -r '.slug, .language' config.json`.
- `<skills>`: the directory that holds this skill's folder, for example `.agents/skills`.

The input is:

- **exercise slug** (required): a directory under `exercises/concept/`.
  If the user gives a concept slug instead, find the exercise in `config.json` under `.exercises.concept[]` whose `concepts` array contains it.
  If several match, ask which one.

## Workflow

### 1. Identify the exercise

Read the exercise `name` from `config.json` (`.exercises.concept[] | select(.slug == "<slug>")`).

### 2. Stop immediately if the exercise already has an icon

This guard comes before anything else, so do not read the instructions, propose scenes or ask the user questions until it passes.

An exercise can borrow another icon through an `icon` field in its own config, so read that first.
The icon to look for is that value, or the slug if there is no field:

```bash
jq -r '.icon // "<slug>"' exercises/concept/<slug>/.meta/config.json
```

```bash
gh api repos/exercism/website-icons/contents/exercises --jq '.[].name' | grep -E -x '<icon>\.(svg|png)'
```

The match must be on the exact filename, so that one slug does not match another that contains it.
If it prints anything, report that `<slug>` already has an icon, naming the icon if it is borrowed, and stop.
Do not offer to replace it; a redesign is a different request.
If the `icon` field names an icon that does not exist, say so and ask how to continue.

Then look for an open or closed request:

```bash
gh issue list -R exercism/website-icons --state all --search "<exercise name>" --json number,title,state
```

If an issue for this exercise exists, report it and stop.

### 3. Verify the instructions URL

The link must point at the upstream repository, not the user's fork:

```text
https://github.com/exercism/<track>/blob/main/exercises/concept/<slug>/.docs/instructions.md
```

Check that it resolves:

```bash
gh api repos/exercism/<track>/contents/exercises/concept/<slug>/.docs/instructions.md --jq .path
```

If it does not (for example the exercise is not merged upstream yet), tell the user and ask whether to continue anyway.

### 4. Make sure the icon descriptions are current

The scenes you propose are checked against `website-icon-descriptions.md`, so compare it with the repository first.
This only fetches file names:

```bash
python3 <skills>/refresh-website-icon-descriptions/scripts/icon_diff.py <skills>/refresh-website-icon-descriptions/references/website-icon-descriptions.md
```

If nothing is new or stale, carry on.
Otherwise refresh the file with the `refresh-website-icon-descriptions` skill before proposing scenes.
If the user declines the download, carry on and say which icons were not checked.

### 5. Gather material for the scene

Read, without modifying:

- `exercises/concept/<slug>/.docs/instructions.md`: the story, characters, objects and setting.
- `exercises/concept/<slug>/.meta/design.md`, if present: the design intent, including what the exercise is meant to teach.
- The exercise's concepts, from `config.json` (`.exercises.concept[].concepts`), and `concepts/<concept>/introduction.md` for each.
  The concept is what the exercise teaches, so the scene must serve it.
- `<skills>/refresh-website-icon-descriptions/references/website-icon-descriptions.md`: the house style, and descriptions of existing icons to avoid repeating.

### 6. Propose three scene options

Offer three scenes that differ in angle, for example:

- **Story:** the literal setting or characters from the instructions.
- **Metaphor:** a concrete real-world analogy for what the exercise does, useful when the story is dry or technical.
- **Character:** a single person or creature doing something recognisable.

Each scene should follow these rules:

- Do not be swayed by the exercise slug or name.
  A name may be a pun or only loosely related to what is taught.
  For example, if an exercise called `middleware-chain` teaches inheritance and mixins, a literal chain misses the point; a scene about classes inheriting traits or mixing in abilities fits.
  Ask what the concept is about, then find a scene for that.
- Depict the exercise's story or theme, not programming syntax.
  No code, text, logos (including the language's own) or screenshots.
- One clear focal subject plus one or two supporting props, so it still reads at small size on a round icon.
- Say what the subject is doing, where it is, and mention a few colours.
- Colour accessibility: run `gh api user --jq .login`.
  If the user is `glennj`, who is colourblind, choose the colours yourself and never ask them to choose, confirm or compare colours.
  Make the options differ in subject and setting, never only in colour, and never make colour the reason one option is better than another.
  Other users are not constrained by this.
- As many sentences as the scene needs, with one sentence per line.
- Distinct from existing icons, especially those in the same sequence of concept exercises.

Show the existing issues' tone as a model:

> A small blue-and-white passenger ferry tied up at a wooden wharf on a tropical island, with a palm tree on the shore.
> On the wharf, a departure board shows a clock face and a short list of sailing times.

For each option add one short line on why it suits the exercise.

### 7. Let the user choose or edit

Use AskUserQuestion with the three options.
The user can pick one or write their own via "Other".
If they ask for changes, revise and show the result.

### 8. Compose and confirm

Title:

```text
Add icon for <Exercise Name> (concept exercise)
```

Body (write it to a file in the scratchpad directory):

```markdown
For <Language>'s <Exercise Name>

This exercise practices the `<concept-slug>` concept.

> <concept blurb>

https://github.com/exercism/<track>/blob/main/exercises/concept/<slug>/.docs/instructions.md

**Suggestion:** <first sentence>
<further sentences, one per line>

**Rationale:** <how the scene relates to the concept>
```

Take the concept from the exercise's `concepts` array in `config.json`, and its blurb from `concepts/<concept-slug>/.meta/config.json`.
If there are several concepts, give each its own sentence and quote.

Write the rationale for a reader who does not know the exercise.
Say which part of the scene stands for which part of the concept, without repeating the blurb.
Keep it to one to three sentences, with one sentence per line.

Show the user the exact title and body.
Creating an issue is public, so ask for confirmation before the next step.

### 9. Create the issue

```bash
gh issue create -R exercism/website-icons --title "<title>" --body-file <body file>
```

Report the issue URL.
Do not apply labels, watch for the PR, download the PNG, or change files in this repository beyond the refresh in step 4; the humans handle feedback in the PR.

[repo]: https://github.com/exercism/website-icons
