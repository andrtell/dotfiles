# dotfiles

Personal configuration files, installed with [GNU Stow](https://www.gnu.org/software/stow/).

Each top-level directory is a Stow package that mirrors a tree inside `$HOME`. Dotfiles are
stored with a `dot-` prefix instead of a literal `.`, which Stow's `--dotfiles` option
translates during installation (e.g. `bash/dot-bashrc` → `~/.bashrc`).

```
bash/
└── dot-bashrc            # → ~/.bashrc
scripts/
└── dot-local/bin/       # → ~/.local/bin/ (contains stowctl)
```

## Installing GNU Stow

On Arch Linux:

```sh
sudo pacman -S stow
```

## Usage

Requires GNU Stow. From the repository root:

```sh
# install one package
stow --dotfiles --no-folding --target="$HOME" bash

# preview, refresh, or remove
stow --dotfiles --no-folding --target="$HOME" --simulate --verbose bash
stow --dotfiles --no-folding --target="$HOME" --restow bash
stow --dotfiles --no-folding --target="$HOME" --delete bash
```

`--no-folding` keeps directories such as `~/.config/kitty` real, so runtime files created
by tools (theme includes, caches) don't end up inside the repository. `stowctl` always
passes it.

Or use `stowctl`, a small wrapper in this repo:

```sh
./scripts/dot-local/bin/stowctl link scripts   # installs stowctl into ~/.local/bin
stowctl link bash                              # symlink a package
stowctl simulate bash                          # show what link would do
stowctl status                                 # list packages and their status
```

`stowctl` uses `$HOME` as the target; set `STOW_TARGET` to override it.

### Fonts

`install-jetbrains-mono` downloads the latest JetBrains Mono release and installs its TTFs
into `~/.local/share/fonts/jetbrains-mono`, then refreshes the font cache:

```sh
install-jetbrains-mono
```

### Kitty theme

`kitty-theme` picks a color theme from kitty's built-in collection with fzf and applies it
to all running instances:

```sh
kitty-theme             # pick interactively
kitty-theme "One Dark"  # apply a theme by name
```

The chosen palette is copied to `current-theme.conf`, which `kitty.conf` includes through
`themes.conf`; the repository itself stays unchanged. The first interactive run downloads
kitty's theme collection if it isn't cached yet.

## Adding files

Create the file under the owning package with the `dot-` prefix, then re-stow:

```sh
mkdir -p git/dot-config/git
$EDITOR git/dot-config/git/config   # → ~/.config/git/config
stowctl link git                    # or: stow --dotfiles --no-folding -t ~ --restow git
```

Stow refuses to overwrite existing real files in `$HOME`; move an existing file into the
repo first (or use `--adopt` and review `git diff`).

See [`AGENTS.md`](AGENTS.md) for detailed conventions.
