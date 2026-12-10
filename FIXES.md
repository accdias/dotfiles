# Dotfiles audit — what must be done

Audit of this repository, ordered roughly by impact. No files were changed as part of the
audit itself; this document is the output.

## 1. Broken / stale installation docs and tooling (highest impact)

**`README.md`**

- References three paths that don't exist: `fonts.conf`, `taskrc`, `themes` (real locations:
  `fontconfig/`, `task/taskrc`, and no themes dir at all).
- `fonts` is symlinked twice (lines 15 and 22).
- ~30 configs in the repo are never mentioned: `nvim`, `tmux`, `starship.toml`, `foot`,
  `ghostty`, `kitty`, `wezterm`, `hypr`, `niri`, `river`, `sway`, `waybar`, `wlogout`,
  `wofi`, `fuzzel`, `swaylock`, `kanshi`, `qtile`, `lsd`, `aria2`, `condarc`, `digrc`,
  `dir_colors`, `environment.d`, `fontconfig`, `gnupg`, `herdr`, `ssh`, `w3m`,
  `youtube-dl`, `gitconfig`, `minttyrc`, `xsession`, `Xresources`… A fresh clone following
  the README gets maybe a third of the setup.

**`Makefile`**

- Points at `${HOME}/dotfiles`, but the README says the clone lives at `~/git/dotfiles/accdias`.
  The two disagree.
- References a top-level `vimrc`; it's actually `vim/vimrc`.
- Hardcodes Cygwin paths (`/cygdrive/c/Users/accdias/...`) with no platform guard — running
  `make symlinks` on Linux would create broken links.
- `bashrc.d` is linked to `~/bashrc.d` in the Makefile but `~/.bashrc.d` in the README; the
  bashrc sources `~/.bashrc.d/...`, so the Makefile target is wrong.
- No `install`, `uninstall`, or backup logic — existing files get clobbered or silently skipped.

**To do:** pick one source of truth (a Makefile with a link map, an `install.sh`, or stow),
make it cover every config in the repo, add backup-before-link, and regenerate the README
from the same map.

## 2. Hardcoded absolute paths in `bashrc`

- `source <(/home/accdias/miniforge3/bin/starship init bash ...)` — inside a block that already
  guards on `command -v starship`, but then calls the hardcoded path anyway. On this machine
  `starship` is actually at `/home/accdias/.local/bin/starship`, not miniforge, so the guard
  and the invocation disagree.
- `export PATH=/home/accdias/.opencode/bin:$PATH` (the uncommitted change) — should be
  `$HOME/.opencode/bin`, and the `export PATH=` form prepends unconditionally on every shell,
  causing duplicates across nested shells. Guard with a `case ":$PATH:"` check or move it to
  `bash_profile`.
- `MAMBA_EXE` is hardcoded to the same miniforge path (that block is machine-generated, but it
  makes the file non-portable).

## 3. Prompt/history conflict

- `export PROMPT_COMMAND="history -a"` (bashrc line 86) is set *before* starship init.
  Starship's bash init sets its own `PROMPT_COMMAND`, so one of two things happens: starship
  overwrites yours and history stops auto-appending, or (newer starship) it wraps it and the
  command runs twice. Needs an explicit, deliberate integration.

## 4. Repo hygiene

- **427 MB of TTF/OTF fonts tracked in git** (201 files, 79 MB packed). This is by far the
  biggest repo cost. Candidates: Git LFS, a separate fonts repo, or a font installer script.
- Two empty tracked directories: `temp/` and `wiki/` (the wiki is an uninitialized submodule —
  `git submodule status` shows `-40396a9`, i.e. never `git submodule update --init`'d; the
  README doesn't mention submodules at all).
- `.gitignore` ignores `vim/backup`, `vim/swap`, `vim/undo` — none of which exist; meanwhile
  vim's runtime dirs may be created at `~/.vim/...` only after first run. Minor, but the ignore
  rules and reality don't line up.
- `attic/` (44 KB) is unclear — dead files? Worth a decision: document or remove.
- `zim/` config exists but nothing sources zim; starship is used instead. Likely dead.

## 5. Config correctness issues

- `gitconfig`: `credential.helper = /usr/lib/git-core/git-credential-libsecret` — that file
  **does not exist** on this system (checked both `/usr/lib` and `/usr/lib64`). The credential
  helper is silently broken.
- `gitconfig`: `push.default = matching` is the legacy default and a common source of accidental
  pushes of stale local branches; `simple`/`current` is the modern recommendation.
- `bashrc.d/common/aliases`: the `ls` alias is set up to 4 different ways (`ls`, `exa`, `eza`,
  `lsd`) with the last one winning. `eza` and `lsd` are both installed here, so `lsd` wins — but
  each `if` block runs a `-r` test on a hardcoded `/usr/bin/...` path, so behavior depends on
  install location, not on preference. Also `ls --hyperlink` (in the base alias) requires
  coreutils >= 9.1.
- `lsd/config.yaml` lives at `lsd/config.yaml` in the repo; lsd expects it at
  `~/.config/lsd/config.yaml` — fine if symlinked, but it's another config the README never
  mentions.
- `environment.d/99-custom.conf` sets `KITTY_INSTALLATION_DIR=/usr/lib64/kitty` (Fedora path) —
  worth noting for portability, and it duplicates `PYTHONWARNINGS` /
  `PYGAME_HIDE_SUPPORT_PROMPT` that are also exported in `bashrc`/`bash_profile`. Pick one
  place.

## 6. Small stuff

- Typos in comments: "Accelleration" (bashrc:98), "benifitial" (bashrc:21, bash_profile:21),
  "CDPATH is set.gg" (bashrc:103), "Are you we on a SSH session?" (bash_profile:66).
- `bashrc` sources `~/.bashrc.d/common/prompts`, but there is no `common/prompts` file — the
  guard makes it a no-op, so it's dead code.
- `xsession`, `herdr/config.toml`, `etc/`, `attic/` — same category as section 1: in the repo,
  not in any install doc.

## Suggested order

1. Section 1 — install tooling + README (everything else is invisible without this)
2. Sections 2 + 3 — bashrc portability and prompt/history fix
3. Section 4 — decide on fonts (biggest repo win) and the zim/attic/temp cleanup
4. Section 5 — the broken git credential helper and the `ls` alias precedence
