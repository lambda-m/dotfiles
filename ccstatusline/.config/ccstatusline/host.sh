#!/bin/sh
# ccstatusline custom command: "<host badge> <project dir>"
#
# Host badge: white bold text on a per-machine background colour. Because the
# badge sets its own background, it reads the same in dark and light themes.
# Project dir: where the Claude session started (workspace.project_dir), not
# the shell's current directory, which moves when Claude runs `cd`.
#
# Reads the Claude Code status JSON on stdin. Needs only POSIX sh + sed.

# macOS `hostname -s` is often just "Mac"; LocalHostName is the name you set.
if command -v scutil >/dev/null 2>&1; then
  host=$(scutil --get LocalHostName 2>/dev/null)
fi
[ -n "$host" ] || host=$(hostname -s 2>/dev/null || uname -n | cut -d. -f1)

# Background colours, all >= 4.5:1 contrast with white text.
#            blue        green      purple      orange     red        teal       pink
palette="11;92;173 26;127;55 102;57;186 154;74;0 207;34;46 14;116;144 168;42;112"

# Pin a colour per machine here if two hosts hash to the same one (1-7).
case "$host" in
  AirBook) n=1 ;;
  dev-vm-beelink) n=2 ;;  # hashes to 1, same blue as AirBook
  *) n=$(( $(printf %s "$host" | cksum | cut -d' ' -f1) % 7 + 1 )) ;;
esac
rgb=$(echo "$palette" | cut -d' ' -f"$n")

json=$(cat)
dir=$(printf %s "$json" | sed -n 's/.*"project_dir"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
[ -n "$dir" ] || dir=$(printf %s "$json" | sed -n 's/.*"cwd"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
[ -n "$dir" ] || dir=$PWD
case "$dir" in "$HOME"*) dir="~${dir#"$HOME"}" ;; esac

printf '\033[1;97;48;2;%sm %s \033[0m \033[1m%s\033[0m' "$rgb" "$host" "$dir"
