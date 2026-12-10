DOTFILES := $(CURDIR)
CONFIG := $(HOME)/.config
LOCAL_SHARE := $(HOME)/.local/share

.PHONY: all install symlinks

all: install

symlinks: install

install:
	@mkdir -p $(HOME) $(CONFIG) $(CONFIG)/git $(CONFIG)/aria2 $(CONFIG)/youtube-dl $(HOME)/.elinks $(LOCAL_SHARE)
	# Shell
	ln -sfn $(DOTFILES)/bash_profile $(HOME)/.bash_profile
	ln -sfn $(DOTFILES)/bash_logout $(HOME)/.bash_logout
	ln -sfn $(DOTFILES)/bashrc $(HOME)/.bashrc
	ln -sfn $(DOTFILES)/bashrc.d $(HOME)/.bashrc.d
	ln -sfn $(DOTFILES)/inputrc $(HOME)/.inputrc
	ln -sfn $(DOTFILES)/dir_colors $(HOME)/.dir_colors
	ln -sfn $(DOTFILES)/screenrc $(HOME)/.screenrc
	# Git
	ln -sfn $(DOTFILES)/gitconfig $(HOME)/.gitconfig
	ln -sfn $(DOTFILES)/git/ignore $(CONFIG)/git/ignore
	# Editors / terminal tools
	ln -sfn $(DOTFILES)/vim $(HOME)/.vim
	ln -sfn $(DOTFILES)/nvim $(CONFIG)/nvim
	ln -sfn $(DOTFILES)/tmux $(CONFIG)/tmux
	ln -sfn $(DOTFILES)/starship.toml $(CONFIG)/starship.toml
	ln -sfn $(DOTFILES)/lsd $(CONFIG)/lsd
	# Desktop / apps (XDG config)
	ln -sfn $(DOTFILES)/environment.d $(CONFIG)/environment.d
	ln -sfn $(DOTFILES)/fontconfig $(CONFIG)/fontconfig
	ln -sfn $(DOTFILES)/foot $(CONFIG)/foot
	ln -sfn $(DOTFILES)/ghostty $(CONFIG)/ghostty
	ln -sfn $(DOTFILES)/kitty $(CONFIG)/kitty
	ln -sfn $(DOTFILES)/wezterm $(CONFIG)/wezterm
	ln -sfn $(DOTFILES)/fuzzel $(CONFIG)/fuzzel
	ln -sfn $(DOTFILES)/waybar $(CONFIG)/waybar
	ln -sfn $(DOTFILES)/wlogout $(CONFIG)/wlogout
	ln -sfn $(DOTFILES)/wofi $(CONFIG)/wofi
	ln -sfn $(DOTFILES)/swaylock $(CONFIG)/swaylock
	ln -sfn $(DOTFILES)/kanshi $(CONFIG)/kanshi
	ln -sfn $(DOTFILES)/swappy $(CONFIG)/swappy
	ln -sfn $(DOTFILES)/matplotlib $(CONFIG)/matplotlib
	ln -sfn $(DOTFILES)/herdr $(CONFIG)/herdr
	# Window managers / compositors
	ln -sfn $(DOTFILES)/sway $(CONFIG)/sway
	ln -sfn $(DOTFILES)/hypr $(CONFIG)/hypr
	ln -sfn $(DOTFILES)/niri $(CONFIG)/niri
	ln -sfn $(DOTFILES)/river $(CONFIG)/river
	ln -sfn $(DOTFILES)/qtile $(CONFIG)/qtile
	# X11 / misc
	ln -sfn $(DOTFILES)/Xresources $(HOME)/.Xresources
	ln -sfn $(DOTFILES)/XCompose $(HOME)/.XCompose
	ln -sfn $(DOTFILES)/xsession $(HOME)/.xsession
	ln -sfn $(DOTFILES)/minttyrc $(HOME)/.minttyrc
	# App configs
	ln -sfn $(DOTFILES)/aria2/aria2.conf $(CONFIG)/aria2/aria2.conf
	ln -sfn $(DOTFILES)/elinks/elinks.conf $(HOME)/.elinks/elinks.conf
	ln -sfn $(DOTFILES)/w3m $(HOME)/.w3m
	ln -sfn $(DOTFILES)/youtube-dl/config $(CONFIG)/youtube-dl/config
	ln -sfn $(DOTFILES)/dosbox $(CONFIG)/dosbox
	ln -sfn $(DOTFILES)/task/taskrc $(HOME)/.taskrc
	ln -sfn $(DOTFILES)/condarc $(HOME)/.condarc
	ln -sfn $(DOTFILES)/digrc $(HOME)/.digrc
	ln -sfn $(DOTFILES)/ansible.cfg $(HOME)/.ansible.cfg
	# Fonts (optional; large)
	ln -sfn $(DOTFILES)/fonts $(LOCAL_SHARE)/fonts
