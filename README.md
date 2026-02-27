# ML4W OS - Dotfiles for Hyprland

An Ansible-managed Hyprland setup based on ML4W dotfiles, with optional Nix/Home Manager integration and a personal dotfiles overlay.

<img width="2560" height="1440" alt="image" src="https://ml4w.com/os/dotfiles2110.jpg" />

## What This Repo Does

- Applies ML4W desktop dotfiles as the base layer.
- Installs Arch packages (including AUR packages via `paru`).
- Optionally installs and applies Nix + Home Manager.
- Applies personal non-desktop dotfiles from `git@github.com:usamaimdadsian/dotfiles.git` using `stow --adopt`.

## Quick Start (Ansible First)

1. Install prerequisites:
```sh
sudo pacman -S --needed ansible git make
```

2. Install Ansible collections:
```sh
make bootstrap
```

3. Review and edit configuration:
- `ansible/group_vars/all.yml`

4. Dry run:
```sh
make check
```

5. Apply:
```sh
make apply
```

## Key Configuration Variables

- `ml4w_enable_nix`
- `ml4w_enable_home_manager`
- `ml4w_enable_aur`
- `ml4w_personal_dotfiles_enabled`
- `ml4w_personal_dotfiles_repo`
- `ml4w_personal_dotfiles_stow_paths`
- `ml4w_desktop_protected_paths`

Protected ML4W desktop paths are not allowed in the personal overlay:

- `.config/hypr`
- `.config/waybar`
- `.config/wlogout`
- `.config/swaync`
- `.config/ml4w`
- `.config/waypaper`

Default personal overlay paths:

- `.bashrc`, `.zshrc`, `.tmux.conf`
- `.config/alacritty`, `.config/ghostty`, `.config/mpv`
- `.config/systemd`, `.config/nvim`

## Upstream ML4W

This repository started from ML4W dotfiles. Upstream project and documentation:
- https://ml4w.com/os/
- https://github.com/mylinuxforwork/dotfiles

## Special Thanks

I want to say thank you to all contributors of the ML4W OS and all other Developers who are creating awesome configurations for our favorite Tiling Window Manager Hyprland. Your support, the testing of every version and all your valuable Pull Requests with improvements and bug fixes have repeatedly improved the overall project and increased its relevance and quality.

Special Thanks do to...

https://github.com/Affanmm for the great and professional ML4W Logo Design and much more.
https://github.com/harilvfs for supporting me in creating the new Wiki https://ml4w.com/os/
https://github.com/dwilliam62 for all your support and testings since the start of the Project
and so many more...

## Inspirations

The following projects have inspired me:

- https://github.com/JaKooLit/Hyprland-Dots
- https://github.com/prasanthrangan/hyprdots
- https://github.com/sudo-harun/dotfiles
- https://github.com/dianaw353/hyprland-configuration-rootfs

and many more...
