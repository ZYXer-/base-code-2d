#!/bin/sh
# Stop hook: a reminder for the people working in the repo, shown at every turn end
# while the working tree holds changes that /sync-docs has not recorded. The message
# goes to the user, not to Claude; what binds Claude is the rule in CLAUDE.md.
# Quiet when the tree is clean, and quiet once CHANGELOG.md is among the changes
# (which means /sync-docs is running or has run). Never blocks; exit 0 always.
# Wired into .claude/settings.json at init when the reminder is wanted (the default
# for a work project, not for a personal one); shipped unwired otherwise.
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
changed=$(git status --porcelain 2>/dev/null) || exit 0
[ -z "$changed" ] && exit 0
printf '%s\n' "$changed" | grep -q 'CHANGELOG\.md' && exit 0
printf '{"systemMessage":"Unsynced changes in the repo. Run /sync-docs before ending the session."}\n'
exit 0
