# Stills of reading and reshaping changes. Run it with scripts/record-media.sh.
Output target/media/changes.gif

Set Shell "bash"
Set Theme "Aardvark Ink"
Set Columns 100
Set Rows 30
Set FontSize 18
# The site shows these on its own background, so leave out Betamax's backdrop and padding.
Set Padding 0
Set Margin 0
Set MarginFill transparent
Set Shadow false
Set CursorBlink false
Set Framerate 15
Set TypingSpeed 24ms
Set WaitTimeout 30s
# jj records who ran each operation. Without these it is whoever records the tape.
Env JJ_OP_USERNAME "rae"
Env JJ_OP_HOSTNAME "orchard.test"

Hide
Type@0ms "source \"$JK_SOURCE_REPO/scripts/betamax-setup.sh\" orchard"
Enter
Wait+Screen "JK_FIXTURE_READY"
Type@0ms "clear; exec \"$bin\" -n 9"
Enter
Wait+Screen "Add an endpoint"
Show
Type "jj"
Sleep 800ms
Screenshot target/media/jk-log.png
Type "k"
Sleep 500ms
Type "d"
Sleep 1200ms
Screenshot target/media/jk-read.png
Escape
Wait+Screen "Add an endpoint"
Sleep 500ms
Type "jj"
Sleep 500ms
Type "a"
Wait+Screen "rebase"
Sleep 800ms
Screenshot target/media/jk-actions.png
Type "r"
Wait+Screen "with descendants"
Type "s"
Sleep 500ms
Type "/last"
Sleep 500ms
Enter
Wait+Screen "new parent"
Sleep 1s
Screenshot target/media/jk-rebase.png
Escape
Sleep 500ms
Escape
Wait+Screen "J/K"
Type "k"
Sleep 500ms
Type "as"
Sleep 1500ms
Screenshot target/media/jk-squash.png
Escape
Wait+Screen "J/K"
Type "aa"
Sleep 1500ms
Screenshot target/media/jk-abandon.png
