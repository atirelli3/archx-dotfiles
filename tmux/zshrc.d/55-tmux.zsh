# ── tmux on-demand pane splits ────────────────────────────
_txsplit() {  # _txsplit <split-flag> <layout> [N] — shared body; name for messages via funcstack
  local flag=$1 layout=$2 n=${3:-2} me=${funcstack[2]:-txsplit} cur
  [[ -z "$TMUX" ]] && { echo "$me: not inside a tmux session" >&2; return 1; }
  (( n >= 1 )) 2>/dev/null || { echo "$me: N must be a positive integer" >&2; return 1; }
  cur=$(tmux display-message -p '#{window_panes}')
  while (( cur < n )); do
    tmux split-window "$flag" -c '#{pane_current_path}' || break
    cur=$(tmux display-message -p '#{window_panes}')
  done
  tmux select-layout "$layout" >/dev/null
  tmux select-pane -t :.1
}
txv() { _txsplit -h even-horizontal "$@"; }
txh() { _txsplit -v even-vertical   "$@"; }

# ── tsn [<target>] [<label>] — rename a session; no label = back to its spawn name (@idx)
tsn() {
  (( $# <= 2 )) || { echo 'usage: tsn [<target>] [<label>]' >&2; return 1; }
  local -a t=(); (( $# == 2 )) && { t=(-t "$1"); shift; }
  local new=${1:-$(tmux show-options -v "${t[@]}" -- @idx 2>/dev/null)}
  [[ -n $new ]] || { echo 'tsn: no @idx stashed — was the session auto-spawned?' >&2; return 1; }
  tmux rename-session "${t[@]}" -- "$new"
}

# ── tsw <name|prefix|glob> — switch to (or attach) a session, tmux's own target matching
tsw() {
  local c=attach-session; [[ -n $TMUX ]] && c=switch-client
  tmux $c -t "${1:?usage: tsw <name|prefix|glob>}"
}
