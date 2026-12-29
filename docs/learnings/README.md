# Learnings

What building this project taught us that can improve how we build: here, in the template it started from, or in
every project. Good and bad: what got in the way, what worked, and what we didn't know.

**Add an entry when**

| Type | What happened |
|---|---|
| `friction` | Something failed, was blocked, needed a workaround or a manual step by the maintainer, or caused rework. Or a rule or doc was wrong, missing or ignored |
| `pattern` | A way of working, or of structuring code, tests or issues, clearly paid off and is worth repeating |
| `insight` | We found out something that changes how we'd do it next time: how a tool or service really behaves, a wrong assumption, a better option |

**Every entry has to lead somewhere.** If you can't name what we should change, or keep doing on purpose, leave
it out. These go elsewhere:

- Bugs and features: GitHub Issues.
- Product decisions: `docs/product.md`. Design feedback: `docs/design.md`.
- A trap in this codebase that one line explains: "Gotchas" in `CLAUDE.md`. If other projects would hit it
  too, also add an entry here.

**How to log**

- One file per learning, named after it: `<short-slug>.md`. There is no index to update, so parallel PRs don't
  conflict.
- Look for an existing entry first. If it happened again, add a line under "Seen" instead of a new file: a
  learning seen several times is a stronger case for a change.
- Add it in the PR you're working on. Before opening any PR, also look for learnings nobody has logged: in your
  own work, in the PRs merged since the log last changed, and in work that ended without a PR.
- Write what you saw. Mark a guess as a guess, and one good result as one good result.
- No secrets or personal data. The template may be public: leave out anything private when you take a learning
  there.

**How a learning gets used**

Logging one doesn't change any rule: the maintainer decides which to apply, and when. `/plan-features` asks about
the open ones that matter most. For each one the maintainer picks, file an issue in the repo it applies to. If you
can't reach that repo, give the maintainer the text. Never delete an entry: change its status.

- **Status**:
  - `open`: nobody has decided yet.
  - `deferred`: the maintainer wants to leave it for later. Say since when, and don't bring it up again until
    they ask. If it happens again, set it back to `open`.
  - `filed`: link the issue.
  - `applied`: link the PR. For a pattern, that is the one that makes it a rule or a default.
  - `declined`: say why.
- **Impact**: `high` (a safety rule doesn't hold, work stops, or it would change how every issue is built),
  `medium` (costs or saves the maintainer time, or rework) or `low`.
- **Applies to**, one or more: `project` (this repo), `template` (the process in every project) or `blueprint` (the
  maintainer's own defaults, if they have a blueprint).

List the open ones with their type and impact:

```bash
grep -l '^- \*\*Status\*\*: open' docs/learnings/[!R]*.md | xargs -r grep -HE '^- \*\*(Type|Impact)\*\*'
```

## Entry format

```markdown
# The learning, in one line

- **Type**: friction, pattern or insight
- **Status**: open
- **Impact**: high, medium or low
- **Applies to**: project, template, blueprint

## What happened

## What to change or keep doing

## Seen

- YYYY-MM-DD: where (issue, PR or step)
```
