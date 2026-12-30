---
description: Gate, commit, open a PR into main, and merge only when the rule allows
---

Ship the current change as a pull request:

1. Run the full gate — the six steps in `/gate` — stopping on the first
   failure.
2. Work from a branch CI runs on — `feat/**`, `fix/**`, `chore/**`, `docs/**`;
   if the current branch doesn't match, create one from it with a descriptive
   name before pushing.
3. Commit with a public-quality conventional message: subject ≤ 72 chars, body
   explains the why. The repo is a showcase — no filler.
4. Push the branch and open the PR into `main` with `gh pr create`
   (title = commit subject; body = what / why / how it was verified) and
   `--assignee @me`.
5. A PR that changes a section's rendering fails the golden `verify` check on
   the now-stale baselines — expected (`test/golden/README.md`). On a reviewed
   `fix/**` branch, rebased on `main`, the owner may run `generate` on it and
   the branch fast-forwards onto the baseline commit (preconditions in that
   README); otherwise say so in the PR body and the owner regenerates on
   `main` after merge.
6. Wait for CI, and check that both reviews (`reviewer`, then the Codex second
   opinion) passed on the PR's head commit and are recorded there, as
   `CLAUDE.md` → **Git & publication** defines, also when the change skipped
   the pipeline; a commit added after them needs them again.
7. Merge only if `CLAUDE.md` → **Git & publication** allows it; otherwise
   leave the PR open for the owner. Never push `main` directly. Each merge
   deploys production at once (`cd.yml`).

Report the PR URL, the gate results and whether the PR was merged.
