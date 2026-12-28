#.bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Don't put duplicate lines in the history. See bash(1) for more options.
# ignoredups - ignore duplicate commands in history
# ignorespace - ignore commands that start with a space
# ignoreboth - shorthand for ignorespace and ignoredups
# erasedups - duplicate lines in history are erased, most recent saved
export HISTCONTROL=ignoreboth:erasedups

# Set the number of commands to be kept in history
export HISTSIZE=100000
export HISTFILESIZE=200000
export HISTFILE=$HOME/.history

# Add a timestamp to the bash history
export HISTTIMEFORMAT='%Y-%m-%dT%H:%M:%S%z '

# Append to the history file, don't overwrite it
shopt -s histappend

# Check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS
shopt -s checkwinsize

# Enable color support for certain commands
[[ -x "$(command -v dircolors)" ]] && eval $(dircolors)

# Enable bash completion
if ! shopt -oq posix; then
    if [ -f /usr/share/bash-completion/bash_completion ]; then
        source /usr/share/bash-completion/bash_completion
    elif [ -f /etc/bash_completion ]; then
        source /etc/bash_completion
    fi
fi


#
# Functions
#

# Run top showing process with given name
function ptop {
    top -p `pgrep $1 | head -20 | tr "\\n" "," | sed 's/,$//'`;
}

# Run systemctl through sudo (except --user) to avoid polkit prompts
if [ -x "$(command -v sudo)" ]; then
    function systemctl {
        if [[ " $* " == *" --user "* ]]; then
            command systemctl "$@"
        else
            sudo systemctl "$@"
        fi
    }
fi

#
# Aliases
#

# Enable color by default for grep and variants
alias grep='grep --colour=auto'
alias egrep='egrep --colour=auto'
alias fgrep='fgrep --colour=auto'
alias zgrep='zgrep --colour=auto'
alias zegrep='zegrep --colour=auto'
alias zfgrep='zfgrep --colour=auto'

alias ls='ls --color=auto'
alias la="ls -al"
alias ll="ls -l"

alias ..="cd .."
alias c="clear"
alias s="source ~/.bash_profile"

#
# Exports
#

EDITOR="$(command -v vim)"
if [ -z "$EDITOR" ]; then
	# ...but use vi if Vim doesn't exist.
	EDITOR=vi
fi
VISUAL=$EDITOR
export EDITOR VISUAL

# Have SSH ask for passwords in the terminal instead of a popup
export SSH_ASKPASS_REQUIRE=never

# Add ~/.bin, ~/.local/bin and /usr/local/sbin to path
export PATH=~/.bin:~/.local/bin:/usr/local/sbin:$PATH

# Source local preferences at the end as not to overwrite local user prefs
[[ -f ~/.bashrc_local ]] && source ~/.bashrc_local

