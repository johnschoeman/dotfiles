# fish.nix

{ pkgs, ... }:
{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      source ~/dotfiles/fish/common.fish

      ## NixOS

      alias ninfo "nh os info"
      alias nrs "nh os switch /home/john/dotfiles/nixos"
      alias nclean "nh clean all --keep-since 14d"
      alias nhsearch "nh search"
      alias nupdate "nix flake update --flake ~/dotfiles/nixos"
      alias nupdated "stat -c '%y' ~/dotfiles/nixos/flake.lock"
      alias drun "rofi -show drun"

      ## Platform utilities

      alias bell "aplay ~/dotfiles/media/bell.wav"
      alias copy "wl-copy"
      alias paste "wl-paste"
      alias ccm "bat commit-msg.txt | wl-copy"
      alias rec "gif-record.sh"

      # Machine-local secrets (tokens, API keys) go in ~/.config/fish/conf.d/secrets.fish — untracked, auto-sourced by Fish
    '';
  };
}
