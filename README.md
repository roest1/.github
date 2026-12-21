# .github

Shared by all of my repositories.

- [`CONTRIBUTING.md`](CONTRIBUTING.md): how to write comments, docs, commits and pull
  requests. GitHub shows it on every public repo of mine that has none of its own, and
  [`deps.conf`](deps.conf) links it into every Claude Code session as a
  [dotfiles](https://github.com/roest1/dotfiles) plugin. Its Pull requests section and
  `pull_request_template.md` say the same thing: change both together.
- [`SECURITY.md`](SECURITY.md): GitHub shows it on every public repo of mine that has none
  of its own.
- [`GITHUB_SETUP.md`](GITHUB_SETUP.md): how I set up a new repo. CI, rulesets, Actions and
  security settings.
- [`.github/workflows/checks.yml`](.github/workflows/checks.yml): the CI checks every repo
  of mine calls: Markdown formatted as the editor saves it, and actionlint and zizmor over
  its workflows. This repo runs them on itself in `ci.yml`.
- [`pull_request_template.md`](pull_request_template.md): what GitHub puts in a new pull
  request on every repo of mine that has no template of its own.
