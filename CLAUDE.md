# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal dotfiles for NixOS, Ubuntu, and macOS. All platforms should work equally well. NixOS is the declarative platform. `ubuntu/` and `mac/` hold bootstrap scripts for new machines. See `GLOSSARY.md` for terms.

## Quick Reference

**Rebuild NixOS after changes:**
```bash
nh os switch /home/john/dotfiles/nixos -- --impure
# or use the fish alias: nrs
```

**Never** run `nh os switch` or `nrs` directly. The user runs rebuilds in a separate terminal. When a rebuild is needed, prompt: "You may want to run `nrs` to apply these changes." Then wait for the user to report the outcome.

**Update flake dependencies:**
```bash
nix flake update
```

## Repository Structure

```
nixos/                  # NixOS configuration (declarative platform)
├── flake.nix          # Flake inputs & outputs
├── configuration.nix  # System-level config
└── home/              # Home-manager modules per program

hypr/                  # Hyprland window manager
├── hyprland.conf      # Keybindings, window rules, settings

waybar/                # Status bar (Catppuccin Frappe theme)
zellij/                # Terminal multiplexer

claude/                 # Claude Code global settings (symlinked to ~/.claude/)
scripts/               # Claude Code hooks & waybar integration
.claude/               # Session log, knowledge, settings

ubuntu/                # Ubuntu setup scripts (still useful for new machines)
mac/                   # macOS setup scripts (still useful for new machines)

gitconfig              # Git config (symlinked to ~/.gitconfig)
gitmessage             # Commit message template
```

## Key Configurations

| Tool | Config Location | Notes |
|------|-----------------|-------|
| NixOS system | `nixos/configuration.nix` | Packages, services, hardware |
| User packages | `nixos/home/home.nix` | Home-manager entry point |
| Fish shell | `nixos/home/fish.nix` | Aliases, functions, integrations |
| Helix editor | `nixos/home/helix.nix` | Primary editor, LSP config |
| Hyprland | `hypr/hyprland.conf` | Window manager keybindings |
| Waybar | `waybar/style.css` | Status bar styling |
| Git | `gitconfig` | Aliases, user info |

## Git Workflow

Commit only when the user prompts (e.g. `/commit`). Never commit unprompted.

Always use the `/commit` skill to create a commit.

Run `git push`, `checkout`, `merge` and `rebase` only when the user asks.

**Never:** Amend, reset or force-push without an explicit request.

## Conventions

**Theme:** Catppuccin Frappe across Waybar, Hyprlock, Zellij

**Primary tools:**
- Editor: Helix (`hx`)
- Shell: Fish (interactive), Bash (login)
- Terminal: Alacritty + Zellij
- Window manager: Hyprland

## Common Tasks

**Add a new package:** Edit `nixos/home/home.nix` or `nixos/configuration.nix`, then rebuild

**Add a Hyprland keybinding:** Edit `hypr/hyprland.conf`, reload Hyprland

**Modify shell aliases:** Edit `nixos/home/fish.nix`, then rebuild

**Track work:** Multica project `dotfiles` (`multica issue ...`).

## Agent skills

### Issue tracker

Issues live in Multica, project `dotfiles`. See `docs/agents/issue-tracker.md`.

### Triage labels

Default five-label vocabulary. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context. See `docs/agents/domain.md`.
