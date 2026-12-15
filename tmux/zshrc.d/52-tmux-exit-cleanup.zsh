# On `exit` in a session's last pane, detach the client instead of jumping to another session.
_tmux_exit_cleanup() {
  [[ -n ${TMUX:-} && -n ${TMUX_PANE:-} ]] || return
  local pid panes wins sess
  read -r pid panes wins sess < <(command tmux display-message -t "$TMUX_PANE" -p '#{pane_pid} #{window_panes} #{session_windows} #{session_id}' 2>/dev/null)
  [[ $$ == ${pid:-0} && $panes == 1 && $wins == 1 ]] || return
  command tmux set-option -t "$sess" detach-on-destroy on 2>/dev/null
}

autoload -Uz add-zsh-hook
add-zsh-hook zshexit _tmux_exit_cleanup
