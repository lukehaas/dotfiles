#!/bin/sh
# Clear the colours saved by catppuccin's status modules (run by reset.conf)
set -eu

dir="$HOME/.config/tmux/plugins/tmux/status"
# Skip if catppuccin isn't installed yet
[ -d "$dir" ] || exit 0

# Clear them all in one tmux call
set --
for f in "$dir"/*.conf; do
  m="$(basename "$f" .conf)"
  set -- "$@" \
    set -gu "@catppuccin_${m}_color" \; \
    set -gu "@catppuccin_status_${m}_icon_bg" \; \
    set -gu "@catppuccin_status_${m}_icon_fg" \; \
    set -gu "@catppuccin_status_${m}_text_fg" \;
done
exec tmux "$@" \
  set -gu @catppuccin_kube_context_color \; \
  set -gu @catppuccin_kube_namespace_color
