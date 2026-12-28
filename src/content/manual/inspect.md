---
title: Read changes and compare content
description: Read a change full screen, compare revisions, and see earlier versions of a change.
order: 2
---

The log shows the selected change below it. This chapter covers reading one full screen, comparing
revisions, and finding changes.

## Read a change on the whole screen

`Enter` starts at the description and `d` starts at the first file. The diff has line numbers, code
is colored by language, and the words that changed are marked.

<img src="../../assets/v0.4/jk-read.png" alt="A change on the whole screen, with a colored Rust diff" width="1108" height="578" loading="lazy" />

| Key           | What it does                                             |
| ------------- | -------------------------------------------------------- |
| `j` / `k`     | Scroll. `Space` and `b` move a page.                     |
| `J` / `K`     | Read the next or previous change.                        |
| `[` / `]`     | Go to the previous or next file.                         |
| `{` / `}`     | Go to the previous or next hunk.                         |
| `f`           | List the files. `Enter` goes to one.                     |
| `s`           | Put old and new side by side. Needs about 106 columns.   |
| `/`           | Search. Case matters here, unlike in the log.            |
| `a`           | Open the same actions as in the log.                     |
| `Esc`         | Clear the search, then go back.                          |

Bookmarks, workspaces, operations and past commands open full screen the same way.

## Use jj's own diff

`v d` shows the change as `jj diff` prints it, in the format you configured or through a tool such as
[difftastic](https://difftastic.wilfred.me.uk/). Press `v` there to switch between patch, summary,
stat, types, name only, git and color words.

`[`, `]` and `f` move by file, `h` and `l` fold one, and `z` folds them all. File keys need jj's color-words format,
and [hunk keys do nothing in this view](../audit/#ux-17-diff-format-navigation). To move by hunk,
read the change with `d` instead.

From the shell, the same screen compares any two revisions:

```sh
jk diff -r @-
jk diff --from main --to @
jk diff --from main --to @ --stat
```

To limit a diff to some files, use the prompt: `:diff -r @ src`.

## Find a change in the log

`/` searches the rows you can see. In 0.4.0 it misses descriptions on lines where one
branch joins another, even though it underlines them.

`l` and `h` unfold and fold a change's details in place. A `~` row stands for changes the log leaves
out. `Enter` or `l` on it opens them, and `h` or `Esc` returns.

`v t` switches the log template. To see different changes, start with a revset, such as
`jk log -r 'mine()'`.

## See earlier versions of a change

`v e` opens the evolog: the earlier versions of the change, before each describe, rebase or squash.
To compare two of them, copy their commit IDs into `:interdiff --from OLD --to NEW`.

The [operation log](../recovery/) is different. It records what happened to the whole repository.

## Check the working copy

`g s` shows `jj status`. That is this workspace's `@`, not the change selected in
the log.
From the shell, `jk status 'glob:src/**'` limits it to some files.
