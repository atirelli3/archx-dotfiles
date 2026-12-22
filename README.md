# archx-dotfiles

Selectable app-level dotfiles for [archx](https://github.com/atirelli3/archx), a
security-hardened Arch Linux installer. Vendored by pinned commit + sha256 into
archx's offline ISO closure (`tools/vendor/dotfiles.txt`), installed as an
opt-in subset via the installer's `--dotfiles-apps <comma-list>` flag or the
TUI wizard's checkbox selector.

Each top-level directory is one selectable unit — selecting it installs the
unit's package(s) *and* deploys its config together:

| Unit | Contents |
|---|---|
| `ghostty/` | Terminal emulator config + cursor shader |
| `zsh/` | zsh + starship prompt + its environment.d snippet |
| `tuios/` | tuios config/theme, its status-bar helper scripts, and its zsh integration snippets (only active if `zsh` is also selected) |
| `nvim/` | LazyVim extras manifest, options, plugin specs, the vellum-chrome wrapper |
| `tui_utils/` | fastfetch, btop and superfile configs (the rest of the tui_utils package bundle — eza, bat, lazygit, k9s, etc. — ship with no config of their own) |
| `vesktop/` | Vesktop (Discord client) settings |
| `obsidian/` | Vault scaffold content, community/core plugin lists, appearance, and its theme-sync systemd user units |
| `kon/` | Pi coding agent setup with its own `kon` command. Not an installer unit yet: run `kon/setup.sh`, which needs network access (see [kon/README.md](kon/README.md)) |

Desktop-wide plumbing that every archx install needs regardless of these
choices (gtk, qt6ct, fontconfig, environment.d's other files, systemd, noctalia,
searxng, paru, git, the cheatsheet generator) stays in archx's own tree and is
never part of this repo.

Source of truth for archx's installer/phase wiring: `tools/lib/stage5.sh` and
`tools/lib/stage6.sh` in the archx repo.
