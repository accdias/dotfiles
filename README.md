## My dotfiles collection

This is my dotfiles collection, a set of configuration files I use to customize tools on a daily basis.

### License

These files are licensed under [Artistic License 2.0](LICENSE.txt).

### Usage

Clone the repository:

```sh
mkdir -p ~/git
git clone https://github.com/accdias/dotfiles ~/git/dotfiles/accdias
cd ~/git/dotfiles/accdias
```

Install symlinks with:

```sh
make install
```

Or create them manually (adjust paths if you cloned somewhere else). Existing files are not backed up.

```sh
# Shell
ln -sfn "$PWD/bash_profile" ~/.bash_profile
ln -sfn "$PWD/bash_logout" ~/.bash_logout
ln -sfn "$PWD/bashrc" ~/.bashrc
ln -sfn "$PWD/bashrc.d" ~/.bashrc.d
ln -sfn "$PWD/inputrc" ~/.inputrc
ln -sfn "$PWD/dir_colors" ~/.dir_colors
ln -sfn "$PWD/screenrc" ~/.screenrc

# Git
ln -sfn "$PWD/gitconfig" ~/.gitconfig
mkdir -p ~/.config/git
ln -sfn "$PWD/git/ignore" ~/.config/git/ignore

# Editors / terminal tools
mkdir -p ~/.config
ln -sfn "$PWD/vim" ~/.vim
ln -sfn "$PWD/nvim" ~/.config/nvim
ln -sfn "$PWD/tmux" ~/.config/tmux
ln -sfn "$PWD/starship.toml" ~/.config/starship.toml
ln -sfn "$PWD/lsd" ~/.config/lsd

# Desktop / apps (XDG config)
ln -sfn "$PWD/environment.d" ~/.config/environment.d
ln -sfn "$PWD/fontconfig" ~/.config/fontconfig
ln -sfn "$PWD/foot" ~/.config/foot
ln -sfn "$PWD/ghostty" ~/.config/ghostty
ln -sfn "$PWD/kitty" ~/.config/kitty
ln -sfn "$PWD/wezterm" ~/.config/wezterm
ln -sfn "$PWD/fuzzel" ~/.config/fuzzel
ln -sfn "$PWD/waybar" ~/.config/waybar
ln -sfn "$PWD/wlogout" ~/.config/wlogout
ln -sfn "$PWD/wofi" ~/.config/wofi
ln -sfn "$PWD/swaylock" ~/.config/swaylock
ln -sfn "$PWD/kanshi" ~/.config/kanshi
ln -sfn "$PWD/swappy" ~/.config/swappy
ln -sfn "$PWD/matplotlib" ~/.config/matplotlib
ln -sfn "$PWD/herdr" ~/.config/herdr

# Window managers / compositors
ln -sfn "$PWD/sway" ~/.config/sway
ln -sfn "$PWD/hypr" ~/.config/hypr
ln -sfn "$PWD/niri" ~/.config/niri
ln -sfn "$PWD/river" ~/.config/river
ln -sfn "$PWD/qtile" ~/.config/qtile

# X11 / misc
ln -sfn "$PWD/Xresources" ~/.Xresources
ln -sfn "$PWD/XCompose" ~/.XCompose
ln -sfn "$PWD/xsession" ~/.xsession
ln -sfn "$PWD/minttyrc" ~/.minttyrc

# App configs
mkdir -p ~/.config/aria2 ~/.elinks ~/.config/youtube-dl
ln -sfn "$PWD/aria2/aria2.conf" ~/.config/aria2/aria2.conf
ln -sfn "$PWD/elinks/elinks.conf" ~/.elinks/elinks.conf
ln -sfn "$PWD/w3m" ~/.w3m
ln -sfn "$PWD/youtube-dl/config" ~/.config/youtube-dl/config
ln -sfn "$PWD/dosbox" ~/.config/dosbox
ln -sfn "$PWD/task/taskrc" ~/.taskrc
ln -sfn "$PWD/condarc" ~/.condarc
ln -sfn "$PWD/digrc" ~/.digrc
ln -sfn "$PWD/ansible.cfg" ~/.ansible.cfg

# Fonts (optional; large)
mkdir -p ~/.local/share
ln -sfn "$PWD/fonts" ~/.local/share/fonts
```

Notes:

- `ssh/` and `gnupg/` contain sensitive/local material and are not symlinked by default.
- `etc/`, `attic/`, and `temp/` are not user-home config symlinks.
- `make install` creates/updates the same symlinks listed below (no backups).

### Credits

- Gnome Terminal
  * Kudos to [Mayccoll](https://github.com/Mayccoll) and his [Gnome Terminal color schemes](https://github.com/Mayccoll/Gogh/blob/master/content/themes.md)
- screenrc
  * Kudos to [Sven Guckes](http://www.guckes.net) for his [screenrc](http://www.guckes.net/Setup/screenrc) file.
- sway
  * Check the [sway WiKi](https://github.com/swaywm/sway/wiki) out.
- tmux.conf
  * Kudos to [Peter Forgacs](http://peterforgacs.github.io) for his [tmux.conf article](http://peterforgacs.github.io/2017/04/25/Tmux/) from where I borrowed some tweaks and the idea for a help on the keybindings.
- vimrc
  * Kudos to the nicest and smartest vim community at [/r/vim](https://www.reddit.com/r/vim) for tips about tuning, readability and vimscript.
