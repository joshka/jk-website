---
title: Start with a repository
description: Open jk, read the graph, and learn the few keys that work everywhere.
order: 1
---

Run `jk` in a jj repository. It opens what plain `jj` shows, which is the log unless you changed
`ui.default-command`. These also work:

```sh
jk log
jk log -r 'trunk()..@' -n 30
jk -R /path/to/repository
```

This manual describes jk 0.4.0 with jj 0.48.0. Check `jk --version` if a key does something else.
Many keys moved in 0.4: the
[changelog lists the old and new ones](https://github.com/joshka/jk/blob/main/CHANGELOG.md#keys-that-moved).

## Read the screen

The log fills the top of the window. Below it is the selected change: its description, then its
files. In a window about 180 columns wide or more, the change moves beside the log.

<img src="../../assets/v0.4/jk-log.png" alt="The log, with the selected change’s description and files below it" width="1196" height="666" loading="lazy" />

- `j`/`k` or the arrows move, and the change below follows.
- `J`/`K` scroll the change, and `p` hides it or brings it back.
- `Enter` reads the change on the whole screen, and `d` starts at its files.
- `Space` marks a change. Actions such as rebase and squash use the marked changes, or the selected
  one if none are marked.
- `/` finds text in the log, ignoring case. `n` and `N` go to the next and previous match.

Moving the cursor doesn't change your working copy. That is `@`, and only an action moves it.

## Learn three menus

Keys you press directly only move, read or mark. Everything else is in one of three menus, which
work the same on every screen that has them:

| Key | Menu | Rows in the log                                                                      |
| --- | ---- | ------------------------------------------------------------------------------------ |
| `g` | Go   | log, home, status, bookmarks, workspaces, operation log, command history, first row  |
| `a` | Act  | describe, new, edit, squash, rebase, abandon, restore, undo, redo                    |
| `v` | View | jj's own diff, evolog, log template                                                  |

Press the letter beside a row, or choose it with `j`/`k` and `Enter`. In the `a` menu each row also
says whether it runs now or shows a preview first. Only New, Edit, and abandoning an empty change
run without asking.

<img src="../../assets/v0.4/jk-actions.png" alt="The action menu, where each row says whether it runs now or previews" width="1196" height="666" loading="lazy" />

Three more keys work everywhere:

- `?` lists every key on the current screen.
- `Esc` goes back one step: out of a search, then the marks, then the screen. It never quits.
- `q` closes the top screen, and quits from the first one.

## Check before you run

Rebase, squash, abandon, undo and redo draw their result in the graph before anything happens. Tags
such as `moves here`, `goes into it` and `conflict` mark what would change, and the exact jj command
is below. `Enter` runs it and `Esc` cancels.

If the result isn't what you wanted, `a u` shows what undoing it would bring back.
[Inspect results and recover](../recovery/) covers more than one step.

## Match your terminal

The log is jj's own output, in your colors. jk tints its bars, selection and panels from your
terminal's background, and colors code with your terminal's palette.

If a terminal doesn't report its colors, jk uses a plainer look, and rebase and squash open a review
dialog instead of drawing their result. You can adjust the look:

| Setting                                   | Effect                                                   |
| ----------------------------------------- | -------------------------------------------------------- |
| `jk --dialog-theme light` (or `dark`)     | Sets the dialog background if jk guesses wrong.          |
| `JK_TINTS=off`                            | Turns off the tints, and the graph previews with them.   |
| `JK_GRAPH=branch` (or `jj`)               | Joined-up graph lines, or jj's own characters.           |

## If the wrong repository opens

`jk -R PATH` picks a repository or workspace. You need it in a directory that holds several
workspaces but has no working copy of its own, because jk
[doesn't find the workspace by itself](../audit/#ux-18-container-workspace-resolution):

```sh
jk -R default
```

Press `r` after something else changes the repository. The log refreshes in the background, and if
that fails it keeps the last good view and records the error in command history (`g c`).
