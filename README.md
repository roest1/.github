# .github

Shared docs and templates for all of my repositories. Reusable workflows and executable
hooks do not belong here: keep CI self-contained per repo, and put machine-wide hooks in
[dotfiles](https://github.com/roest1/dotfiles) or a private plugin.

- [`CONTRIBUTING.md`](CONTRIBUTING.md): how to write comments, docs, commits and pull
  requests. GitHub shows it on every public repo of mine that has none of its own, and
  [`deps.conf`](deps.conf) links it into every Claude Code session as a
  [dotfiles](https://github.com/roest1/dotfiles) plugin. Its Pull requests section and
  `pull_request_template.md` say the same thing: change both together.
- [`SECURITY.md`](SECURITY.md): GitHub shows it on every public repo of mine that has none
  of its own.
- [`GITHUB_SETUP.md`](GITHUB_SETUP.md): how I set up a new repo. CI, rulesets, Actions and
  security settings.
- [`pull_request_template.md`](pull_request_template.md): what GitHub puts in a new pull
  request on every repo of mine that has no template of its own.
