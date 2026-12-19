# Dotfiles

Personal machine configuration, centred on NixOS, plus Claude Code configuration shared across machines.

## Platforms

**Platform**:
An operating system this repo configures: NixOS, Ubuntu, macOS. All platforms are meant to work equally well.
_Avoid_: Primary platform, legacy platform

**Declarative platform**:
A platform configured by Nix. NixOS today.

**Bootstrap script**:
A script in `ubuntu/` or `mac/` that sets up a new machine imperatively. Run once per machine.
_Avoid_: Installer, legacy script

## Config deployment

**Source**:
The config file inside this repo. All edits go here.
_Avoid_: Dotfile, original

**Deployed config**:
The symlink under `~` or `~/.config` that points back to a source.
_Avoid_: Dotfile, installed config

**Store link**:
A deployed config built by home-manager into the Nix store. Changes need `nrs`.

**Out-of-store link**:
A deployed config that points straight at the source via `mkOutOfStoreSymlink`. Changes apply immediately.
_Avoid_: Live link

## Skills

**Global skill**:
A skill in `claude/skills/`, linked to `~/.claude/skills`. Personal, and available in every repo.
_Avoid_: User skill, personal skill

**Project skill**:
A skill in a repo's `.claude/skills/`. Specific to that repo and travels with it.
_Avoid_: Local skill, repo skill

**Plugin skill**:
A skill shipped by an enabled plugin and namespaced by it, such as `mattpocock-skills:grilling`. Read-only here.
_Avoid_: Installed skill, external skill

**Promotion**:
Moving a project skill to global because it works in any repo without repo-specific context.
