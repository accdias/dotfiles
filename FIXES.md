# Dotfiles audit — what must be done

Audit refreshed against the current repository state. No code/config changes were made as
part of this update; this document was updated to reflect what is now fixed and what remains.

## Status snapshot

- Recent commits addressed the old env/history split: env vars moved to `environment.d`,
  history moved back to `bashrc`, duplicate `PYGAME_HIDE_SUPPORT_PROMPT` removed from
  `bash_profile`, and `PROMPT_COMMAND` is now composed after starship init (`efda1ae`).
- There are currently uncommitted local changes in: `bash_profile`, `bashrc`,
  `environment.d/99-custom.conf` (review these before committing).
- `FIXES.md` is untracked.

## Fixed (no longer the main issue)

- **Old section 1 (env/history split):** fixed. `environment.d/99-custom.conf` now holds
  session env vars; interactive history settings (`HISTCONTROL`/`HISTIGNORE`/`HISTSIZE`,
  `shopt -s histappend`) are back in `bashrc`.
- **Old section 3 (prompt/history conflict):** fixed. `history -a` is appended to
  `PROMPT_COMMAND` after `starship init`, with a guard against duplicates.

## 1. Hardcoded / mismatched paths in `bashrc` (still open)

- `bashrc` guards starship with `command -v starship`, but then runs
  `$HOME/miniforge3/bin/starship ...` (hardcoded). On this machine `starship` resolves to
  `/home/accdias/miniforge3/condabin/starship` (symlink to `../bin/starship`) — the hardcoded
  path happens to exist, but the guard and invocation still disagree and are non-portable.
  Use the resolved command (`starship` / `command -v`) consistently.
- The mamba block is still machine-specific (`$HOME/miniforge3/...`). It is marked as managed
  by `mamba shell init`, so manual edits may be overwritten; if you keep it, at least guard on
  `[ -x "$MAMBA_EXE" ]` before evaluating the hook.
- `export PATH=/home/accdias/.opencode/bin:$PATH` was removed from `bashrc`. Confirm this is
  intentional; if opencode is still used, add an idempotent `$HOME`-based PATH entry in the
  right place (`bash_profile` or guarded in `bashrc`).

## 2. `environment.d` semantics / placement issues (new)

`environment.d` is read by the systemd user environment generator, not by interactive bash.
That is fine for real session env vars, but a couple of current entries are misplaced/risky:

- `XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-${HOME}/.config}"` is set in `environment.d` but
  `bash_profile` no longer exports it. Per `environment.d(5)`, variables set in `environment.d`
  (including `XDG_CONFIG_HOME` itself) are not available when the generator determines which
  config directory to read — a bootstrapping footgun. Prefer setting `XDG_CONFIG_HOME` in the
  login/PAM environment (`bash_profile`/profile) instead of (or in addition to) `environment.d`.
- `STM32_PRG_PATH="$HOME/Apps/STM32Cube/bin"` is session-only via systemd now; interactive
  non-systemd shells won't see it unless the session manager imported it. Decide deliberately:
  session-wide (`environment.d`) vs shell-only (`bashrc`/`bash_profile`). If it must be
  available in plain shells, source/export it in shell config too.
- `EDITOR`/`MANPAGER`/`MERGE` in `environment.d` is reasonable for GUI-launched apps, but note
  they won't be present in a shell that bypasses the systemd user environment. If shell
  behavior matters, also set them in `bashrc`/`bash_profile` (single source of truth).

## 3. Broken / stale installation docs and tooling (still highest usability gap)

**`README.md`**

- References paths that don't exist: `fonts.conf`, `taskrc`, `themes` (real locations:
  `fontconfig/`, `task/taskrc`; no `themes` dir).
- `fonts` is symlinked twice.
- Many configs in the repo are not mentioned: `nvim`, `tmux`, `starship.toml`, `foot`,
  `ghostty`, `kitty`, `wezterm`, `hypr`, `niri`, `river`, `sway`, `waybar`, `wlogout`,
  `wofi`, `fuzzel`, `swaylock`, `kanshi`, `qtile`, `lsd`, `aria2`, `condarc`, `digrc`,
  `dir_colors`, `environment.d`, `fontconfig`, `gnupg`, `herdr`, `ssh`, `w3m`,
  `youtube-dl`, etc.

