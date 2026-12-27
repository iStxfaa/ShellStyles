#
# /etc/bash.bashrc
#

# If not running interactively, don't do anything
case "$-" in
    *i*)
        # ANSI colors (using \001 and \002 for readline wrapping)
        c_gray=$'\001\e[0;90m\002'
        c_exit_gray=$'\001\e[1;90m\002'
        c_blue=$'\001\e[1;34m\002'
        c_cyan=$'\001\e[1;36m\002'
        c_white=$'\001\e[1;37m\002'
        c_green=$'\001\e[1;32m\002'
        c_yellow=$'\001\e[1;33m\002'
        c_red=$'\001\e[1;31m\002'
        c_rst=$'\001\e[0m\002'

        # Host & user metadata
        host_short="${HOSTNAME%%.*}"
        
        uid_num="${EUID:-$(id -u 2>/dev/null || echo 1000)}"
        if [ "$uid_num" -eq 0 ]; then
            user_color="$c_red"
            prompt_char='#'
        else
            user_color="$c_blue"
            prompt_char='$'
        fi

        # Timer functions
        _bash_timer_start() {
            [[ -z "$_CMD_START" ]] && _CMD_START="$EPOCHREALTIME"
        }
        trap '_bash_timer_start' DEBUG

        # Dynamic {[exit] (stopwatch)} segment evaluated on every prompt render
        _bash_compute_timer() {
            _PROMPT_TIMER=""
            if [[ -n "$_CMD_START" ]]; then
                local start_us=${_CMD_START/./}
                local end_us=${EPOCHREALTIME/./}
                local elapsed_ms=$(( (10#$end_us - 10#$start_us) / 1000 ))

                if (( elapsed_ms >= 1000 )); then
                    local whole_s=$(( elapsed_ms / 1000 ))
                    local frac_s=$(( (elapsed_ms % 1000) / 10 ))
                    printf -v _PROMPT_TIMER " %s(%s%d.%02ds%s%s)" "$c_gray" "$c_yellow" "$whole_s" "$frac_s" "$c_rst" "$c_gray"
                elif (( elapsed_ms > 0 )); then
                    _PROMPT_TIMER=" ${c_gray}(${c_yellow}${elapsed_ms}ms${c_rst}${c_gray})"
                fi
                unset _CMD_START
            fi
        }

        _bash_render_prompt() {
            local last_status=$?
            local exit_color="$c_exit_gray"
            (( last_status != 0 )) && exit_color="$c_red"
            
            _bash_compute_timer

            PS1="\n  ${c_rst}${c_gray}┌─${c_rst}${c_gray}[${c_white}BASH${c_rst}${c_gray}]─(${user_color}\u${c_rst}${c_white}@${c_cyan}${host_short}${c_rst}${c_gray})─${c_gray}[${c_blue}\w${c_rst}${c_gray}]  ${c_rst}${c_gray}{${exit_color}[${last_status}]${_PROMPT_TIMER}${c_rst}${c_gray}}\n  ${c_gray}╰─ ${c_cyan}${prompt_char}${c_rst} "
        }

        PROMPT_COMMAND="_bash_render_prompt"

        # Source aliases relative to this script's directory
        _BASH_DIR="$(cd "${BASH_SOURCE[0]%/*}" 2>/dev/null && pwd)"
        [ -r "$_BASH_DIR/aliases.bash" ] && . "$_BASH_DIR/aliases.bash"
        ;;
esac
