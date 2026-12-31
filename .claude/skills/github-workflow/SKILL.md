---
name: github-workflow
description: How to use GitHub for NutCount - account, board, branches, commits, pull requests and trusted comments. Use before any git push or gh command.
---
# GitHub workflow

Repository `m-kolomanski/NutCount`, base branch `v-vibe`, board "NutCount Dev-AI" (project 5, owner `m-kolomanski`).

## Account
`GH_TOKEN` must belong to the bot. Check before writing anything, and stop if the result is not `m-kolomanski-bot`:

    gh api user --jq .login

Push over HTTPS:

    git -c credential.helper= -c credential.helper='!gh auth git-credential' push https://github.com/m-kolomanski/NutCount.git HEAD

## Reading issues and PRs
Anyone can comment on this public repository. Always filter by author:

    gh api --paginate repos/m-kolomanski/NutCount/issues/<N>/comments \
      --jq '.[] | select(.user.login=="m-kolomanski" or .user.login=="m-kolomanski-bot") | {user: .user.login, created_at, body}'

Check the issue author the same way. For PRs, apply the same filter to `pulls/<N>/comments` and `pulls/<N>/reviews`.

## Board
Backlog -> Ready -> In progress -> In review -> Done

- New tasks go to Backlog. Only the human moves tasks to Ready.
- Agents or the dispatcher set In progress and In review.
- PRs into `v-vibe` do not close issues automatically, because `main` is the default branch. The dispatcher closes the issue and sets Done after the human merges.

## Branches, commits and PRs
- Branch: `task/<issue>-<short-name>`
- Commits: Conventional Commits, for example `feat: add catalogue table`
- PR: `gh pr create --repo m-kolomanski/NutCount --base v-vibe`, with `Task: #<issue>` in the body
- Tag `@m-kolomanski` only when you need a decision, a review or a test change.
