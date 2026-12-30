#!/bin/sh
# Colour the tmux tab that Claude Code runs in. Called by hooks in ~/.claude/settings.json.
# Usage: tmux-tab-color.sh working|done|waiting|clear

case "$1" in
  working) color=yellow ;;
  done)    color=green ;;
  waiting) color=red ;;
  clear)   color= ;;
  *)       echo "usage: $0 working|done|waiting|clear" >&2; exit 1 ;;
esac

pane=$TMUX_PANE
if [ -z "$pane" ]; then
  # Claude can run in a background process that has lost the tmux variables.
  # Walk up the parent processes until one of them is a tmux pane.
  panes=$(tmux list-panes -a -F 'pane #{pane_pid} #{pane_id}' 2>/dev/null) || exit 0
  pane=$({ echo "$panes"; ps -axo pid=,ppid=; } | awk -v p="$$" '
    $1 == "pane" { id[$2] = $3; next }
    { parent[$1] = $2 }
    END { while (p > 1) { if (p in id) { print id[p]; exit } p = parent[p] } }')
fi
[ -n "$pane" ] || exit 0

if [ -n "$color" ]; then
  tmux set -w -t "$pane" @claude_color "$color"
else
  tmux set -wu -t "$pane" @claude_color
fi
