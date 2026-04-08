#!/bin/bash
# session-end-check.sh
# Fires via Claude Code Stop hook after each response.
# Checks if svn has uncommitted digests or sessions.
# If so, reminds the user to commit before closing.

REPO_DIR="/Users/brandonmolina/bot-ventures/bots/svn"

if [ ! -d "$REPO_DIR" ]; then
  exit 0
fi

UNCOMMITTED=$(cd "$REPO_DIR" && git status --porcelain digests/ sessions/ coordination/ 2>/dev/null)

if [ -n "$UNCOMMITTED" ]; then
  FILE_COUNT=$(echo "$UNCOMMITTED" | wc -l | tr -d ' ')
  echo ""
  echo "┌─────────────────────────────────────────────────────────────┐"
  echo "│  SVN — UNSAVED DIGEST OR SESSION                            │"
  echo "│  ${FILE_COUNT} file(s) uncommitted (digests, sessions, coordination). │"
  echo "│  Commit before closing to preserve your saved digests.      │"
  echo "└─────────────────────────────────────────────────────────────┘"
fi

exit 0
