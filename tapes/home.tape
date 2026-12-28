# The homepage animation. Run it with scripts/record-media.sh.
Output target/media/jk-home.gif

Set Shell "bash"
Set Theme "Aardvark Ink"
Set Columns 100
Set Rows 30
Set FontSize 18
Set Padding 16
Set CursorBlink false
Set Framerate 15
Set TypingSpeed 24ms
Set WaitTimeout 30s
# jj records who ran each operation. Without these it is whoever records the tape.
Env JJ_OP_USERNAME "rae"
Env JJ_OP_HOSTNAME "orchard.test"
Set KeyboardOverlay Input

Hide
Type@0ms "source \"$JK_SOURCE_REPO/scripts/betamax-setup.sh\" orchard"
Enter
Wait+Screen "JK_FIXTURE_READY"
Type@0ms "clear; exec \"$bin\" -n 9"
Enter
Wait+Screen "Add an endpoint"
Show
Caption "The change under the cursor is always in view."
Sleep 1500ms
Type "j"
Sleep 900ms
Type "j"
Sleep 1800ms
Screenshot target/media/check-home-log.png

Caption "Enter reads it on the whole screen."
Enter
Sleep 2200ms
Type "}"
Sleep 1500ms
Escape
Wait+Screen "Add an endpoint"
Sleep 800ms

Caption "a acts on it. Each row says whether it asks first."
Type "j"
Sleep 600ms
Type "a"
Wait+Screen "rebase"
Sleep 2s
Screenshot target/media/check-home-actions.png

Caption "A rebase shows where everything would go before it runs."
Type "r"
Wait+Screen "with descendants"
Sleep 1200ms
Type "s"
Sleep 1500ms
Type "/last"
Sleep 700ms
Enter
Wait+Screen "new parent"
Sleep 2800ms
Screenshot target/media/check-home-rebase.png
Caption "Enter runs it."
Enter
Wait+Screen "undo"
Sleep 1800ms
Caption "Undo shows what would come back."
Type "au"
Sleep 2500ms
Screenshot target/media/check-home-undo.png
Enter
Sleep 2s
