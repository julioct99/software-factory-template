# Cost per issue

What the agent sessions behind each issue cost, to judge the factory and to spot issues that were too big.
These are estimates, not a bill: what you pay depends on your plan.

**When to add rows.** A session costs more until it ends, so a PR can't record its own final cost. Each PR
adds the rows its predecessors couldn't: before opening one, find the merged PRs that aren't in the table
and add them.

- One row per session, with every PR it produced. If a session on the table merged another PR, add the PR
  to its row and read the cost again.
- Leave out open PRs, PRs whose session is still working, and Dependabot's.
- An issue that took several sessions gets a row for each.
- If two PRs add the same row, keep one.
- Keep **Total** as the last row, and update it with the command below every time you edit the table.

**Where the figure comes from**

- **claude.ai/code**: the session link at the end of the PR description has the session id. Call the
  `get_session` tool with it and use `usage.cost_usd`. It covers the whole session, follow-up changes
  included, but not other sessions, such as the chat that started it.
- **Claude Code on your computer**: only the maintainer can see it, by running `/usage` before closing the
  session.
- **The PR has a session link, but you don't have that tool**: leave the row out for a later PR.
- **No way to get a figure**: write `unknown`. Never guess one.

| Work | PRs | Estimated cost (USD) |
|---|---|---|
| **Total** | | **0.00** |

This prints the total, without counting the Total row or `unknown` costs:

```bash
awk -F'|' '!/\*\*Total\*\*/ && $4+0 {t+=$4} END {printf "%.2f\n", t}' docs/costs.md
```
