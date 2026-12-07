# Dotfiles

Personal configuration files, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## GNU Stow

On Arch Linux:

```sh
sudo pacman -S stow
```

Example use:

```sh
# Example: create symlinks for files in the package bash

> stow --dotfiles --no-folding --target="$HOME" bash
```

## Scripts

This repo comes with a few utility scripts.

`dotctl` is a small wrapper around GNU Stow:

Examples:

```sh
# symlink dotctl and other scripts into ~/.local/bin

> ./scripts/dot-local/bin/dotctl link scripts

# example: link every package

> dotctl link-all

# example: remove a package's symlinks

> dotctl unlink bash

# example: list repo packages

> dotctl list
```

`kitty-theme` pick a kitty theme.

`touchpad-toggle` toggle the laptop touchpad via niri.

See [`AGENTS.md`](AGENTS.md) for detailed conventions.
