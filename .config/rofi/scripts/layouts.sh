#!/usr/bin/env bash
# layouts.sh — rofi script modi for launching Hyprland workspace layouts
# Each layout is a function below; add a line to the list + case to register it.

# Launch a command on a workspace without switching to it
on_ws() {
  local ws="$1"
  shift
  hyprctl dispatch exec "[workspace $ws silent] $*" >/dev/null
}

layout_management() {
  local dir="$HOME/management-system"

  on_ws 1 "kitty zsh -c 'fastfetch; exec zsh'"
  on_ws 2 "kitty --directory $dir"
  on_ws 2 "kitty --directory $dir"
  on_ws 3 "code $dir"
  on_ws 5 "firefox"
  on_ws 6 "chromium"

  hyprctl dispatch workspace 2 >/dev/null
}

# ── List mode ────────────────────────────────────────────────────────
if [ -z "$1" ]; then
  echo "  Management system"
  exit 0
fi

# ── Action mode ──────────────────────────────────────────────────────
case "$1" in
*"Management system"*)
  layout_management
  ;;
esac
