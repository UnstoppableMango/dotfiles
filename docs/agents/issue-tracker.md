# Issue tracker: GitHub

Issues and specs for this repo live as issues on `github.com/UnstoppableMango/dotfiles`.
Use the `gh` CLI for all operations; it picks the repo from the git remote inside a clone, and `--repo UnstoppableMango/dotfiles` overrides it (`GH_REPO=UnstoppableMango/dotfiles` for `gh api`).

## Conventions

- **Create an issue**: `gh issue create --title "..." --body-file -` with the body on stdin (a heredoc for multi-line bodies). Add `--label <name>` to label it on creation.
- **Read an issue**: `gh issue view <number> --comments`, or `--json number,title,body,labels,comments` for fields.
- **List issues**: `gh issue list --state open --json number,title,body,labels`, with `--label` to filter.
- **Comment on an issue**: `gh issue comment <number> --body "..."`
- **Apply / remove labels**: `gh issue edit <number> --add-label "..."` / `--remove-label "..."`
- **Close**: `gh issue close <number> --comment "..."`.
- **Add a blocker**: `gh api --method POST repos/{owner}/{repo}/issues/<number>/dependencies/blocked_by -F issue_id=<id>`, a native GitHub dependency, where `<id>` is the blocker's database id (`gh api repos/{owner}/{repo}/issues/<blocker> --jq .id`), not its number.
  List an issue's blockers with `gh api repos/{owner}/{repo}/issues/<number>/dependencies/blocked_by`; `--jq .issue_dependencies_summary.blocked_by` on the issue gives the count still open.

## Pull requests as a triage surface

**PRs as a request surface: no.** _(Set to `yes` if this repo treats external PRs as feature requests; `/mattpocock-skills:triage` reads this flag.)_

When set to `yes`, PRs run through the same labels and states as issues, using `gh pr view <number> --comments` to read and `gh pr comment` and `gh pr edit` with the same flags to comment and label, since GitHub shares one number space across issues and PRs.

## When a skill says "publish to the issue tracker"

Create a GitHub issue.

## When a skill says "fetch the relevant ticket"

Run `gh issue view <number> --comments`.

## Wayfinding operations

Used by `/mattpocock-skills:wayfinder`. The **map** is a single issue with **child** issues as tickets.

- **Map**: a single issue labelled `wayfinder:map`, holding the Notes / Decisions-so-far / Fog body.
- **Child ticket**: a GitHub sub-issue of the map, `gh api --method POST repos/{owner}/{repo}/issues/<map>/sub_issues -F sub_issue_id=<id>` with the child's database id. Labels: `wayfinder:<type>` (`research`/`prototype`/`grilling`/`task`). Once claimed, the ticket is assigned to the driving dev.
- **Blocking**: the **Add a blocker** convention above.
  A ticket is unblocked when every blocker is closed.
- **Frontier query**: list the map's open sub-issues (`gh api --paginate repos/{owner}/{repo}/issues/<map>/sub_issues --jq '.[] | select(.state == "open")'`), drop any with an open blocker or an assignee; first in map order wins.
- **Claim**: `gh issue edit <n> --add-assignee @me`, the session's first write.
- **Resolve**: `gh issue close <n> --comment "<answer>"`, then append a context pointer (gist + link) to the map's Decisions-so-far.
