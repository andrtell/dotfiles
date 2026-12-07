# AGENTS.md

Guidance for AI agents and humans working in this repository.

## Purpose

This repository holds personal dotfiles. [GNU Stow](https://www.gnu.org/software/stow/) is the
only installer: it symlinks files from this repo into `$HOME`. There is no install script,
no templating engine, and no copy step.

## Repository layout

Every top-level directory is a **Stow package**. A package mirrors the tree it should create
*inside the target directory* (normally `$HOME`):

```
dotfiles/
├── nvim/                  # package name: "nvim"
│   └── dot-config/
│       └── nvim/          # → ~/.config/nvim
├── shell/
│   └── dot-zshrc          # → ~/.zshrc
└── git/
    └── dot-config/
        └── git/
            └── config     # → ~/.config/git/config
```

Rules:

- Do **not** create a dotfile as `.foo` in this repo.
- Prefix it with `dot-` instead: `dot-zshrc`, `dot-config/`, `dot-gitconfig`, etc.
- This prefix is translated to a leading `.` by Stow's `--dotfiles` option and is what makes
  the files visible in a normal `ls` (and editable in tools that hide dotfiles).
- Directories are also prefixed, e.g. `dot-config/nvim` becomes `~/.config/nvim`.
- The `dot-` prefix applies at every level, not just the top: `dot-local/dot-share/foo`
  becomes `~/.local/share/foo`.
- Keep the package name free of the prefix (e.g. `nvim`, `shell`, `git`), so it can be used
  directly as the `stow` argument.
- Host-specific or optional bundles get their own package (e.g. `work`, `linux`, `macos`);
  do not fork files that are otherwise shared.

## Scripts

Repo-management executables live in the `scripts` package under `scripts/dot-local/bin/`,
which Stow links into `~/.local/bin` (already on `PATH`). `stowctl` lives there too, so it
must keep working when invoked through its installed symlink.

## Installing / refreshing

Always pass `--dotfiles`; without it Stow would create literal `dot-*` symlinks.

```sh
# from this repository
stow --dotfiles --target="$HOME" <package>
stow --dotfiles --target="$HOME" --restow <package>   # refresh after moving files
stow --dotfiles --target="$HOME" --delete <package>   # remove symlinks
stow --dotfiles --target="$HOME" --simulate <package> # dry run
```

Install everything at the top level with:

```sh
stow --dotfiles --target="$HOME" */
```

(`*/` expands to package names only; verify with `--simulate` first if the repo has other
top-level directories, and skip non-packages such as `AGENTS.md` — the glob handles that.)

## Conventions for changes

- Adding a dotfile: create it under the owning package with the `dot-` prefix, never write
  directly into `$HOME`.
- Preserve executable bits and file modes; Stow symlinks the original file.
- Do not commit generated files, caches, secrets, or machine-specific state. Use ignored,
  local-only files or a separate private package for anything sensitive.
- Stow refuses to overwrite existing real files in the target. When replacing a file that
  already exists in `$HOME`, move it into the repo first, then `--restow`.
- Do not commit symlinks that point outside the repository.
- Stow with `--no-folding` (as `stowctl` does) so directories are created for real; tools
  that write runtime files under config directories must not write into the repository.
- Update this document when the layout or install workflow changes.
