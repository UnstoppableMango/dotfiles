# VCS: git

This repository's history is kept in git; its remote is `origin` and its default branch is `main`.
Each Operation below is the command that performs it here.

## Operations

- **Branch**: `git fetch origin`, then `git switch -c <branch> origin/main`.
- **Commit**: `git add <paths>`, then `git commit -m "<message>"`, staging paths by name rather than `git add -A`.
- **Push**: `git push -u origin <branch>`.
  Only after a Rebase of a branch already pushed, use `git push --force-with-lease origin <branch>`; never force otherwise.
- **Discard**: `git restore --staged --worktree -- <paths>` drops uncommitted changes to those paths.
- **Rebase**: `git rebase <onto>`; on conflicts, resolve, `git add` the files, then `git rebase --continue`. Sync and Restack both use it.
- **Sync**: `git fetch origin`, then Rebase onto `origin/main`.

## Stacking

Where `forge.md`'s Stacking names one of these Operations, the Forge's native command replaces the one here.

- **Branch on a parent**: `git fetch origin`, then `git switch -c <branch> origin/<parent branch>`.
- **Parent merged**: the parent's PR merged (Read a PR on the Forge) and its last head commit is still on the branch but not on the default branch: after `git fetch origin`, `git merge-base --is-ancestor <parent head> origin/<branch>` succeeds and `git merge-base --is-ancestor <parent head> origin/main` fails.
- **Restack**: after the parent's PR squash-merges, `git fetch origin`, then `git rebase --onto origin/main <parent head> <branch>`, where `<parent head>` is the parent PR's last head commit (Read a PR on the Forge). Then Push, which here forces with lease,.
  Then, for each branch stacked on this one, `git rebase --onto <branch> <old head> <child>`, where `<old head>` is this branch's head before the Restack, and Push it, so a deeper Stack stays on its parent.
