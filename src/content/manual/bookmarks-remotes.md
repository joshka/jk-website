---
title: Manage bookmarks and check remotes
description: Create, move and delete bookmarks, fetch from a remote, and see what a push would send.
order: 5
---

Press `g b`, or run `jk bookmark list`. Bookmarks are listed the way jj prints them, and the selected
one's changes since trunk are below. `Enter` gives those changes the whole screen.

A remote bookmark is left out when it matches your local one. Untracked, deleted and conflicted ones
are listed.

<img src="../../assets/v0.4/jk-bookmarks.png" alt="The bookmark list, with the selected bookmark’s changes below" width="1108" height="578" loading="lazy" />

## Create a bookmark

1. Press `a c` and type a name.
1. Press `Tab` if you want a revision other than `@`, and type it.
1. Press `Enter` to see the command, then `Enter` to run it.

The revision always starts as `@`, not the change you selected in the log. `Esc` in the preview
returns to the form with your text.

## Move or delete a bookmark

Select a local bookmark, then:

- `a m` moves it. The target starts as `@`.
- `a d` deletes it. The change it points to stays.

Both show the command first. They need a local bookmark with a single target, so sort out a
conflicted one with jj itself. Rename, track, untrack and forget work at the `:` prompt, for example
`:bookmark track feature@origin`.

## Fetch

1. Press `a f` and choose a remote.
1. Press `Enter` to see the command, then `Enter` to run it.

The output stays on screen, and the list behind it is refreshed. If a fetch needs a password that your
SSH agent or credential helper can't supply, run it outside jk, which has no way to ask you for one.

## See what a push would send

Select a local bookmark, press `a p` and choose a remote. jk runs `jj git push --dry-run` for that one
bookmark. It may contact the remote, but it changes nothing there.

jk can't push for real yet. Run `jj git push --bookmark NAME` in another terminal, then press `r`.

The `:` prompt refuses bookmark create, move and delete, and fetch and push, and points you to this
screen.
