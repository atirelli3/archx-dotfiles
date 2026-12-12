# One-word window title: `zsh` at every prompt, the program name while lazygit/btop run (they set none).
_tui_title_set() {
  local cmd=${3%% *}
  [[ $cmd == (lazygit|btop) ]] || return
  print -n "\e]0;${cmd}\a"
}

_tui_title_reset() { print -n "\e]0;zsh\a" }

autoload -Uz add-zsh-hook
add-zsh-hook preexec _tui_title_set
add-zsh-hook precmd _tui_title_reset