**`Makefile`**

- Points at `${HOME}/dotfiles`, but README uses `~/git/dotfiles/accdias`.
- References top-level `vimrc`; actual file is `vim/vimrc`.
- Hardcodes Cygwin `/cygdrive/...` links with no platform guard.
- Links `bashrc.d` to `~/bashrc.d`, but bashrc/README expect `~/.bashrc.d`.
- No install/uninstall/backup behavior.

**To do:** pick one source of truth (Makefile link map, `install.sh`, or GNU stow), cover
every config, add backup-before-link, and generate/update README from that map.

## 4. Shell config dead/rough edges

- `bashrc` sources `~/.bashrc.d/common/prompts` but `bashrc.d/common/prompts` does not exist
  (dead no-op guard).
- `bash_profile` still contains stale Cygwin-era boilerplate/comments and a commented SSH/screen
  block; minor, but noisy.
- `bashrc`/`bash_profile` still contain typos: "benifitial" (bashrc:21, bash_profile:21),
  "CDPATH is set.gg" (bashrc:98), "Are you we on a SSH session?" (bash_profile:66). `bashrc`
  also has "Accelleration" in older comments (verify current line).
- `HISTCONTROL`/`HISTSIZE`/`HISTIGNORE`/`PROMPT_COMMAND` are set but not exported. Bash doesn't
  require export for these; this is functional, just inconsistent with older style.

## 5. `bashrc.d` alias/function issues

- `bashrc.d/common/aliases`: `ls` is redefined multiple times (`ls` -> `exa` -> `eza` -> `lsd`).
  On this machine both `eza` and `lsd` exist, so `lsd` wins. The checks use hardcoded
  `/usr/bin/...` paths, so preference depends on install path, not intent. Pick one policy.
- `dnf*` helpers in `bashrc.d/linux/aliases`: read-only operations (`search`, `info`,
  `provides`/`repoquery`) run with `sudo` unnecessarily; `dnfup`/`dnfug` use `-y` (auto-yes)
  which is a deliberate risk decision.
- `rpmconf` alias hardcodes `-fvimdiff` while the rest of the config uses `nvim`/`MERGE`.
- `ether-wake` alias hardcodes `-i enp1s0`.
- `SSHPASS` is fetched via `secret-tool` at shell init time (blocks/fails noisily outside a
  keyring session). Lazy-load it inside the command/alias that needs it.
- `wallpaper()` / URL/helper functions in common files should be sanity-checked for quoting.

## 6. Git config correctness

- `gitconfig` `credential.helper = /usr/lib/git-core/git-credential-libsecret` — path does not
  exist on this system (checked `/usr/lib` and `/usr/lib64`). Credential helper is silently
  broken. Use `git-credential-libsecret` on `$PATH` or the correct distro path.
- `push.default = matching` is legacy and can push unexpected branches; prefer `simple` (or
  `current`).
- `merge.tool = vimdiff` is inconsistent with `EDITOR=/usr/bin/nvim` and `MERGE=/usr/bin/nvim -d`.

## 7. Repo hygiene

- ~427 MB of fonts are tracked in git (201 files, ~79 MiB packed). Biggest repo-cost issue.
  Options: Git LFS, separate repo, or an installer script.
- `wiki/` is an uninitialized submodule (`git submodule status` shows `-40396a9`); not
  documented in README.
- `temp/` is empty tracked noise.
- `attic/` is undocumented (decide: keep/document or remove).
- `.gitignore` ignores `vim/backup`, `vim/swap`, `vim/undo` but those dirs don't exist.
- `zim/` appears unused (starship is used).

## Suggested order (from here)

1. Resolve `bashrc` path/idempotency issues (starship path mismatch, mamba guard, opencode PATH
   decision) — small, contained.
2. Decide `XDG_CONFIG_HOME` / `STM32_PRG_PATH` / editor-var placement (`environment.d` vs shell
   startup) and make it consistent.
3. Fix `gitconfig` credential helper + `push.default` + merge tool consistency.
4. Rebuild install tooling + README from a single link map.
5. Clean up aliases/functions (ls policy, sudo on read-only dnf, secret-tool lazy load).
6. Tackle repo hygiene (fonts strategy, wiki submodule, temp/attic/zim decisions).
