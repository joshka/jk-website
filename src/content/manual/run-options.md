---
title: Change how one command runs
description: Skip the working copy, use an earlier operation, or allow an immutable rewrite, for one command.
order: 9
---

Press `f` in a rebase, squash or restore to set jj's global flags for that command. They don't carry
over to the next one. Rebase and squash open a review of the command first, so press `f` again there.

1. Move with `j`/`k` and change an option with `Space`.
1. Press `Enter` to go back to the review, or `Esc` to drop your edits.
1. Check the command, which now has the flags, and press `Enter` to run it.

| Option            | jj flag                 | Default           |
| ----------------- | ----------------------- | ----------------- |
| Working copy      | `--ignore-working-copy` | Snapshot, update  |
| Operation         | `--at-operation`        | Latest            |
| Immutable commits | `--ignore-immutable`    | Protected         |

## Ignore the working copy

jj usually records your edited files before a command and updates them after it. Ignoring skips both,
so the command doesn't see edits you haven't recorded, and your files may no longer match the graph.
The next refresh goes back to normal.

## Run at an earlier operation

Copy an ID from the [operation log](../recovery/#browse-the-operation-log) and enter at least 12
digits of it. `Ctrl-u` returns to the latest.

The command runs against the repository as it was then, which makes a second line of history that jj
has to merge. Restore doesn't offer this, because `@` could be a different change at that point.

## Allow an immutable rewrite

jj protects changes such as those on `main`. This lets one command rewrite them. It also gives you a
different `main` from everyone else's, so be sure that's what you want.
