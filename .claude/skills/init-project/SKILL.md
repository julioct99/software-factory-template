---
name: init-project
description: Turn a product prompt into a product brief, a working project setup and a backlog of issues. Run once, in a new repo created from this template.
argument-hint: "[product prompt: goals, users, desired features, constraints]"
disable-model-invocation: true
---

# Initialize the project from a product prompt

The maintainer's product prompt:

<product-prompt>
$ARGUMENTS
</product-prompt>

It is written from the product's perspective. Technical choices are yours to propose and the
maintainer's to approve. Work through the phases in order and **stop at each STOP**.

Running this command is the maintainer's permission to edit `.github/`, `.claude/`, `scripts/` and
`CLAUDE.md` for the setup PR. Every other rule in `CLAUDE.md` still applies: no secrets, no weakened
checks, no pushing to `main`, no merging.

## 0. Check the starting point

- If the prompt is empty, ask for one and stop.
- If `origin` is the `software-factory-template` repo itself, say so and stop.
- If `docs/product.md` no longer contains `TODO`, the project is already initialized. Look at which
  phases are done (brief, setup PR, issues), say what you found, and ask before continuing.

## 1. Product brief

Fill in `docs/product.md` from the prompt, keeping its headings.

- Keep the maintainer's intent and wording. Don't add features they didn't ask for: put ideas under
  "Open questions".
- Write features as outcomes for the user, not as technical tasks, and rank them.
- Mark everything you inferred with `(assumed)`.
- Point out contradictions. Never resolve one silently.

Then ask at most 5 questions, only those whose answers would change what gets built first. Give a
recommended answer for each. Smaller gaps stay as `(assumed)`.

In the same message, propose the technical setup: stack, layers, test approach, where it runs, and one
line of reasoning for each. Prefer the simplest setup that meets the brief, and name any cost, account
or API key it needs.

**STOP.** Show the brief, the questions and the setup. Wait for the maintainer's approval. If the repo
is public, remind them that the brief will be too.

## 2. Setup PR

On a branch `init-project` from an up-to-date `main`:

1. Commit the approved `docs/product.md`, with answered `(assumed)` marks removed.
2. Build a walking skeleton: the smallest app that runs, with one real test. No product features.
3. Fill in `scripts/setup.sh` and `scripts/check.sh` (lint, format check, tests, build).
4. Add the toolchain to `.github/workflows/ci.yml`. Keep the job name `Check`: branch protection
   depends on it.
5. Replace every `TODO` in `CLAUDE.md` and `docs/cloud-setup.md`, and every `OWNER/REPO`.
   In script usage comments, leave `OWNER/REPO` as it is.
6. Add the stack's everyday commands to `allow` in `.claude/settings.json`. Never remove a `deny` rule.
7. Add the package ecosystem to `.github/dependabot.yml`, and build output to `.gitignore`.
8. Replace `README.md` with the project's own. Leave `LICENSE` for the maintainer and mention it.

Run `./scripts/setup.sh` and `./scripts/check.sh` until both pass, then push and open the PR.

## 3. Backlog

Draft the issues for the first usable version: the smallest set of features that delivers the brief's
main goal. Leave later features in the brief.

- Follow `.github/ISSUE_TEMPLATE/feature.md`. One issue = one small PR.
- Prefer thin end-to-end slices over layers ("save one entry", not "build the database").
- Acceptance criteria must be checkable by a test or by a concrete manual step.
- Under "Notes / hints", name the feature it comes from and the issues it depends on.
- If something is undecided, write the question in the issue instead of picking an answer.

**STOP.** Show the ordered list: title, one-line outcome, dependencies. Wait for approval.

Then create the labels if they are missing (`./scripts/create-labels.sh`) and create the issues in
dependency order, all labelled `needs-spec`. Check existing titles first, so a second run creates no
duplicates. Add the issue numbers to the feature table in `docs/product.md`, in the setup PR if it's still
open, otherwise in a small PR of its own. **Never apply `ready`**: that is the maintainer's approval to start work.

## 4. Hand over

Finish with a short list of what only the maintainer can do:

- Review and merge the setup PR.
- Run `./scripts/protect-main.sh` once CI has run.
- Add any accounts, API keys or cloud settings the project needs.
- Swap `needs-spec` for `ready` on the issues they approve, starting with those with no dependencies.
