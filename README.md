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

This repo comes with a few utilty scripts.

`dotctl` is a small wrapper around GNU Stow:

```sh   
# symlink dotctl and other scripts into ~/.local/bin

> ./scripts/dot-local/bin/dotctl link scripts

# example: list repo packages

> dotctl list
```

`install-jetbrains-mono` downloads the latest JetBrains Mono release and installs its TTFs
into `~/.local/share/fonts/jetbrains-mono`, then refreshes the font cache:

```sh
> install-jetbrains-mono
```

`kitty-theme` picks a color theme from kitty's built-in collection with fzf and applies it
to all running instances:

```sh
kitty-theme             # pick interactively
kitty-theme "One Dark"  # apply a theme by name
```

See [`AGENTS.md`](AGENTS.md) for detailed conventions.
