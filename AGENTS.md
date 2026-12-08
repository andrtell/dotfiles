# AGENTS.md

Guidance for AI agents and humans working in this repository.

## Purpose

This repository holds personal dotfiles. [lnko](https://github.com/Owloops/lnko) is the
only installer: it symlinks files from this repo into `$HOME`. There is no install script,
no templating engine, and no copy step.

`README.md` is the concise user-facing overview; this document is the detailed reference.
Keep the README short and update it when commands or workflow change.

## Repository layout

Every top-level directory is an **lnko package**. A package mirrors the tree it should
create *inside the target directory* (normally `$HOME`). The default package list lives in
`.lnkorc`.

```
dotfiles/
├── bash/
│   ├── .bashrc             # → ~/.bashrc
│   ├── .bash_profile       # → ~/.bash_profile
│   └── .inputrc            # → ~/.inputrc
├── editorconfig/
│   └── .editorconfig       # → ~/.editorconfig
├── ghostty/
│   └── .config/
│       └── ghostty/        # → ~/.config/ghostty/ (config.ghostty)
├── kitty/
│   └── .config/
│       └── kitty/          # → ~/.config/kitty/
├── mpv/
│   └── .config/
│       └── mpv/            # → ~/.config/mpv/ (mpv.conf)
├── niri/
│   └── .config/
│       └── niri/           # → ~/.config/niri/ (includes cfg/*.kdl)
├── nvim/
│   └── .config/
│       └── nvim/           # → ~/.config/nvim/ (init.lua, lua/config/*.lua, lsp/*.lua)
├── bin/
│   └── .local/
│       └── bin/            # → ~/.local/bin/ (kitty-theme, tp-toggle, zap, pack, ...)
└── xdg/
    └── .config/
        └── user-dirs.dirs  # → ~/.config/user-dirs.dirs
```

`.gitignore`, `.editorconfig`, and `.lnkorc` at the repository root are not packages. The
root `.editorconfig` styles files in this repository; the `editorconfig` package is what
installs `~/.editorconfig` for other projects.

Rules:

- Store dotfiles under their real names, including the leading dot: `.bashrc`,
  `.config/`, `.inputrc`, etc.
- The leading dot is what lnko links into `$HOME`.
- Directories keep their dot too, e.g. `.config/niri` becomes `~/.config/niri`.
- This applies at every level: mirror the real tree exactly, e.g. `bin/.local/bin/foo`
  becomes `~/.local/bin/foo` (only the leading-dot entries are hidden).
- Keep the package name free of the prefix (e.g. `bash`, `kitty`, `niri`), so it can be used
  directly as the lnko argument.
- Host-specific or optional bundles get their own package (e.g. `work`, `linux`, `macos`);
  do not fork files that are otherwise shared.

## Scripts

Helper executables live in the `bin` package under `bin/.local/bin/`, which lnko links into
`~/.local/bin` (already on `PATH`). They must keep working when invoked through their
installed symlink; resolve the script path before deriving any repository-relative paths.

- `kitty-theme` picks a kitty theme.
- `tp-toggle` toggles the laptop touchpad via niri.

After adding or renaming a script, run `lnko link bin` so `~/.local/bin` points at the new
file.

## Installing / refreshing

Configuration lives in `.lnkorc` at the repository root. It sets `target = "~"`,
`no_folding = true`, and the default package list. Without `no_folding`, lnko may fold whole
directories and tools would write their runtime files into the repository.

Run lnko from the repository root:

```sh
lnko link                  # link every package listed in .lnkorc
lnko link <package>...     # link specific packages
lnko unlink <package>...   # remove symlinks
lnko status                # show what is linked
lnko clean                 # remove orphaned symlinks
lnko link --dry-run        # preview changes (also -n)
```

`lnko clean` removes symlinks whose targets no longer exist.

## Renaming or removing files

lnko does not automatically drop links for files that moved or disappeared. After renaming or
deleting files in a package:

1. Run `lnko link <package>` again to create the new links.
2. Run `lnko clean` to remove stale symlinks (or delete them under `$HOME` manually).
3. Run `lnko status` to confirm the package reports `ok`.

## Runtime and generated files

Never commit files that tools create at runtime. Known cases:

- `~/.config/kitty/themes.conf`, `~/.config/kitty/current-theme.conf`, and `*.bak` copies
  written by kitty's theme kitten and `kitty-theme`.
- `~/.config/nvim/nvim-pack-lock.json` is an intentional exception: `vim.pack` writes it,
  but it is tracked so plugin revisions are reproducible. It is linked, so writes go through
  the symlink into this repo.
- `~/.config/user-dirs.dirs` is another intentional exception: `xdg-user-dirs-update` writes
  it, but it is tracked so the `~/files/xdg` layout is reproducible. That tool rewrites the
  file by renaming over it, so a rewrite replaces the symlink with a regular file; merge it
  into the package, delete the copy, and run `lnko link xdg` again.
- Caches under `~/.cache/` and editor swap/backup files.

`no_folding = true` in `.lnkorc` keeps these next to the symlinks instead of inside the repo.

## Validation

Before committing, verify the affected package:

```sh
bash -n bin/.local/bin/*                              # shell syntax
niri validate --config niri/.config/niri/config.kdl   # niri config
lnko status                                           # expected status
```

Also confirm the installed files are symlinks into this repository, not copies.

## Git workflow

- Commit and push only when explicitly asked.
- Keep unrelated changes in separate commits (e.g. a new package vs. a config tweak).
- Use a short imperative summary line; one logical change per commit.

## Conventions for changes

- Adding a dotfile: create it under the owning package with its real name (leading dot
  included, e.g. `.config/foo`), never write directly into `$HOME`.
- Preserve executable bits and file modes; lnko symlinks the original file.
- lnko refuses to overwrite conflicting real files in the target. When replacing a file that
  already exists in `$HOME`, move it into the repo first, then run `lnko link <package>`.
  `lnko link --backup` moves conflicts aside instead.
- Do not commit symlinks that point outside the repository.
- Update this document when the layout or install workflow changes.
