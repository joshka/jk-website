---
title: Create and reshape changes
description: Describe, create, edit, squash, abandon and restore changes.
order: 3
---

Select a change in the log, or open it full screen, and press `a`. The actions below work from
either place.

## Describe a change

1. Press `a d`. The editor opens with the current description.
1. Edit it. `Ctrl-j` adds a line.
1. Press `Enter` to save, or `Esc` to discard your edits.

`Ctrl-u` clears the text, and `Ctrl-z` and `Ctrl-Shift-z` undo and redo while you type. If jj refuses
the description, the editor keeps your text.

## Start a new change

`a n` runs `jj new` at once, on top of the selected change.

To make a merge, mark each parent with `Space`, in order, then press `a n`. The marks stay after the
new change appears, so press `Esc` to clear them before the next action.

## Go back to an existing change

`a e` runs `jj edit` at once. Your files become that change's files, and `@` moves to it.

## Squash changes together

1. Select the change to squash, or mark several with `Space`.
1. Press `a s`. The destination starts at the change's parent.
1. Pick another destination with `j`/`k`, or find one with `/`.
1. Press `u` to keep the destination's description, or `b` to combine them all.
1. Check the graph, then press `Enter`.

The squashed changes are struck out, and the destination is tagged `into this`. If you searched, the
first `Enter` keeps the match and the next one runs the squash.

<img src="../../assets/v0.4/jk-squash.png" alt="A squash preview: the source is struck out and the destination is tagged" width="1196" height="666" loading="lazy" />

Squash moves whole changes. For part of one, name the files at the prompt:

```text
:squash --from @ --into @- src/queue.rs
```

Add `-u` or `-m` if both changes have descriptions, because jk can't open the editor that jj would use
to combine them.

## Abandon a change

`a a` abandons an empty change with no description at once. Any other change opens a question that
lists its files, names any bookmark that would be deleted, and strikes the change out in the graph.

<img src="../../assets/v0.4/jk-abandon.png" alt="The abandon question, listing three files and a bookmark that would be deleted" width="1196" height="666" loading="lazy" />

`Enter` abandons it, `d` shows its diff, `y` copies the command and `Esc` cancels.

## Restore files from another change

`a t` replaces everything in your working copy with the files from the selected change. Clear any
marks first, as restore takes one source.

The dialog shows the source and says `all paths`. Unlike the actions above, it doesn't draw a
preview in the graph. To restore only some files, use the prompt:

```text
:restore --from main README.md
```

## Do what jk has no screen for

Commit, split, absorb, duplicate and revert work from the
[`:` prompt](../command-mode/#run-a-jj-command) when they need no editor. Resolving conflicts needs a
merge tool, so run `jj resolve` in another terminal and press `r` when you come back.
