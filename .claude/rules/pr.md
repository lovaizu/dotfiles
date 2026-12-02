# Pull requests

When a process fix comes out of the work at hand and you can make it right away, put it into the same PR. PR #28 did this with `.claude/rules/readme.md`. Make any other fix that you can make right away, such as a small one found during other work, in a pull request of its own, from a worktree of its own, with no GitHub Issue, because an Issue adds a step and keeps nothing that the pull request doesn't. Open an Issue only for a fix that you leave for later, so that the Issue keeps the fix until someone takes it up. A PR holds only what belongs to its work.

A PR that resolves a GitHub Issue says `Closes #N` in its description, so that merging the PR closes the Issue. PR #11 didn't say it, and GitHub Issue #9 stayed open until the user closed it by hand.
