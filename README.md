# software-factory-template

A stack-agnostic starting point for repositories where an agent takes GitHub issues to pull requests.

## The loop

Product prompt → `/init-project` → brief, setup PR and backlog. Then, for each issue:

Issue (`needs-spec`) → specified (`ready`) → branch `issue-<n>-<slug>` → checks → PR → watched until
merged. A human reviews and merges.

It assumes GitHub and Claude Code.

## Start a new project

1. Create a repository with **Use this template** and open it in Claude Code.
2. Run `/init-project` followed by your product prompt: the problem, who it's for, goals, desired
   features, and any constraints. Write it as a product owner; no technical detail needed.
3. Answer its questions, and approve the brief, the stack and the issue list. It stops for each.
4. Review and merge the setup PR.
5. Protect `main`, after CI has run once: `./scripts/protect-main.sh OWNER/REPO`.
6. Swap `needs-spec` for `ready` on the issues you want built.

The brief lives in `docs/product.md`. For claude.ai/code, also follow `docs/cloud-setup.md`.

### Or set it up by hand

1. Fill in `docs/product.md`.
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
