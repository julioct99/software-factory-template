# software-factory-template

A stack-agnostic starting point for repositories where an agent takes GitHub issues to pull requests.

## The loop

Issue (`needs-spec`) → specified (`ready`) → branch `issue-<n>-<slug>` → checks → PR → watched until
merged. A human reviews and merges.

It assumes GitHub and Claude Code.

## Start a new project

1. Create a repository with **Use this template**.
2. Fill in `scripts/setup.sh` (install dependencies) and `scripts/check.sh` (lint, test, build).
   CI fails until `check.sh` is filled in.
3. Add your toolchain step to `.github/workflows/ci.yml`.
4. Replace every `TODO` in `CLAUDE.md`, and `OWNER/REPO` in `.claude/settings.json`.
5. Add your tools to the `allow` list in `.claude/settings.json`.
6. Create the labels: `./scripts/create-labels.sh OWNER/REPO` (templates don't copy labels).
7. Add your package ecosystem to `.github/dependabot.yml`.
8. For claude.ai/code, follow `docs/cloud-setup.md`.
9. Protect `main`, after CI has run once: `./scripts/protect-main.sh OWNER/REPO`.
10. Replace this README, and `LICENSE` with your project's own.

## What keeps the agent in check

- `scripts/protect-main.sh` blocks direct pushes and force-pushes to `main`, and requires a PR with a
  passing check. It needs admin rights, and private repositories need a paid GitHub plan.
- It does not stop an agent that acts under your GitHub account from merging a green PR. It requires
  no approvals, because GitHub doesn't let you approve your own PR.
- The deny rules in `.claude/settings.json` and the rules in `CLAUDE.md` cover merging and editing the
  checks. They are guardrails, not a security boundary: review the diff, including `scripts/`.

`grep -rnE 'TODO|OWNER/REPO' . --exclude-dir=.git` lists most of what's left.

## License

MIT, see [LICENSE](LICENSE).
