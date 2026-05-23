# config.nu
#
# Installed by:
# version = "0.109.1"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings,
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R
$env.config.show_banner = false
# Always show hidden files
alias ls = ls -a
alias azure = ssh azure-server

alias nano = nvim
alias ll  = ls -al
alias lz  = lazygit

alias l   = ls
alias la  = ls -a
alias ar  = arduino-cli
alias ard  = arduino-cli
alias shd = shutdown now
alias cls = clear
alias cl = clear

alias vim = hopr
alias v = nvim
alias leet = leetrs
alias lcode = leetrs
alias lc = leetrs




alias \   = cd ~
# zoxide (smart cd)
source ~/.config/nushell/zoxide.nu

# Directories
alias .. = cd ..
alias ... = cd ../..
alias .... = cd ../../..

# Tools
alias c = opencode
alias d = docker
alias r = rails

# Git
alias g = git
alias gcm = git commit -m
alias gcam = git commit -a -m
alias gcad = git commit -a --amend

def --env lc [] {
    cd /home/rishal/LeetCode
    clear
    leetrs
}

# Load zoxide
source ~/.config/nushell/zoxide.nu

# Smart cd replacement (Nu 0.109+ compatible)
def --env smart_cd [path?: string] {
    if $path == null {
        cd
    } else if ($path | path exists) {
        cd $path
    } else {
        z $path
    }
}

# Replace cd with smart version
alias cd = smart_cd

alias  rbt = reboot

$env.config = {
  edit_mode: vi
}

$env.PATH = ($env.PATH | append "/home/rishal/.cargo/bin")
alias gc = ghcli
alias cnu = config nu
alias cl = clear
alias azu = ssh azure-server
alias c. = code .
alias p = python
alias gs = git status
alias n = nvim .
