# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# Light plugin set (fast & stable)
plugins=(
  git
  z
  fzf
  pip
  python
  tmux
  zsh-autosuggestions
)

source $ZSH/oh-my-zsh.sh

# User configuration

# ------------- LOCALE -------------
# Force English for all command-line tools
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# ------------- POWERLEVEL10K -------------
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# ------------- EDITOR -------------
export EDITOR="nvim"

# ------------- VIM Mode -------------
bindkey -v                       # enable vi mode
bindkey -M viins 'jj' vi-cmd-mode
export KEYTIMEOUT=1              # make Esc/jj detection snappy

# ------------- FZF -------------
export FZF_DEFAULT_COMMAND="rg --files --hidden --follow --glob '!.git/*'"
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# ------------- PYTHON VENV AUTO-ACTIVATION -------------
# activate .venv automatically
if [[ -f ".venv/bin/activate" ]]; then
  source .venv/bin/activate
fi

# ------------- ALIASES -------------
alias v="nvim"
alias lg="lazygit"
alias gs="git status"
#alias gl="git pull"
#alias gp="git push"
alias py="python3"
alias venv="source .venv/bin/activate"
alias y="yazi"
alias c="clear"
alias git-whoami='echo "$(git config user.name) <$(git config user.email)>"'
alias l='ls -alhtr'
# ------------- CUSTOM PATHS -------------
. "$HOME/.local/bin/env"
. "$HOME/.langflow/uv/env"

# Added by Antigravity
export PATH="/Users/pablobergonzi/.antigravity/antigravity/bin:$PATH"

# Brew update configuration
export HOMEBREW_AUTO_UPDATE_SECS=86400
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/pablobergonzi/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions
# export LETTA_BASE_URL=http://localhost:8283
# export LETTA_MEMFS_LOCAL=1
# export LETTA_MEMFS_BASE_URL=http://localhost:8283

# Composio CLI
export COMPOSIO_INSTALL_DIR="/Users/pablobergonzi/.composio"
export PATH="$COMPOSIO_INSTALL_DIR:$PATH"

# Pi
export PATH="/Users/pablobergonzi/.asdf/installs/nodejs/22.19.0/bin:$PATH"
# eval "$(direnv hook zsh)"

# Hermes Agent — ensure ~/.local/bin is on PATH
export PATH="$HOME/.local/bin:$PATH"

# Prefer the project-pinned asdf tools over globally installed Homebrew binaries.
export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"


# Added by Antigravity CLI installer
export PATH="/Users/pablobergonzi/.local/bin:$PATH"

# Remove duplicate PATH entries (keeps first occurrence, so precedence is unchanged)
typeset -U path PATH
