#!/bin/bash
# Copies daybreak into ~/.local/bin and (re)loads the launchd agent that runs
# it at 6:15 on weekdays. Deployed files are copies — pulling the repo changes
# nothing until this runs again.
set -euo pipefail
cd "$(dirname "$0")"

AGENT="com.toolbelt.daybreak"
PLIST="$HOME/Library/LaunchAgents/$AGENT.plist"

mkdir -p "$HOME/.local/bin" "$HOME/.local/state" "$HOME/Library/LaunchAgents"
rm -f "$HOME/.local/bin/daybreak"   # never copy through a stale symlink
install -m 0755 bin/daybreak "$HOME/.local/bin/daybreak"

sed "s|__HOME__|$HOME|g" "launchd/$AGENT.plist.template" > "$PLIST"
launchctl bootout "gui/$(id -u)/$AGENT" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$PLIST"

echo "daybreak deployed: ~/.local/bin/daybreak, agent $AGENT (weekdays 6:15)"
[ -s "$HOME/.config/daybreak/config.json" ] ||
  echo "  no lights chosen yet — run: daybreak setup"
