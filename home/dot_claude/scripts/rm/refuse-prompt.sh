#!/bin/bash
# Refuses each Bash command that Claude Code would hold for the user's
# approval in the permission mode bypassPermissions. In that mode, Claude Code
# asks when it can't rule out a dangerous removal. Subagents and the agents in
# herdr panes run without the user, so they wait on that prompt.
# check-command.sh knows some forms and says how to write each. This hook
# answers the prompt of any other form, so that no form has to be known first.
# It only refuses, so the check of Claude Code stays in force.
set -uo pipefail
# A Claude Code started from a desktop app doesn't always have the tools of
# mise on PATH, so the hook adds them as the shells do.
PATH="$HOME/.local/bin:$PATH"
[ -f "$HOME/.config/shell/mise.sh" ] && . "$HOME/.config/shell/mise.sh"

message="The command didn't run. Claude Code couldn't rule out a dangerous removal in it, and would ask the user for approval, which an agent without the user would wait on. If the command deletes nothing, write it in plain syntax: put a script with many backslashes or nested quotes in a file with the Write tool, and run that file. If it deletes anything, by rm or any other means, don't send that part again in another form. Go on with the rest, and tell the user the exact command and why it's needed."
jq --arg m "$message" 'select(.permission_mode == "bypassPermissions" and .tool_name == "Bash")
  | {hookSpecificOutput: {hookEventName: "PermissionRequest", decision: {behavior: "deny", message: $m}}}'
