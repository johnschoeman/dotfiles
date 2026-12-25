# flavors

## Purpose

Yazi flavors for each theme in `scripts/theme-select.sh`. Vendored copies. Yazi reads them through `~/.config/yazi/flavors`.

## Files

- `catppuccin-frappe.yazi`, `catppuccin-mocha.yazi`: [yazi-rs/flavors](https://github.com/yazi-rs/flavors)
- `gruvbox-dark.yazi`: [bennyyip/gruvbox-dark.yazi](https://github.com/bennyyip/gruvbox-dark.yazi)
- `nord.yazi`: [stepbrobd/nord.yazi](https://github.com/stepbrobd/nord.yazi)
- `rose-pine.yazi`: [Mintass/rose-pine.yazi](https://github.com/Mintass/rose-pine.yazi)
- `solarized.yazi`: [peterfication/solarized.yazi](https://github.com/peterfication/solarized.yazi)
- `tokyo-night.yazi`: [BennyOe/tokyo-night.yazi](https://github.com/BennyOe/tokyo-night.yazi)

## Intent

- `theme-select.sh` writes `yazi/theme.toml` (gitignored) with `[flavor]` set to the folder name without `.yazi`.
- Folder names equal the Zellij theme name, except `solarized`.

## Gotchas

- `solarized.yazi` is a dark flavor. The `solarized_light` theme maps to it until a light flavor exists.
- `nord.yazi` ships no `tmtheme.xml`. Code previews use the default syntax colors.

## Run

None.
