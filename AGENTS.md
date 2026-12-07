# AGENTS.md

Guidance for AI agents and humans working in this repository.

## Purpose

This repository holds personal dotfiles. [GNU Stow](https://www.gnu.org/software/stow/) is the
only installer: it symlinks files from this repo into `$HOME`. There is no install script,
no templating engine, and no copy step.

`README.md` is the concise user-facing overview; this document is the detailed reference.
Keep the README short and update it when commands or workflow change.

## Repository layout

Every top-level directory is a **Stow package**. A package mirrors the tree it should create
*inside the target directory* (normally `$HOME`):

```
dotfiles/
├── bash/
│   ├── dot-bashrc          # → ~/.bashrc
│   ├── dot-bash_profile    # → ~/.bash_profile
│   └── dot-inputrc         # → ~/.inputrc
├── editorconfig/
│   └── dot-editorconfig    # → ~/.editorconfig
├── kitty/
│   └── dot-config/
│       └── kitty/          # → ~/.config/kitty/
├── mpv/
│   └── dot-config/
│       └── mpv/            # → ~/.config/mpv/ (mpv.conf)
├── niri/
│   └── dot-config/
│       └── niri/           # → ~/.config/niri/ (includes cfg/*.kdl)
├── nvim/
│   └── dot-config/
│       └── nvim/           # → ~/.config/nvim/ (init.lua, lua/config/*.lua, lsp/*.lua)
├── scripts/
│   └── dot-local/
│       └── bin/            # → ~/.local/bin/ (dotctl, kitty-theme, touchpad-toggle)
└── xdg/
    └── dot-config/
        └── user-dirs.dirs  # → ~/.config/user-dirs.dirs
```

`.gitignore` and `.editorconfig` at the repository root are not packages. The root
`.editorconfig` styles files in this repository; the `editorconfig` package is what installs
`~/.editorconfig` for other projects.

Rules:

- Do **not** create a dotfile as `.foo` in this repo.
- Prefix it with `dot-` instead: `dot-bashrc`, `dot-config/`, `dot-inputrc`, etc.
- This prefix is translated to a leading `.` by Stow's `--dotfiles` option and is what makes
  the files visible in a normal `ls` (and editable in tools that hide dotfiles).
- Directories are also prefixed, e.g. `dot-config/niri` becomes `~/.config/niri`.
- The `dot-` prefix applies at every level, not just the top: `dot-local/dot-share/foo`
  becomes `~/.local/share/foo`.
- Keep the package name free of the prefix (e.g. `bash`, `kitty`, `niri`), so it can be used
  directly as the `stow` argument.
- Host-specific or optional bundles get their own package (e.g. `work`, `linux`, `macos`);
  do not fork files that are otherwise shared.

## Scripts

Repo-management executables live in the `scripts` package under `scripts/dot-local/bin/`,
which Stow links into `~/.local/bin` (already on `PATH`). They must keep working when invoked
through their installed symlink; resolve the script path before deriving the repository root
(as `dotctl` does).

`dotctl` wraps the Stow workflow:

```sh
dotctl link <package>      # symlink a package into $HOME
dotctl link-all            # symlink every package
dotctl unlink <package>    # remove a package's symlinks
dotctl list [package]...   # show packages and whether they are linked
```

`unlink` removes the symlinks, but with `--no-folding` Stow leaves the target directories
behind; remove any empty ones manually if you want a clean uninstall.

After adding or renaming a script, run `dotctl link scripts` so `~/.local/bin` points at the
new file.

## Installing / refreshing

Always pass both `--dotfiles` and `--no-folding`. Without `--dotfiles`, Stow would create
literal `dot-*` symlinks. Without `--no-folding`, Stow may fold whole directories and tools
would write their runtime files into the repository.

```sh
# from this repository
stow --dotfiles --no-folding --target="$HOME" <package>
stow --dotfiles --no-folding --target="$HOME" --restow <package>   # refresh after moving files
stow --dotfiles --no-folding --target="$HOME" --delete <package>   # remove symlinks
stow --dotfiles --no-folding --target="$HOME" --simulate <package> # dry run
```

Install everything at the top level with:

```sh
stow --dotfiles --no-folding --target="$HOME" */
```

(`*/` expands to package names only; `AGENTS.md` and `README.md` are skipped by the glob.
Verify with `--simulate` first if the repo has other top-level directories.)

`dotctl link-all` links the same package directories, without the glob.

## Renaming or removing files

Stow does not clean up after itself. After renaming or deleting files in a package:

1. Run `dotctl link <package>` again to create the new links.
2. Remove any dangling symlinks left in `$HOME` (Stow reports them as conflicts).
3. Run `dotctl list <package>` to confirm the package is still `installed`.

## Runtime and generated files

Never commit files that tools create at runtime. Known cases:

- `~/.config/kitty/themes.conf`, `~/.config/kitty/current-theme.conf`, and `*.bak` copies
  written by kitty's theme kitten and `kitty-theme`.
- `~/.config/nvim/nvim-pack-lock.json` is an intentional exception: `vim.pack` writes it,
  but it is tracked so plugin revisions are reproducible. It is Stowed, so writes go through
  the symlink into this repo.
- `~/.config/user-dirs.dirs` is another intentional exception: `xdg-user-dirs-update` writes
  it, but it is tracked so the `~/files/xdg` layout is reproducible. That tool rewrites the
  file by renaming over it, so a rewrite replaces the symlink with a regular file; merge it
  into the package, delete the copy, and run `dotctl link xdg` again.
- Caches under `~/.cache/` and editor swap/backup files.

`--no-folding` keeps these next to the symlinks instead of inside the repo.

## Validation

Before committing, verify the affected package:

```sh
bash -n scripts/dot-local/bin/*                        # shell syntax
niri validate --config niri/dot-config/niri/config.kdl # niri config
dotctl list <package>                                  # expected status
```

Also confirm the installed files are symlinks into this repository, not copies.

## Git workflow

- Commit and push only when explicitly asked.
- Keep unrelated changes in separate commits (e.g. a new package vs. a config tweak).
- Use a short imperative summary line; one logical change per commit.

## Conventions for changes

- Adding a dotfile: create it under the owning package with the `dot-` prefix, never write
  directly into `$HOME`.
- Preserve executable bits and file modes; Stow symlinks the original file.
- Stow refuses to overwrite existing real files in the target. When replacing a file that
  already exists in `$HOME`, move it into the repo first, then `--restow`. `--adopt` can move
  it automatically; review `git diff` afterwards.
- Do not commit symlinks that point outside the repository.
- Update this document when the layout or install workflow changes.
