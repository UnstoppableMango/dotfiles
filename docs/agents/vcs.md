# VCS: git

This repository's history is kept in git; its remote is `origin` and its default branch is `main`.
Each Operation below is the command that performs it here.

## Operations

- **Branch**: `git fetch origin`, then `git switch -c <branch> origin/main`.
- **Commit**: `git add <paths>`, then `git commit -m "<message>"`, staging paths by name rather than `git add -A`.
- **Push**: `git push -u origin <branch>`.
  Only after a Rebase of a branch already pushed, use `git push --force-with-lease=<branch>:<old head> origin <branch>`, where `<old head>` is the branch's head before the Rebase, so commits someone else pushed meanwhile stop the Push; never force otherwise.
- **Discard**: `git restore --staged --worktree -- <paths>` drops uncommitted changes to those paths.
- **Rebase**: `git rebase <onto>`; on conflicts, resolve, `git add` the files, then `git rebase --continue`. Sync and Restack both use it.
- **Sync**: `git fetch origin`, then Rebase onto `origin/main`.

## Stacking

Where `forge.md`'s Stacking names one of these Operations, the Forge's native command replaces the one here.

- **Branch on a parent**: `git fetch origin`, then `git switch -c <branch> origin/<parent branch>`.
- **Fork point**: `git merge-base origin/<branch> <parent head>`, the last of the parent's commits the branch holds, where `<parent head>` is the parent PR's last head commit (Read a PR on the Forge).
- **Parent merged**: the parent's PR merged (Read a PR on the Forge) and, after `git fetch origin`, `git merge-base --is-ancestor <fork point> origin/main` fails, so the branch still holds commits the merge replaced.
- **Restack**: `git fetch origin`, then `git rebase --onto origin/<parent base> <fork point> <branch>`, where `<parent base>` is the branch the parent's PR merged into. Then Push, which here forces with lease.
  Restack each branch stacked on this one onto it the same way, with this branch's head before its Restack as `<parent head>` and this branch as `<parent base>`.
