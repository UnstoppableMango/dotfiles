# Forge: GitHub

This repository lives on GitHub at `https://github.com/UnstoppableMango/dotfiles`.
Each Operation below is the command that performs it here; Push is the VCS's, in `vcs.md`.

## Operations

- **Open a PR**: after Push, `gh pr create --head <branch> --base main --title "..." --body-file -` with the body on stdin.
- **Read a PR**: `gh pr view <number> --comments`, or `gh pr view <number> --json baseRefName,headRefName,headRefOid,state` for the branches and the head commit.
- **Read checks**: `gh pr checks <number>`, with `--watch` to wait for them; `gh run list` and `gh run view <run> --log-failed` for the runs behind them.
- **Closing keyword**: `Closes #<number>` in the PR body closes the issue on merge.

## Stacking

GitHub retargets a child PR to its parent's base when the parent's branch is deleted on merge.

- **Open a stacked PR**: Open a PR with `--base <parent branch>`.
- **Retarget a PR**: `gh pr edit <number> --base main`, when the parent merged but its branch remains.

## Tooling

- **CLI**: `gh`, the GitHub CLI. Inside a clone it picks the repo from the git remote; `--repo UnstoppableMango/dotfiles` overrides it.
- **Auth**: `gh auth login`, or `GH_TOKEN` in the environment.
- **Raw API**: `gh api <endpoint>`, a REST path where `{owner}` and `{repo}` fill in, or `gh api graphql -f query='...'`.

## Automation

GitHub Actions, with workflows in `.github/workflows/`.

## Discovery

- `gh <command> --help` lists a command's flags and JSON fields.
- The REST reference is at `https://docs.github.com/rest`.
