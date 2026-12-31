# AGENTS.md

This directory is the checkout root for AI agents.
The human checkout root is the directory above it, and its AGENTS.md applies here too.

This file is a symlink into the Nix store, written by home-manager.
Edit `modules/agent-src/AGENTS.md` in `github.com/UnstoppableMango/dotfiles` and rebuild; edits here will not stick.

## Layout

The layout matches the human root: the path of a checkout is the path of its remote, `<host>/<owner>/<repo>`.
Every `origin` here is an HTTPS URL, so pushing needs a token, such as `gh auth` for GitHub.

nix2git declares these checkouts and creates each one as an empty repository with `origin` and branch tracking set.
It never clones, so run `git pull` once in a new checkout to get its history.
To add a repository, add it to `dotfiles.agentSrc.repositories` in dotfiles rather than cloning one here by hand.

## Rules

Work in the checkouts here, not in the human root above.
A checkout there is the user's own working tree, with their uncommitted changes and branches.
