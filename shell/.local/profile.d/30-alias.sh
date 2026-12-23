# Emacs: connect to daemon, terminal mode, auto-start daemon if needed.
# Only when Emacs is actually installed, so `emacs` stays a clean "not found" otherwise.
if command -v emacsclient >/dev/null 2>&1; then
  alias emacs='emacsclient -nw -a ""'
  alias emacs-gui='emacsclient -c -a ""'
fi

# Tailscale CLI from the macOS app, on machines where the app's "Install CLI" wrapper
# (/usr/local/bin/tailscale) is missing.
_ts_app=/Applications/Tailscale.app/Contents/MacOS/Tailscale
if [ -x "$_ts_app" ] && ! command -v tailscale >/dev/null 2>&1; then
  alias tailscale="$_ts_app"
fi
unset _ts_app

# ytgrab takes URLs with ?&=; noglob is zsh-only (bash does not glob ?& in URLs anyway)
if [ -n "${ZSH_VERSION:-}" ]; then
  alias ytgrab='noglob ytgrab'
fi

# common ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
