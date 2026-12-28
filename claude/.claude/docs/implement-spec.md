# Rules for running implement-spec

- Expect other sessions to run other specs in the same repo. Run each spec from its own worktree with its integration branch checked out (`git worktree add ../<repo>-spec-<issue#> <integration-branch>`), never two in one checkout. Leave other sessions' worktrees and `ticket/N` branches alone.
- Use the spec's `spec/<issue#>-<slug>` branch as the integration branch when it exists, instead of creating a new one.
- Fetch, then merge `origin/<default branch>` into the integration branch before creating the first worktree, since the spec branch can be behind it. Merge it again and rerun the checks before opening the PR.
- Create each implementer's worktree myself from the integration branch (`git worktree add -b ticket/N .claude/worktrees/ticket-N <integration-branch>`), symlink `node_modules` from the main checkout when the repo has one, and pass the path in the prompt. Don't use the Agent tool's `isolation: "worktree"`: it always bases on the default branch.
- Run tickets that rework the same component one after the other, even when no blocking edge says so.
- Implementers run the type check and the tests their change touches, in the foreground with a 10 minute timeout, then report. I run the full check after each merge. Say so in the prompt: an agent that waits on a background check goes idle and never reports.
- Merge a ticket branch into the integration branch myself (`git merge --no-ff`, then run the checks) when it merges cleanly. Spawn a merger subagent only on conflict. After a conflict is resolved, run the type check before the tests.
- Pass each implementer's report to the spec reviewer, so it can see acceptance checks done by hand.
- After removing the worktrees, delete the merged ticket and review-fix branches with `git branch -d` without asking. Run it from a checkout of the integration branch, since `-d` checks against HEAD. Leave the integration branch alone.
- When I say the PR is merged, confirm it with `gh pr view <PR#> --json state`, then clean up the spec's worktree without asking: from the main checkout, run `git worktree remove ../<repo>-spec-<issue#>`, plus any of this spec's ticket worktrees still left. Never use `--force`. If git refuses because of uncommitted files, show me what they are.
