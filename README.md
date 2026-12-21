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
- [`pull_request_template.md`](pull_request_template.md): what GitHub puts in a new pull
  request on every repo of mine that has no template of its own.
- [`hooks/`](hooks/guard): git hooks every repository on my machines runs, linked by
  `deps.conf`'s `[git]` section. `guard` stops a commit or a push that would publish a
  secret, or a private name in a public repo; its header says how, and `hooks/test.sh`
  proves it.
