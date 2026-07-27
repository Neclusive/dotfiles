# Change $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# -- STARSHIP PROMPT --
export STARSHIP_CONFIG=~/.config/starship/starship.toml
eval "$(starship init zsh)"

# --- SETTINGS HISTORY ---
HISTFILE=~/.zsh_history
HISTSIZE=1000
SAVEHIST=1000
setopt appendhistory
setopt sharehistory
#setopt CORRECT

setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS

autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.cache/zsh/
typeset -U PATH path

# -- Custom System Fetch Function --
function zsh_custom_fetch() {
    # Gather System Data
    local uptime_raw=$(uptime -p | sed -e 's/up //' -e 's/ hours\?,/h/' -e 's/ minutes\?/m/' -e 's/ hour\?,/h/' -e 's/ minute\?/m/')
    local pkgs=$(pacman -Q | wc -l)
    
    # Time and Date formatting
    local current_time=$(date +"%I:%M %p")
    local current_date=$(date +"%m-%d-%Y")
    
    # Compute and format RAM and SSD strings entirely within awk to bypass Zsh array bugs
    local ram_output=$(free -m | awk '/Mem:/ {printf "%.1fG/%.1fG (%d%%%%)", $3/1024, $2/1024, ($3/$2)*100}')
    local ssd_output=$(df -h / | awk 'NR==2 {printf "%s/%s (%d%%%%)", $3, $2, ($3/$2)*100}')

    # Define the color palette
    local blue="%F{33}" # Main logo & accent blue
    local lbl="%F{244}"  # Subdued Gray for labels
    local val="%F{7}"    # Bright White for data
    local bar="%F{238}"  # Dark Gray for structural lines
    local rst="%f"       # Reset color

    # Print the stylized layout
    print -P " ${blue}⠀⠀⠀⠀    ⠀⢠⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀${rst}"
    print -P " ${blue}⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀${rst}"
    print -P " ${blue}⠀⠀⠀⠀⠀⠀⠀⠀⣾⣿⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀${rst}"
    print -P " ${blue}⠀⠀⠀⠀⠀⠀⢀⣶⣮⣻⣿⣿⣷⡀⠀⠀⠀⠀⠀⠀${rst}"
    print -P " ${blue}⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⣿⣿⣿⣷⡀⠀⠀⠀⠀⠀${rst}"
    print -P " ${blue}⠀⠀⠀⠀⢀⣾⣿⣿⣿⠟⠻⣿⣿⣿⣿⡄⠀⠀⠀⠀${rst}"
    print -P " ${blue}⠀⠀⠀⢠⣾⣿⣿⣿⠁⠀⠀⠈⣿⣿⣿⣿⡄⠀⠀⠀${rst}"
    print -P " ${blue}⠀⠀⢠⣿⣿⣿⣿⣿⠀⠀⠀⠀⣿⣿⣿⣷⣭⡀⠀⠀${rst}"
    print -P " ${blue}⠀⢠⣿⠿⠛⠉⠀⠀⠀⠀⠀⠀⠀⠀⠉⠛⠿⣿⣆⠀${rst}"
    print -P " ${blue}⠐⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠂${rst}"

    print -P "  ${val}${current_date}${rst}  ${val}${current_time}${rst}"
    print -P " ${bar}───────────────────────${rst}"
    print -P "  ${lbl}OS  ${bar}❯${rst} ${val}Arch Linux${rst}"
    print -P "  ${lbl}UP  ${bar}❯${rst} ${val}${uptime_raw}${rst}"
    print -P "  ${lbl}PKG ${bar}❯${rst} ${val}${pkgs}${rst}"
    print -P "  ${lbl}RAM ${bar}❯${rst} ${val}${ram_output}${rst}"
    print -P "  ${lbl}SSD ${bar}❯${rst} ${val}${ssd_output}${rst}"
    print -P " ${bar}───────────────────────${rst}"
    print -P ""
}
# Run the fetch script on terminal startup
zsh_custom_fetch

