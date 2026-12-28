# A wide window puts the change beside the log. Run it with scripts/record-media.sh.
Output target/media/wide.gif

Set Shell "bash"
Set Theme "Aardvark Ink"
Set Columns 190
Set Rows 34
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
Type "j"
Sleep 1500ms
Screenshot target/media/jk-wide.png
