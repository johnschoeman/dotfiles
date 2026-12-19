# Keep Homebrew on macOS, defer nix-darwin

macOS stays on Homebrew (`mac/Brewfile`, `mac/setup_mac.sh`). nix-darwin is not adopted. `setup_mac.sh` already symlinks the same source configs NixOS uses (helix, zellij, yazi, git, Claude), so nix-darwin would only replace the Brewfile and the duplicated fish and alacritty files. GUI apps would still need Homebrew casks.

## Revisit when

- Package lists drift enough to cause real friction.
- Mac machines are rebuilt often.

## Considered Options

- nix-darwin + home-manager: rejected. Added complexity, less mature than NixOS, little drift to remove.
