# bash_aliases

Personal shell and tmux config.

## Files

- `.bash_aliases`: bash aliases.
- `.tmux.conf`: tmux settings and TPM plugins.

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
