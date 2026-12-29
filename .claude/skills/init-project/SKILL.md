---
name: init-project
description: Turn a product prompt into a product brief, a working project setup and a backlog of issues. Run once, in a new repo created from this template.
argument-hint: "[product prompt: goals, users, desired features, constraints. Optional: your blueprint repo]"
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
- Look up whether the repo is public or private: `gh api repos/OWNER/REPO --jq .visibility`.

## 1. Blueprint (optional)

A blueprint is a repo with the maintainer's defaults for all their projects. If the prompt doesn't name one, ask
whether there is one, in the same message as the questions in phase 2. Everything below works without it.

If there is one:

- Read its `README.md` and whichever of these exist: `stack.md`, `design.md`, `product.md`, `working-style.md`.
  Clone it into a temporary folder, or use `gh api repos/OWNER/NAME/contents/<file>`. If you can't read it, say
  what access is missing, and ask whether to wait for it or go on without.
- They are defaults. The prompt wins, then the blueprint, then your own proposal. Leave out what doesn't fit this
  product, and say so.
- What the blueprint marks as not settled is a question, not a default. Ask it only if this project needs the
  answer.
- It may be private. If this project's repo is public, say what you would copy into it, and get the maintainer's
  OK first.
- If the maintainer names it only after you've shown the brief, update the brief and the setup, and show them again.

## 2. Product brief

Fill in `docs/product.md` from the prompt, keeping its headings.

- Keep the maintainer's intent and wording. Don't add features they didn't ask for: put ideas under
  "Open questions".
- Write features as outcomes for the user, not as technical tasks, and rank them.
- Mark everything you inferred with `(assumed)`, and what comes from the blueprint with `(blueprint)`.
- Point out contradictions. Never resolve one silently.

Then ask at most 5 questions, only those whose answers would change what gets built first. Give a
recommended answer for each. Smaller gaps stay as `(assumed)`.

In the same message, propose the technical setup: stack, layers, test approach, where it runs, and one
line of reasoning for each. Prefer the simplest setup that meets the brief, and name any cost, account
or API key it needs. With a blueprint, start from its choices, and list where you'd do something else and why.

If it has a user interface, say where its design comes from: the blueprint's guidelines, plus what goes under
"This project" in `docs/design.md`, such as the accent colour. Without them, propose a look for that section:
colours, fonts, layout and the main patterns.

Also settle these now, because they are hard to add later:

- **Protection of `main`**: GitHub only protects branches in a private repo on a paid plan. If the repo is private,
  ask which plan they have. On a free plan, say plainly what is lost: nothing stops a direct push to `main` or a
  merge with failing checks. `.github/workflows/main-guard.yml` reports a direct push only afterwards. The options
  are to accept that, to make the repo public, or to upgrade.
- **How agents try things**: with sign-in, how an agent gets an account to test with. With a database, how a change
  is tried before it goes live. Offer a separate test database or project if the budget allows it. Otherwise say what
  can't be tried before merging, and that the maintainer will be the first to do it.
- **Manual steps**: check what your tools can really do in each service, such as linking the repo to the host or
  changing sign-in settings. List what only the maintainer can do, with a link and the reason for each.
- **Network access**, in cloud sessions: every host the project needs, in one list: the live site, its previews, the
  database and any API. A leading `*.` covers all subdomains, but on a shared host such as `*.example-host.app` that
  includes other people's sites: say so, and let the maintainer choose.

**STOP.** Show the brief, the questions, the setup and the manual steps. Wait for the maintainer's approval. If the repo
is public, remind them that the brief will be too.

## 3. Setup PR

On a branch `init-project` from an up-to-date `main`:

1. Commit the approved `docs/product.md`, with the `(blueprint)` and answered `(assumed)` marks removed.
2. Build a walking skeleton: the smallest app that runs, with one real test. No product features.
3. Fill in `scripts/setup.sh` and `scripts/check.sh` (lint, format check, tests, build).
4. Add the toolchain to `.github/workflows/ci.yml`. Keep the job name `Check`: branch protection
   depends on it.
5. Replace every `TODO` in `CLAUDE.md` and `docs/cloud-setup.md`, and every `OWNER/REPO`.
   In script usage comments, leave `OWNER/REPO` as it is. From the blueprint, copy the approved stack,
   structure and conventions, and the working style. If this repo is public and the blueprint is private, write
   "private, ask the maintainer" instead of its name.
6. Add the stack's everyday commands to `allow` in `.claude/settings.json`. Never remove a `deny` rule.
7. Add the package ecosystem to `.github/dependabot.yml`, and build output to `.gitignore`. Add an `ignore` rule for
   major updates of packages that must match the runtime's version, such as `@types/node` for Node.
8. Adjust `.github/critical-paths` to where this project's risky code will live.
9. Fill in "This project" in `docs/design.md` with the approved look, and build the skeleton with its values.
   If the blueprint has a `design.md`, copy it word for word in place of everything above that section.
   If the project has no user interface, delete the file and every mention of it.
10. Replace `README.md` with the project's own. Leave `LICENSE` for the maintainer and mention it.
11. If the table in `docs/costs.md` has rows besides the totals, delete them, because they belong to
    the template, and set the totals to 0.00. Also delete the entries in `docs/learnings/` that came with
    the template, but keep its `README.md` and what you logged during this setup.

Write the approved answers from phase 2 where agents will find them: how to try things in "Testing" in
`CLAUDE.md`, the hosts in `docs/cloud-setup.md`.

Run `./scripts/setup.sh` and `./scripts/check.sh` until both pass, and push. Get an independent review from the
`pr-reviewer` agent: there is no issue, so point it to the approved brief and this phase. Then open the PR.

## 4. Backlog

Follow `.claude/skills/plan-features/SKILL.md`, its STOP included. The scope is the first usable version:
the smallest set of features that delivers the brief's main goal. Leave later features in the brief.

## 5. Hand over

Finish with a short list of what only the maintainer can do:

- Review and merge the setup PR.
- Run `./scripts/protect-main.sh` once CI has run. Leave this out if their plan doesn't allow it.
- Do the manual steps from phase 2 that are still open, with their links, and allow the hosts in one go.
- Swap `needs-spec` for `ready` on the issues they approve, starting with the first round of the plan.
- Run `/next-issue` to start building. If the first round has several issues, start each in its own session
  with `/next-issue <n>`, so that two sessions don't take the same one.
