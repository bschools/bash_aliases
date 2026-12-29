# system
alias ..='cd ..'
alias lsa='ls -a'

# git
alias ga.='git add . && git status'
alias ga='git add'
alias gammend='git commit --amend'
alias gbr='git branch'
alias gcm='git commit -m'
alias gco='git checkout'
alias gl='git log'
alias glg='git log --oneline --graph --all --decorate'
alias gp='git push'
alias gs='git status'
alias gst='git status'
alias gstash='git stash -u && git status'
alias gstashpop='git stash pop && git status'
alias gstashdrop!='git stash -u && git stash drop && git status'
alias gundo='git reset HEAD~1 --mixed'
alias gll='git log'

# bash
alias bashapply='source ~/.bashrc'

# yarn
alias ya='yarn add'

# Prefer LAN at home, fall back to Tailscale when away

mosh_auto() {
  local user="$1" lan="$2" tail="$3"

  if ssh -q -o BatchMode=yes -o ConnectTimeout=1 \
    -o HostKeyAlias="$tail" -o StrictHostKeyChecking=yes \
    "$user@$lan" true; then
    mosh --ssh="ssh -o HostKeyAlias=$tail" "$user@$lan"
  else
    mosh "$user@$tail"
  fi
}

alias tailscale-desktop='mosh_auto benmar 192.168.50.86 100.109.174.26'
alias tailscale-xps-13-server='mosh_auto bschools 192.168.50.84 100.121.6.48'
alias tailscale-rtx-3070='mosh benmar@100.125.206.71'
