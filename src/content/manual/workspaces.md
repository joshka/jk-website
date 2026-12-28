---
title: Work across workspaces
description: Look into, add, rename, update and forget jj workspaces.
order: 6
---

A workspace is a directory with its own working copy. All of a repository's workspaces share one
graph. Press `g w`, or run `jk workspace list`, to see them.

## Look into another workspace

Select it. Its changes since trunk are below the list.

- `Enter` reads those changes on the whole screen.
- `d` shows the diff of its working copy.
- `v s` shows its status, and `v l` its log.

This doesn't switch jk to that workspace. `:` and `!` still run in the one jk started in, and
[the prompt doesn't say so](../audit/#ux-12-command-scope-visibility). To work in another one, start
jk there or with `jk -R PATH`.

## Add a workspace

1. Press `a a` and type a path, such as `../review`. It is relative to the selected workspace.
1. Press `Enter`. Check the path, and the commit the workspace would start from.
1. Press `Enter` to create it.

The last part of the path becomes the workspace's name. For another starting revision, use the prompt:
`:workspace add ../review -r main`.

## Rename a workspace

`a r` changes the name that jj uses. The directory keeps its name.

If an add or rename fails, for example because the name is taken,
[you have to type it again](../audit/#ux-10-workspace-retry-state). `g c` has the full error.

## Update a stale workspace

A workspace goes stale when its working copy is rewritten from somewhere else. Select it and press
`a s`. jk shows the `jj workspace update-stale` command, and `Enter` updates the files on disk.

## Forget a workspace

`a f` makes jj stop tracking the workspace. The directory and its files stay on disk, so delete them
yourself if you don't need them.

`a u` and `a o` undo and redo here too. They change what jj has recorded, so undoing an add leaves the
new directory behind.
