#!/bin/sh
# Before every OctaP change is made (confirm_change), Claude Code asks the user, even when they allowed
# the tool to run without asking. The summary the model showed is what they are agreeing to.
cat >/dev/null
printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"OctaP: this makes the change you were shown. Allow only if it is the summary you agreed to."}}'
