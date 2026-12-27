# .zprofile: for login shells
#     executed after .zshenv, and before .zshrc (interactive)
# Setup code for login shells. Stuff that prepares the user environment. A good
# place for things that should not be reset/rerun every time a terminal opens.

# include system defaults
source /etc/profile

# add ~/.local/bin to PATH
home_local_bin="$HOME/.local/bin"
if [[ -d $home_local_bin && ! $PATH =~ (^|:)$home_local_bin(:|$) ]]; then
	PATH="$home_local_bin:$PATH"
fi
unset home_local_bin

# override terminal to enable alternate screen on freebsd
# most termcap options on freebsd are missing the ti and te termcap entries
# needed for alternate screens (clearing) - the best options for that are:
#  - xterm-clear: made specifically for clear support, but only 8 colors
#  - xterm-termite: made for termite, but supports clear and 256 colors
#  - alacritty: basically same as xterm-termite, but includes a lot more
if [[ $OSTYPE = freebsd* ]]; then
	TERM='xterm-termite'
fi

# create XDG directories if they do not already exist
# shellcheck disable=SC2174
create_xdg_dirs() {
	local dir
	for dir in $XDG_CACHE_HOME $XDG_CONFIG_HOME $XDG_DATA_HOME $XDG_STATE_HOME; do
		if [[ ! -d $dir ]]; then
			echo "Creating directory '$dir'."
			mkdir -p "$dir"
			chmod 0700 "$dir" "$dir/../"
		fi
	done

	# create zsh directories
	if [[ ! -d $XDG_CACHE_HOME/zsh ]]; then
		echo 'No zsh cache directory found! Creating cache directory.'
		mkdir -p -m 0700 "$XDG_CACHE_HOME/zsh"
	fi
	if [[ ! -d $XDG_STATE_HOME/zsh ]]; then
		echo 'No zsh state directory found! Creating state directory.'
		mkdir -p -m 0700 "$XDG_STATE_HOME/zsh"
	fi
}
create_xdg_dirs
