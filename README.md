# bash_aliases

Personal shell, tmux, and Codex config.

## Files

- `.bash_aliases`: bash aliases.
- `.tmux.conf`: tmux settings and TPM plugins.
- `.codex/config.toml`: Codex terminal bell notifications.

## Install

Copy both files to your home directory:

```bash
cp .bash_aliases ~/.bash_aliases
cp .tmux.conf ~/.tmux.conf
```

Your `~/.bashrc` must source `~/.bash_aliases`.

## tmux plugins

`.tmux.conf` loads [TPM](https://github.com/tmux-plugins/tpm) from `~/.tmux/plugins/tpm`. On a new machine:

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Start tmux, then press `prefix` + `I` to install the plugins.

## Codex notifications

Merge the `[tui]` settings from `.codex/config.toml` into `~/.codex/config.toml`.
If `[tui]` already exists, update its settings instead of adding a second section.

Codex sends a terminal bell when a turn completes, approval is requested, or an
async question arrives, even when the terminal is focused. With tmux bell
monitoring enabled, the bell marks the window with `!`.
