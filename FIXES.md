# Dotfiles audit — what must be done

Audit refreshed against the current repository state (after recent cleanup commits).
No code/config changes were made as part of this refresh.

## Status snapshot

- Working tree: clean at scan time (`main` ahead of `origin/main` by 5 commits).
- Fixed/resolved since previous audit:
  - env/history split fixed (`environment.d` no longer carries shell history/PROMPT_COMMAND).
  - `PROMPT_COMMAND` now preserves existing hooks and is appended after `starship init`.
  - `HISTCONTROL` is guarded against duplicate `erasedups`.
  - `gitconfig` fixed (`push.default=simple`, `credential.helper=libsecret`, `merge.tool=nvimdiff`).
  - `XDG_CONFIG_HOME` moved to `bash_profile`; editor/pager/merge exported in `bash_profile`.
  - starship now invoked via `starship` (not hardcoded miniforge path).
  - wiki submodule removed.
  - dead `common/prompts` source removed from `bashrc`; mamba init guarded with `[ -x "$MAMBA_EXE" ]`.

## 1. Shell startup (done)

- [x] Removed dead `~/.bashrc.d/common/prompts` source from `bashrc`.
- [x] Added `[ -x "$MAMBA_EXE" ]` guard around mamba init.

Notes (optional, not blocking): opencode PATH removal was intentional/needs confirmation only if
still used; `STARSHIP_CONFIG` could use `"$HOME"`; `bash_profile` PATH/MANPATH/INFOPATH prepends
are not idempotent; `tput init` can be noisy in non-tty contexts.

## 2. Environment placement / duplication (done)

- [x] `EDITOR`/`MANPAGER`/`MERGE` are defined only in `bash_profile` (removed from `environment.d`).
- [x] `STM32_PRG_PATH` kept in `environment.d` (session-wide), as chosen.
- Note: `PYGAME_HIDE_SUPPORT_PROMPT` / `PYTHONWARNINGS` remain in `environment.d` only (fine for
  systemd sessions; not guaranteed in bare shells).

## 3. Broken / stale installation docs and tooling (highest usability gap)

**`README.md`**
- References paths that don't exist: `fonts.conf`, `taskrc`, `themes` (real locations:
  `fontconfig/`, `task/taskrc`; no `themes` dir).
- `fonts` is symlinked twice.
- Omits many real configs: `nvim`, `tmux`, `starship.toml`, `foot`, `ghostty`, `kitty`,
  `wezterm`, `hypr`, `niri`, `river`, `sway`, `waybar`, `wlogout`, `wofi`, `fuzzel`,
  `swaylock`, `kanshi`, `qtile`, `lsd`, `aria2`, `condarc`, `digrc`, `dir_colors`,
  `environment.d`, `fontconfig`, `gnupg`, `herdr`, `ssh`, `w3m`, `youtube-dl`, etc.

**`Makefile`**
- Uses `${HOME}/dotfiles`, but README uses `~/git/dotfiles/accdias`.
- References top-level `vimrc`; actual file is `vim/vimrc`.
- Contains Cygwin-only links (currently commented) and no platform handling.
- Links `bashrc.d` to `~/bashrc.d`, but bashrc/README expect `~/.bashrc.d`.
- No install/uninstall/backup behavior.

**To do:** pick one source of truth (Makefile link map, `install.sh`, or GNU stow), cover every
config, add backup-before-link, and generate/update README from that map.

## 4. Alias/function cleanup (done)

- [x] `bashrc.d/common/aliases`: switched to `command -v` checks; consolidated `ls` preference
  (base `ls` -> `exa` -> `eza` -> `lsd`), kept `--hyperlink` on base `ls`; replaced deprecated
  `egrep`/`fgrep` with `grep -E`/`grep -F` usage.
- [x] `bashrc.d/linux/aliases`: removed unnecessary `sudo` from read-only DNF/RPM query commands;
  `dnfup`/`dnfug` no longer use `-y --refresh` auto-yes.
- [x] `rpmconf` now uses env frontend with `$MERGE` (`sudo env MERGE="${MERGE:-/usr/bin/nvim -d}" rpmconf -f env`).
- [x] `ether-wake` now uses `${WOL_IFACE:-enp1s0}` and accepts args via function.
- [x] `SSHPASS` is lazy-loaded inside `sshp()` (no shell-init secret lookup/export).
- [x] Replaced `[[ -n "$@" ]]` / unquoted arg patterns in touched helpers with `[[ $# -gt 0 ]]`
  / quoted args; fixed `sxc` alias (`$@` in alias) by converting to a function.

## 5. Git/config polish (small)

- `gitconfig` is mostly fixed now. Optional modern additions to consider: `[pull] rebase = true`
  (or keep explicit), `[fetch] prune = true`, and a `[diff] tool` / `[difftool]` matching
  `nvimdiff` if you use difftool.
- `credential.helper = libsecret` is portable; on this system it resolves to
  `/usr/libexec/git-core/git-credential-libsecret`.

## 6. Repo hygiene

- ~427 MB of fonts tracked in git (201 files, ~79 MiB packed). Biggest repo-cost issue.
  Options: Git LFS, separate repo, or installer script.
- `temp/` (empty) and `attic/` (44 KB, purpose unclear) are still in the repo; decide to
  document, keep, or remove.
- `zim/` exists but appears unused (starship is used). Confirm intent.
- `.gitignore` ignores `vim/backup`, `vim/swap`, `vim/undo` but those dirs don't exist in the
  repo (minor mismatch).
- `FIXES.md` is now tracked (good as an audit artifact) — keep it updated as items are resolved.

## 7. Small text/quality nits

- Typos/stale comments: "benifitial" (`bashrc:21`, `bash_profile:21`), "CDPATH is set.gg"
  (`bashrc:98`), "Are you we on a SSH session?" (`bash_profile:66`).
- `bashrc` only sources `/etc/bash_completion`; on some systems the path is
  `/usr/share/bash-completion/bash_completion` (guard both if you care about portability).

## Suggested order (from here)

1. Fix shell startup rough edges (remove dead `prompts` source; decide opencode PATH; add mamba
   `-x` guard only if safe).
2. Consolidate env var placement (EDITOR/MANPAGER/MERGE/STM32) to one clear source of truth.
3. Rebuild install tooling + README from a single link map.
4. Clean aliases/functions (ls policy, sudo/lazy-load/hardcoded interface/quoting).
5. Repo hygiene decisions (fonts strategy, temp/attic/zim, gitignore).