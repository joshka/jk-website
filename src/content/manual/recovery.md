---
title: Inspect results and recover
description: Undo with a preview, read what a command did, and go back further when one step isn't enough.
order: 7
---

## Undo and redo

`a u` undoes the last operation, and `a o` redoes what you undid. From the log, both draw the result in
the graph first: changes that return are tagged `comes back`. `Enter` runs it.

Undo reverses the repository's last operation, whichever change is selected. That may be something
another terminal or tool did, so read the line that says what it undoes. In bookmarks and workspaces,
you see the command without the graph.

Undo changes only the repository. It doesn't take back a push, or delete a directory that adding a
workspace made.

## Read what a command did

`g c` lists the commands you ran in this session, newest first, with the selected one's output below.

- `Enter` reads the output on the whole screen.
- `y` copies the command.
- `v o` opens the operation it made.
- `v a` adds the commands jk ran to draw its screens. One that failed is always listed.

The list is gone when you quit. Text that looks like a password or token is hidden.

<img src="../../assets/v0.4/jk-history.png" alt="Command history, with the output of jj undo below" width="1196" height="666" loading="lazy" />

## Browse the operation log

`g o` lists what has happened to the repository, across sessions and tools. What the selected operation
changed is shown below. `Enter` gives it the whole screen, and `d` shows its diff.

<img src="../../assets/v0.4/jk-operations.png" alt="The operation log, with what the selected operation changed below" width="1196" height="666" loading="lazy" />

## Go back further

Find the operation you want in `g o`, and look at the repository as it was then:

```text
:--at-operation OPERATION log
```

To return to that state, run this. It runs as soon as you press `Enter`:

```text
:op restore OPERATION
```

It brings back everything as it was, including bookmarks and other people's fetched changes. It is an
operation too, so `a u` can undo it. Press `r` in the log afterwards.

## When a refresh fails

The log keeps showing the last good view, and the error goes to command history. Fix the cause, press
`r`, and check the log again before you change anything.
