#!/usr/bin/env bash

set -euo pipefail

selection="$(
  tmux list-panes -a -F '#{pane_id}	#{session_name}:#{window_index}.#{pane_index}	#{window_name}	#{pane_title}	#{pane_current_command}	#{pane_current_path}' |
    fzf \
      --delimiter=$'\t' \
      --with-nth=2.. \
      --layout=reverse \
      --border \
      --prompt='Jump to pane › ' \
      --header='session:window.pane   window   pane title   command   path' \
      --preview='tmux capture-pane -ep -t {1} -S -200' \
      --preview-window='right,60%,wrap' ||
    true
)"

[[ -n "$selection" ]] || exit 0

pane_id="${selection%%$'\t'*}"
session_id="$(tmux display-message -p -t "$pane_id" '#{session_id}')"
window_id="$(tmux display-message -p -t "$pane_id" '#{window_id}')"
tmux switch-client -t "$session_id" \; select-window -t "$window_id" \; select-pane -t "$pane_id"
