# The same log in a light terminal. Run it with scripts/record-media.sh.
Output target/media/light.gif

Set Shell "bash"
Set Theme "Catppuccin Latte"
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
Sleep 1500ms
Screenshot target/media/jk-light.png
