#
# /etc/fish/functions/fish_prompt.fish
#

function fish_prompt
    set -l last_status $status

    # ANSI colors
    set -l c_gray (set_color brblack)
    set -l c_exit_gray (set_color brblack --bold)
    set -l c_blue (set_color blue --bold)
    set -l c_cyan (set_color cyan --bold)
    set -l c_white (set_color white --bold)
    set -l c_green (set_color green --bold)
    set -l c_yellow (set_color yellow --bold)
    set -l c_red (set_color red --bold)
    set -l c_rst (set_color normal)

    # Exit code color
    set -l exit_color $c_exit_gray
    if test $last_status -ne 0
        set exit_color $c_red
    end

    # Timer computation
    set -l timer ""
    if test -n "$CMD_DURATION" -a "$CMD_DURATION" -gt 0
        if test "$CMD_DURATION" -ge 1000
            set -l secs (math -s2 "$CMD_DURATION / 1000")
            set timer (printf " %s(%s%ss%s%s)" $c_gray $c_yellow $secs $c_rst $c_gray)
        else
            set timer (printf " %s(%s%sms%s%s)" $c_gray $c_yellow $CMD_DURATION $c_rst $c_gray)
        end
    end

    # Host & user metadata
    set -l host_short (string split -m1 '.' (prompt_hostname))[1]
    set -l pwd_full (string replace -r "^$HOME" "~" $PWD)

    set -l user_color $c_blue
    set -l prompt_char '$'
    set -l arrow_color $c_cyan

    if test (id -u) -eq 0
        set user_color $c_red
        set prompt_char '#'
        set arrow_color $c_red
    end

    # Render prompt
    printf "\n  %s%s┌─%s%s[%sFISH%s%s]─%s%s(%s%s%s@%s%s%s%s)─%s%s[%s%s%s%s]  %s%s{%s[%s]%s%s%s}\n  %s%s╰─ %s%s%s " \
        $c_rst $c_gray \
        $c_rst $c_gray $c_white $c_rst $c_gray \
        $c_rst $c_gray $user_color $USER $c_white $c_cyan $host_short $c_rst $c_gray \
        $c_rst $c_gray $c_blue $pwd_full $c_rst $c_gray \
        $c_rst $c_gray $exit_color $last_status $timer $c_rst $c_gray \
        $c_rst $c_gray $arrow_color $prompt_char $c_rst
end
