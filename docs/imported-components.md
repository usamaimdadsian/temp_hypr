# Imported Components

This repository includes non-desktop setup intent originally migrated from `arch_auto_setup`, adapted for ML4W.

## Dotfiles Integration

- Base layer: ML4W dotfiles from this repository.
- Overlay layer: personal dotfiles from `~/.dotfiles` (cloned from `git@github.com:usamaimdadsian/dotfiles.git`).
- Overlay is applied with `stow --adopt` on a curated path list.

## Protected Desktop Paths

Personal overlay is blocked for:

- `.config/hypr`
- `.config/waybar`
- `.config/wlogout`
- `.config/swaync`
- `.config/ml4w`
- `.config/waypaper`

## Excluded KDE Paths

Not imported into Hyprland setup:

- `.config/konsave`

## Tunables

Adjust variables in `ansible/group_vars/all.yml`:

- `ml4w_personal_dotfiles_enabled`
- `ml4w_personal_dotfiles_repo`
- `ml4w_personal_dotfiles_branch`
- `ml4w_personal_dotfiles_stow_paths`
- `ml4w_desktop_protected_paths`
