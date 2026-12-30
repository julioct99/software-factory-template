# software-factory-template

A stack-agnostic starting point for repositories where an agent takes GitHub issues to pull requests.

## The loop

Product prompt → `/init-project` → brief, setup PR and backlog. Then, for each issue:

Issue (`needs-spec`) → specified (`ready`) → branch `issue-<n>-<slug>` → checks → PR → watched until
merged. A human reviews and merges.

Issues are planned in rounds. When several can be built without getting in each other's way, you're offered
them together, up to 3, each in its own session. Otherwise you're offered only the next one.

When issues depend on each other, you can ask for a workstream of any length: the agent builds them one after another,
each PR stacked on the previous one, and you review and merge them in order. Issues in it that can run side by side
are built together: A, B, C1, C2, D becomes A → B → (C1 + C2) → D. In a Claude project, every issue gets its own
thread, which waits for the earlier ones if it needs to. Its name starts with its place in the workstream, such as `2A`.

It assumes GitHub and Claude Code.

## Start a new project

1. Create a repository with **Use this template** and open it in Claude Code.
2. Run `/init-project` followed by your product prompt: the problem, who it's for, goals, desired
   features, and any constraints. Write it as a product owner; no technical detail needed. If you have a
   blueprint (see below), name its repository too.
3. Answer its questions, and approve the brief, the stack and the issue list. It stops for each.
4. Review and merge the setup PR.
5. Protect `main`, after CI has run once: `./scripts/protect-main.sh OWNER/REPO`. On a private repository this
   needs a paid GitHub plan.
6. Swap `needs-spec` for `ready` on the issues you want built.

## Day to day

| | |
|---|---|
| `/next-issue` | Take the next `ready` issue to a PR, reviewed by a second agent first. One per run. It says what else can run alongside: start that in another session with `/next-issue <n>` |
| `/workstream 3` | Build the next 3 issues, or as many as you say, without waiting for you to merge each one. Asking in your own words works too. Each PR is stacked on the previous one and stays a draft until its turn. What can't go ahead without an earlier issue is marked ⛔ at the top of its PR |
| `/plan-features` | Turn the next features in the brief, or a new request, into issues, in rounds that can be built side by side |
| Design feedback | The agent records it in the project's `docs/design.md`, and asks whether to add it to your blueprint, for all projects |
| [`docs/learnings/`](docs/learnings/README.md) | What agents learned while building: what got in the way, what worked and what they found out. You decide which ones become a change to the project, this template or your blueprint |
| `risk:critical` | CI adds it to PRs that touch `.github/critical-paths`: read those line by line |
| `agent-blocked` | An agent has a question, or gave up after 3 attempts |
| `./scripts/metrics.sh OWNER/REPO` | PRs merged with no later commits, time to merge, issues that got blocked |
| [`docs/costs.md`](docs/costs.md) | What each issue and the work around them cost, and how much used credits, as an estimate |

The brief lives in `docs/product.md`, and the design rules in `docs/design.md`. For claude.ai/code, also follow
`docs/cloud-setup.md`.

### Your blueprint (optional)

The template works without one: `/init-project` then proposes everything itself.

This template is about how to build. What you like to build with goes in a repository of your own, private if
you want. Create it with a `README.md`, so that it has a `main` for PRs to merge into. Add any of these files:

| File | Your defaults for |
|---|---|
| `stack.md` | Technology, code structure and conventions |
| `design.md` | How screens look, behave and read, the same in every project |
| `product.md` | What you expect from any product |
| `working-style.md` | How you like to work with agents |

`/init-project` reads it, proposes what fits, and copies what you approve into the new project. The project can
always differ, and doesn't need the blueprint afterwards. In claude.ai/code, add the blueprint to the session so
the agent can read it. Never put secrets in it.

### Or set it up by hand

1. Fill in `docs/product.md`, and "This project" in `docs/design.md`.
   If you have a blueprint, put its `design.md` above "This project", its stack and working style in `CLAUDE.md`,
   and its product defaults in the brief. Leave out what you don't want public if this repository is.
2. Fill in `scripts/setup.sh` (install dependencies) and `scripts/check.sh` (lint, test, build).
3. Add your toolchain step to `.github/workflows/ci.yml`.
4. Replace every `TODO` in `CLAUDE.md`, and `OWNER/REPO` in `.claude/settings.json`.
5. Add your tools to the `allow` list in `.claude/settings.json`.
6. Create the labels: `./scripts/create-labels.sh OWNER/REPO` (templates don't copy labels).
7. Add your package ecosystem to `.github/dependabot.yml`, and your risky paths to
   `.github/critical-paths`.
8. For claude.ai/code, follow `docs/cloud-setup.md`.
9. Protect `main`, after CI has run once: `./scripts/protect-main.sh OWNER/REPO`.
10. Replace this README, and `LICENSE` with your project's own. Empty the table in `docs/costs.md`
    and set its totals to 0.00. Delete the entries in `docs/learnings/` that came with
    the template, but keep its README.

## What keeps the agent in check

- `scripts/protect-main.sh` blocks direct pushes and force-pushes to `main`, and requires a PR with a
  passing check. It needs admin rights, and private repositories need a paid GitHub plan.
- It does not stop an agent that acts under your GitHub account from merging a green PR. It requires
  no approvals, because GitHub doesn't let you approve your own PR.
- `.github/workflows/main-guard.yml` fails when a commit reaches `main` without a merged PR. It tells you afterwards
  and can't block anything, so it matters most where `main` can't be protected. It can miss a push whose
  message has `[skip ci]`, or one of commits that are already in an open PR.
- `risk:critical` is a flag for you. It doesn't block merging.
- Agents merge a PR or apply `ready` only when you ask for that one, in their conversation. That is a rule in
  `CLAUDE.md`: an agent using your account could still do it. Enforcing it, or real approvals, takes a separate
  GitHub account or app for the agent.
- The deny rules in `.claude/settings.json` and the rules in `CLAUDE.md` cover merging and editing the
  checks. They are guardrails, not a security boundary: review the diff, including `scripts/`.
- Threads in a Claude project, and cloud sessions with several repositories, don't read `.claude/settings.json`, so the
  deny rules don't apply there (see `docs/cloud-setup.md`). Where they do apply, they also block a merge
  you asked for: do that one yourself.

`grep -rnE 'TODO|OWNER/REPO' . --exclude-dir=.git` lists most of what's left.

## License

MIT, see [LICENSE](LICENSE).
