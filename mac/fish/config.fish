# config.fish — macOS Fish shell configuration

## Setup

# PATH first: common.fish runs tools installed under these paths.
fish_add_path /opt/homebrew/bin
fish_add_path ~/.cargo/bin
fish_add_path ~/.rustup/toolchains/stable-aarch64-apple-darwin/bin

source ~/dotfiles/fish/common.fish

set -gx DEVELOPER_AI_TOOLKIT /Users/jschoeman/workspace/developer-ai-toolkit
# Machine-local secrets (tokens, API keys) go in ~/.config/fish/conf.d/secrets.fish — untracked, auto-sourced by Fish

## Aliases

#### Homebrew

alias brewbundle "brew bundle --file=~/dotfiles/mac/Brewfile"

#### Platform utilities

alias bell "afplay ~/dotfiles/media/bell.wav"
alias copy pbcopy
alias paste pbpaste
alias ccm "bat commit-msg.txt | pbcopy"

## Functions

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

mise activate fish | source
