---
title: Move work with rebase
description: Choose what moves and where, and see the result in the graph before it runs.
order: 4
---

1. Select the change to move, or mark several with `Space`.
1. Press `a r`.
1. Move to the destination with `j`/`k`, or find it with `/`.
1. Check the graph. Moved changes are tagged `moves here`, dotted lines aren't real yet, and new
   conflicts are labeled.
1. Press `Enter` to run it, or `Esc` to cancel.

If you searched, the first `Enter` keeps the match and the next one runs the rebase. `Esc` clears the
search before it cancels.

<img src="../../assets/v0.4/jk-rebase.png" alt="A rebase preview, with the moved change and its destination tagged in the graph" width="1196" height="666" loading="lazy" />

## Choose what moves

| Key | Moves             | jj flag | Good to know                                                    |
| --- | ----------------- | ------- | --------------------------------------------------------------- |
| `r` | This change       | `-r`    | The default. Its descendants stay, on its old parents.          |
| `s` | With descendants  | `-s`    | Use this to move a stack from the selected change up.           |
| `b` | Its branch        | `-b`    | Includes ancestors that the destination doesn't have.           |

## Choose where it goes

| Key | Place  | jj flag | Good to know                                                       |
| --- | ------ | ------- | ------------------------------------------------------------------ |
| `o` | Onto   | `-o`    | The default. The destination becomes the parent.                   |
| `A` | After  | `-A`    | The destination's existing children move on top of what you moved. |
| `B` | Before | `-B`    | The destination and everything above it move on top of it.         |

Workspaces share one graph. Moving changes with After or Before can rewrite work that is checked out
in another workspace, so check the graph for it.

## Rebase onto several changes

Press `Space` on a destination to keep it, then move to another. The changes end up as a merge of
all of them.

## If the destination isn't listed

Rebase offers only the changes the log is showing. Cancel, start jk with a wider log, such as
`jk log -r 'all()'`, and try again. Or name both at the prompt:

```text
:rebase -s SOURCE -o DESTINATION
```

## If jj refuses

The panel shows jj's reason, and `Enter` does nothing. The usual one is that the change is immutable,
for example because it's on `main`. If you mean to rewrite it, `f` opens a review with
[run options](../run-options/), where you can allow it for this one command.

## If your terminal shows a dialog instead

Terminals that don't report their colors get a review dialog, not a graph preview. Choose the
destination first, then check the source, destination and command in the dialog.

## Undo a rebase

Press `a u`. The graph shows what would come back, and `Enter` does it.
