# =============================================================================
# 1. INSTANT PROMPT (Must remain at the very top)
# =============================================================================
if [[ "$TERM" != "linux" && -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# =============================================================================
# 2. ENVIRONMENT & PATH
# =============================================================================
export ZSH="$HOME/.oh-my-zsh"
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

IS_LINUX_TTY=0
[[ "$TERM" == "linux" ]] && IS_LINUX_TTY=1

# CompSys: Dotnet and Local Binaries
export PATH="$HOME/opt/bin:$HOME/.local/bin:$HOME/.npm-global/bin:$PATH"

# =============================================================================
# 3. OH-MY-ZSH CONFIGURATION
# =============================================================================
if (( IS_LINUX_TTY )); then
  ZSH_THEME=""
else
  ZSH_THEME="powerlevel10k/powerlevel10k"
fi

# Plugin Settings
# Set "jk" to exit Insert Mode immediately (zsh-vi-mode specific)
ZVM_VI_INSERT_ESCAPE_BINDKEY=jk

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
# DISABLE_AUTO_TITLE="true"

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
plugins=(
  git
  zsh-vi-mode
)

if [[ -f "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
fi

if (( IS_LINUX_TTY )); then
  PROMPT='%n@%m:%~%# '
  RPROMPT=''
fi

# =============================================================================
# 4. HOMEBREW & OS SPECIFIC SETUP
# =============================================================================
if [[ "$OSTYPE" == "darwin"* ]]; then
  # macOS
  eval "$(/opt/homebrew/bin/brew shellenv)"
  BREW_PREFIX="/opt/homebrew"
  alias wezconfig="nvim ~/.wezterm.lua"
  export DOTNET_ROOT="/usr/local/share/dotnet"
  # Postgres.app command-line tools
  if [[ -d "/Applications/Postgres.app/Contents/Versions/latest/bin" ]]; then
    export PATH="/Applications/Postgres.app/Contents/Versions/latest/bin:$PATH"
  fi
else
  # Linux / WSL. Linuxbrew is optional on native Linux.
  if [[ -x "/home/linuxbrew/.linuxbrew/bin/brew" ]]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
    BREW_PREFIX="/home/linuxbrew/.linuxbrew"
    export DOTNET_ROOT="/home/linuxbrew/.linuxbrew/opt/dotnet/libexec"
  else
    BREW_PREFIX=""
    export DOTNET_ROOT="${DOTNET_ROOT:-$HOME/.dotnet}"
  fi

  if grep -qi "microsoft" /proc/version 2>/dev/null && [[ -e "/mnt/c/Users/giaco/.wezterm.lua" ]]; then
    alias wezconfig="nvim /mnt/c/Users/giaco/.wezterm.lua"
  else
    alias wezconfig="nvim ~/.wezterm.lua"
  fi

  # PostgreSQL client tools from Linuxbrew, when installed
  if [[ -n "$BREW_PREFIX" ]]; then
    for pg_bin in "$BREW_PREFIX"/opt/{libpq,postgresql,postgresql@18,postgresql@17,postgresql@16}/bin(N); do
      export PATH="$pg_bin:$PATH"
      break
    done
  fi
fi

# Add .NET to PATH
if [[ -n "${DOTNET_ROOT:-}" ]]; then
  export PATH="$DOTNET_ROOT:$HOME/.dotnet/tools:$PATH"
fi

# =============================================================================
# 5. ADDITIONAL ZSH ENHANCEMENTS (Loaded after OMZ)
# =============================================================================
# Source shell plugins from Homebrew or distro packages.
if [[ -n "${BREW_PREFIX:-}" && -f "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
  source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
elif [[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

if [[ -n "${BREW_PREFIX:-}" && -f "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
  source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
elif [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# Keybindings for history search
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
bindkey '^P' history-search-backward
bindkey '^N' history-search-forward
bindkey '^F' autosuggest-accept

# History Settings
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# =============================================================================
# 6. ALIASES & TOOLS
# =============================================================================
if (( IS_LINUX_TTY )) || ! command -v eza >/dev/null 2>&1; then
  alias ls="ls --color=auto"
else
  alias ls="eza --icons=always"
fi
# Dotfiles repo: ~/.dotfiles, falling back to the older ~/dotfiles location
export DOTFILES="$HOME/.dotfiles"
[[ -d "$DOTFILES" ]] || DOTFILES="$HOME/dotfiles"
alias sync-wez="cp ~/.wezterm.lua \"\$DOTFILES/wezterm/.wezterm.lua\" && echo '✓ WezTerm config synced to dotfiles'"
alias restart-dots="\"\$DOTFILES/scripts/restart-macos-ui.sh\""
alias restart-wm="\"\$DOTFILES/scripts/restart-macos-ui.sh\""
alias t7-eject="\"\$DOTFILES/scripts/t7-eject.sh\""

# --- RISC-V Toolchain (CompSys) ---
if [[ "$OSTYPE" == "darwin"* ]]; then
  RISCV_TOOLCHAIN_ROOT="$HOME/Documents/CompSys/CompSys-2025/tools/riscv"
  RISCV_SIM_BIN_DIR="$HOME/Documents/CompSys/CompSys-2025/tools/riscv-sim"
else
  RISCV_TOOLCHAIN_ROOT="$HOME/CompSys-2025/tools/riscv"
  RISCV_SIM_BIN_DIR="$HOME/CompSys-2025/tools/riscv-sim"
fi

# Add RISC-V Binaries to Path
if [[ -d "$RISCV_TOOLCHAIN_ROOT/bin" ]]; then
  export PATH="$RISCV_TOOLCHAIN_ROOT/bin:$PATH"
fi

# GCC Alias
if command -v riscv64-unknown-elf-gcc >/dev/null 2>&1; then
  alias rv32-gcc="riscv64-unknown-elf-gcc -march=rv32im -mabi=ilp32 -O1 -nostartfiles -nostdlib"
fi

# RARS Alias
if [[ "$OSTYPE" == "darwin"* ]]; then
  alias rars='java -jar ~/Documents/CompSys/rars1_6.jar'
else
  alias rars='java -jar ~/CompSys-2025/rars1_5.jar'
fi

# RISC-V Simulator Setup
if [[ "$OSTYPE" == "darwin"* ]]; then
  if [[ "$(uname -m)" == "arm64" ]]; then
    RISCV_SIM_BIN="$RISCV_SIM_BIN_DIR/sim-mac"
  else
    RISCV_SIM_BIN="$RISCV_SIM_BIN_DIR/sim-mac-x86"
  fi
  alias riscv-objdump="riscv64-unknown-elf-objdump -d -S"
else
  RISCV_SIM_BIN="$RISCV_SIM_BIN_DIR/sim-linux"
  alias riscv-objdump="riscv32-unknown-elf-objdump -d -S"
fi

alias riscv-sim="$RISCV_SIM_BIN"

# Helper function to run ELF files
riscv-run() {
  local elf="$1"
  shift || true
  "$RISCV_SIM_BIN" "$elf" -- "$@"
}

# =============================================================================
# 7. FINAL INIT
# =============================================================================
# P10k Configuration
if (( ! IS_LINUX_TTY )); then
  [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
fi

# nvm, lazy-loaded (sourcing nvm.sh costs ~1s per shell). The default node's bin
# is put on PATH directly so node/npm/npx work instantly; `nvm` loads on first use.
export NVM_DIR="$HOME/.nvm"
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
  _nvm_default_bin=("$NVM_DIR"/versions/node/v20.*/bin(N[-1]))
  [[ -n "$_nvm_default_bin" ]] && export PATH="$_nvm_default_bin:$PATH"
  unset _nvm_default_bin
  nvm() {
    unset -f nvm
    \. "$NVM_DIR/nvm.sh"
    [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
    nvm "$@"
  }
fi

if [[ "$OSTYPE" == "darwin"* ]]; then
  # Homebrew OpenJDK
  export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
else
  # bun
  [ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
  export BUN_INSTALL="$HOME/.bun"
  export PATH="$BUN_INSTALL/bin:$PATH"

  alias claude-mem='bun "$HOME/.claude/plugins/marketplaces/thedotmack/plugin/scripts/worker-service.cjs"'
  alias bt-keyboard='bluetoothctl connect EB:A8:C1:B8:E8:72'

  # Homebrew .NET 9 (Linuxbrew) covers both bin and libexec for Fasto when installed.
  if [[ -d "/home/linuxbrew/.linuxbrew/opt/dotnet@9/libexec" ]]; then
    export DOTNET_ROOT="/home/linuxbrew/.linuxbrew/opt/dotnet@9/libexec"
    export PATH="/home/linuxbrew/.linuxbrew/opt/dotnet@9/bin:/home/linuxbrew/.linuxbrew/opt/dotnet@9/libexec:$PATH"
  fi
fi

# Initialize Zoxide (Better cd)
# Keep this at the end so zoxide's shell hook is not overwritten by later setup.
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
  alias cd="z"
fi

# .NET MAUI iOS simulator shortcuts
alias runmaui17pm="dotnet build -t:Run -f net10.0-ios -p:_DeviceName=:v2:udid=F03379E0-DA04-45D7-8505-6D54A3046859"

# >>> Codex installer >>>
export PATH="/home/jgsb/.local/bin:$PATH"
# <<< Codex installer <<<

# opencode
export PATH=/home/jgsb/.opencode/bin:$PATH

# OpenCode secrets that only exist as Windows user env vars (Feniks token, Azure DevOps PAT).
# Read them in one PowerShell call, only for vars not already set (skipped entirely once WSLENV shares them).
_oc_missing=()
for _v in FENIKS_API_KEY AZURE_DEVOPS_LOCAL_MCP_PAT; do
  [[ -z "${(P)_v}" ]] && _oc_missing+=("$_v")
done
if (( ${#_oc_missing} )); then
  # stdin from /dev/null + timeout: in a tmux pane the old `< <(powershell.exe ...)` got
  # suspended (SIGTTIN) and the pane hung forever.
  _oc_out="$(timeout 10 powershell.exe -NoProfile -Command "'${(j:,:)_oc_missing}'.Split(',') | ForEach-Object { \$_ + '=' + [Environment]::GetEnvironmentVariable(\$_,'User') }" </dev/null 2>/dev/null | tr -d '\r')"
  while IFS='=' read -r _k _val; do
    [[ -n "$_k" && -n "$_val" ]] && export "$_k=$_val"
  done <<< "$_oc_out"
  unset _oc_out
fi
unset _oc_missing _v _k _val

# Blank line between the command you ran and its output
autoload -Uz add-zsh-hook
_blank_line_before_output() { print }
add-zsh-hook preexec _blank_line_before_output
