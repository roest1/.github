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
- Write a rule that stays true, not a status: no "for now", "currently" or dates. A workaround
  names the condition for removing it and links the upstream issue.
- A `TODO` names who will do it and why it waits, or links the issue that does.
- Delete code instead of commenting it out, and leave authors and change history to git.
- Change a comment in the same commit as the code it describes. One that contradicts the code
  is a bug.
- Point only at things that exist. Say the point once; do not argue for it.
