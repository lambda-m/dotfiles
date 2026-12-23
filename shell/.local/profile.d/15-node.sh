# Node in userland via fnm. Nothing here needs root, and the distro's own
# /usr/bin/node is left alone for system packages that expect it.
#
# fnm keeps each version under $FNM_DIR/node-versions. "aliases/default" is a
# stable symlink to whatever `fnm default <version>` last selected, so this one
# PATH entry keeps working across `fnm install` / `fnm default` with no edit here.
#
# Order matters: this runs after 00-path.sh, so the fnm bin lands ahead of
# ~/.local/bin and node/npm/npx resolve to the fnm version. Global npm packages
# install into ~/.local (prefix is set in ~/.npmrc) and are found via
# ~/.local/bin, so the two directories never shadow one another.
command -v path_prepend >/dev/null 2>&1 || return 0

FNM_DIR="${FNM_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/fnm}"
export FNM_DIR

path_prepend "$FNM_DIR/aliases/default/bin"
export PATH
