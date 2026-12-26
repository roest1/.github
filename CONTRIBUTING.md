# Contributing

GitHub shows this file on every public repo of mine that has no `CONTRIBUTING.md` of its
own. A pull request fills in the [template](pull_request_template.md).

## Comments

A comment says what the code cannot: why it is this way, and what goes wrong otherwise.

- Never restate the code. If a comment explains what the code does, rename or extract instead.
- Name the failure the code prevents, and the alternative a reader would reach for and why not.
- Give every tuned number a line: what it means and why it holds this value.
- Open a module with the question it answers.
- Use the language's doc comment (`/** */`, `///`, a docstring) on modules, exported names and
  constants, so an editor shows it on hover.
- A doc comment gives the caller's contract, not the inside: units, whether a bound is
  inclusive, what empty or null means, what it throws, what it changes besides its result.
- If a comment is hard to write, the name or the boundary is wrong. Fix that first.
- A line that switches off a check (`eslint-disable`, `@ts-expect-error`, `# noqa`, `unsafe`,
  a cast) says on that line why it is safe.
- A `TODO` names who will do it and why it waits, or links the issue that does.
- Delete code instead of commenting it out, and leave authors and change history to git.
- Point only at things that exist. Say the point once; do not argue for it.

## Docs

These hold for comments too.

- A doc changes in the same commit as the code it describes. One that no longer holds is
  deleted.
- One fact, one home: every other place links to it. A fact a file or tool already states (a
  version, a script, a default) is linked, not copied.
- Do not reteach what an official source explains (a tool, a language, an API, a protocol, a
  standard): link it, at the exact section, and explain only what a reader needs to follow our
  point. Write what it cannot say: what we use it for, where and why. If no official source
  covers it, say what we chose, and do not present a guess as fact.
- Text about this repo's own code says what is true now, with no dates and no "for now" or
  "currently": it changes with the code, and git dates it.
- Text about anything outside the repo (an upstream bug, a vendor's limit, a measurement) is
  an observation that goes stale without notice: date it and say how it is known, or link the
  issue that tracks it. A workaround names the condition for removing it.
- A decision records its reason and what was rejected, so it is not reopened by accident.

## Commits

- One logical change per commit. Do not reformat lines the change does not touch: it buries
  the change a reviewer is trying to read.
- The body says, in prose, why the change matters and what it cost. One that departs from an
  earlier decision says so, and why. The title follows the repo's own log.
- Nothing goes in that the repo may not hold: secrets, or data, documents and code someone
  else owns.

## Pull requests

The description answers the template's sections, in this order. A small one is a sentence
each, with no headings. A repo's own template wins.

1. **Blocked by** (optional): a link to what has to land first, and why. Open the PR as a
   draft.
2. **Why:** the problem, and what it costs to leave it. Name what it fixes or responds to by
   its exact ID or link, never only a description: every advisory (`GHSA-…`), an issue
   (`owner/repo#123`), a commit, a failed run. GitHub links an ID by itself, so a reader is
   one click from the source.
3. **What:** the solution, and why this one if there was a choice. Not a tour of the diff.
4. **Claimed benefit:** what is better once this merges, in one sentence that can be
   checked. If it only repeats the Why, fold the two together.
5. **Proof:** what settles that claim: before and after, so the change can be judged
   without running it.
   - It changes how something looks: pictures in a table, Before beside After. The ones
     that show it best go here, the rest under Supporting evidence. Look at every picture
     first: nothing private goes on a public repo, and an upload stays at its link after
     the body changes. The pictures may come after the PR is opened: until then the Proof
     reads `Pictures pending:` and says in one line what they should show, and the PR
     carries the `pictures` label. It does not merge with that label on.
   - It changes speed, size, cost or another backend number: a table with Before and After
     columns, one measure a row. Same machine and same input for both; under it, the
     command and how many runs.
   - Nothing to see or measure (a refactor, docs): how we know it is right, such as the
     tests that cover it. Never invent a measure to fill a table.
6. **Open:** what is undone, unchecked or related, with links. Leave it out if there is
   nothing.
7. **Supporting evidence** (optional): logs, more pictures and links that back the proof but
   are not needed to judge it. Long output goes under `<details>`.
