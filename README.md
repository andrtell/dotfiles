# Dotfiles

Personal configuration files, managed with [lnko](https://github.com/Owloops/lnko).

## lnko

lnko is a lightweight, Stow-like symlink manager. On Arch Linux, install the standalone
binary:

```sh
curl -fsSL https://raw.githubusercontent.com/Owloops/lnko/main/install.sh | bash
```

Alternatively, install it with LuaRocks:

```sh
luarocks --local install lnko
```

All settings live in [`.lnkorc`](.lnkorc): it targets `$HOME`, disables directory folding,
and lists the default packages. Run lnko from the repository root.

```sh
# link every package listed in .lnkorc
> lnko link

# link specific packages
> lnko link bash niri

# remove a package's symlinks
> lnko unlink bash

# show what is linked
> lnko status

# remove orphaned symlinks
> lnko clean
```

## Utility scripts

The `bin` package installs helper scripts into `~/.local/bin`:

- `kitty-theme` picks a kitty theme.
- `tp-toggle` toggles the laptop touchpad via niri.

See [`AGENTS.md`](AGENTS.md) for detailed conventions.
