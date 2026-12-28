function fish_prompt
    set -l last_status $status
    set_color --bold cyan
    printf '%s\n' (string replace -- "$HOME" '~' "$PWD")
    set_color normal

    if test $last_status -eq 0
        set_color green
    else
        set_color red
    end

    printf '=> '
    set_color normal
end




#--- Start Hyprland on tty1 ---
if [ (tty) = "/dev/tty1" ]
    exec start-hyprland
end

set -g fish_greeting ""
