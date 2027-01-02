---
title: Run other commands
description: Run any jj command or program from inside jk, and keep its output.
order: 8
---

`:` runs a jj command and `!` runs any other program. Both run as soon as you press `Enter`, with no
preview, and both are recorded in command history.

## Run a jj command

Type what you would type after `jj`:

```text
:status
:log -r 'mine()'
:describe -m 'Explain the parser change' @
```

A command with its own screen, such as `:log`, `:status` or `:op log`, opens it. Any other shows what it
printed. The change you selected isn't passed along, so name the revision.

In the output, `e` edits and reruns the command, and `Esc` goes back. If it changed the repository,
[press `r` in the log](../audit/#ux-09-command-result-refresh), which doesn't refresh by itself.

The prompt [edits only at the end of the line](../audit/#ux-13-command-editing): Backspace deletes and
`Ctrl-u` clears.

## Use commands jk has no screen for

These don't need an editor, so they work:

| To do this                          | Run                                               |
| ----------------------------------- | ------------------------------------------------- |
| Finish the current change           | `:commit -m 'Check the parser input'`             |
| Split out some files                | `:split -r @ -m 'Add parser tests' tests`         |
| Move fixes into the right ancestors | `:absorb --from @`                                |
| Copy a change                       | `:duplicate @-`                                   |
| Reverse a change                    | `:revert -r @- -o @`                              |
| List conflicts                      | `:resolve --list`                                 |
| Compare two versions of a change    | `:interdiff --from OLD --to NEW`                  |
| Track a remote bookmark             | `:bookmark track feature@origin`                  |

Bookmark create, move and delete, and fetch and push, are refused here. Use the
[bookmarks screen](../bookmarks-remotes/).

## Run another program

```text
!rg -n 'TODO' src
!cargo test
```

There's no shell, so `$`, `|` and `>` are passed on as they are. To use them, run a shell:

```text
!sh -c 'git log --oneline | head -n 5'
```

It runs in the repository jk was started with. `a u` can't undo what a program does to your files.

## Leave jk for interactive tools

Commands run from jk can't use your terminal. Editors, merge tools, password prompts and commands such
as `jj split` without files or `jj diffedit` need another terminal. Press `r` in jk when you're done.
