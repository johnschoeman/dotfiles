# config.fish — macOS Fish shell configuration

## Setup

function fish_greeting
end
fish_add_path /opt/homebrew/bin
fish_add_path ~/.cargo/bin
fish_add_path ~/.rustup/toolchains/stable-aarch64-apple-darwin/bin
fish_add_path ~/dotfiles/scripts
set -gx EDITOR hx
starship init fish | source
zoxide init fish | source
atuin init fish | source
direnv hook fish | source

set -gx DEVELOPER_AI_TOOLKIT /Users/jschoeman/workspace/developer-ai-toolkit
# Machine-local secrets (tokens, API keys) go in ~/.config/fish/conf.d/secrets.fish — untracked, auto-sourced by Fish

## Aliases

#### Helix

alias v hx
alias h hx

#### Homebrew

alias brewbundle "brew bundle --file=~/dotfiles/mac/Brewfile"

#### Utilities

alias ls "eza -la"
alias cat bat
alias cd z
alias find fd
alias bell "afplay ~/dotfiles/media/bell.wav"
alias copy pbcopy
alias paste pbpaste
alias ccm "bat commit-msg.txt | pbcopy"
alias neofetch fastfetch
alias open-deck "npx @marp-team/marp-cli --server ~/workspace/evolv-notes/_decks/ --preview"

## Functions

# g
#
# No arguments: `git status`
# With arguments: acts like `git`

function g
    if test (count $argv) -eq 0
        git status
    else
        git $argv
    end
end

complete -c g -w git

# cdr
#
# `cd` to the nearest ancestor directory containing `.git`.

function cdr
    set dir $PWD
    while test "$dir" != /
        if test -e "$dir/.git"
            builtin cd -- "$dir"
            return
        end
        set dir (path dirname $dir)
    end
    echo "cdr: not inside a git repo" >&2
    return 1
end

# y
#
# Launch yazi; `cd` to the last visited directory on exit.

function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"
    if read -z cwd < "$tmp"; and test -n "$cwd"; and test "$cwd" != "$PWD"
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

# pom
#
# No arguments: `timer 25m && bell`
# With arguments: `timer $argv && bell`

function pom
    if test (count $argv) -eq 0
        timer 25m && bell
    else
        timer $argv && bell
    end
end

mise activate fish | source
