# Forge: GitHub

This repository lives on GitHub at `https://github.com/UnstoppableMango/dotfiles`.
Each Operation below is the command that performs it here; Push is the VCS's, in `vcs.md`.

## Operations

- **Open a PR**: after Push, `gh pr create --head <branch> --base main --title "..." --body-file -` with the body on stdin.
- **Read a PR**: `gh pr view <number> --comments`, or `gh pr view <number> --json baseRefName,headRefName,headRefOid,state` for the branches and the head commit.
- **Read checks**: `gh pr checks <number>`, with `--watch` to wait for them; `gh run list` and `gh run view <run> --log-failed` for the runs behind them.
- **Closing keyword**: `Closes #<number>` in the PR body closes the issue on merge.

## Stacking

Stacks go through GitHub's native `gh stack` extension (`gh extension install github/gh-stack`); its agent Skill installs with `gh skill install github/gh-stack`.
These commands replace `vcs.md`'s for the same Operations.

- **Branch on a parent**: `gh stack checkout <parent PR>`, or `gh stack init --base main <parent branch>` when the parent isn't in a stack yet, then `gh stack add <branch>`.
- **Open a stacked PR**: `gh stack submit`, which pushes every branch in the stack and opens or updates their PRs.
- **Restack**: `gh stack sync`, which fetches, rebases the stack past merged PRs and pushes; on a conflict, `gh stack rebase`, resolve, then `gh stack rebase --continue`.
- **Retarget a PR**: `gh pr edit <number> --base <parent base>`, when the parent merged into `<parent base>` but its branch remains.

## Tooling

- **CLI**: `gh`, the GitHub CLI. Inside a clone it picks the repo from the git remote; `--repo UnstoppableMango/dotfiles` overrides it.
- **Auth**: `gh auth login`, or `GH_TOKEN` in the environment.
- **Raw API**: `gh api <endpoint>`, a REST path where `{owner}` and `{repo}` fill in, or `gh api graphql -f query='...'`.

## Automation

GitHub Actions, with workflows in `.github/workflows/`.

## Discovery

- `gh <command> --help` lists a command's flags and JSON fields.
- The REST reference is at `https://docs.github.com/rest`.
