#
# $ZSH_CUSTOM/themes/tailored.zsh-theme
#

# (...)

zmodload zsh/datetime
autoload -Uz add-zsh-hook

typeset -g _CMD_START=""
typeset -g _PROMPT_TIMER=""
typeset -g _LAST_STATUS=0
typeset -g _SUDO_ACTIVE=0
typeset -g _AUR_ACTIVE=0

_zsh_timer_start() {
    [[ -z "$_CMD_START" ]] && _CMD_START="$EPOCHREALTIME"
}

_zsh_compute_timer() {
    _PROMPT_TIMER=""
    if [[ -n "$_CMD_START" ]]; then
        local start_us=${_CMD_START/./}
        local end_us=${EPOCHREALTIME/./}
        local elapsed_ms=$(( (10#${end_us:0:16} - 10#${start_us:0:16}) / 1000 ))

        if (( elapsed_ms >= 1000 )); then
            local whole_s=$(( elapsed_ms / 1000 ))
            local frac_s=$(( (elapsed_ms % 1000) / 10 ))
            printf -v _PROMPT_TIMER " %%b%%F{8}(%%B%%F{yellow}%d.%02ds%%b%%f%%F{8})%%b%%f" "$whole_s" "$frac_s"
        elif (( elapsed_ms > 0 )); then
            _PROMPT_TIMER=" %b%F{8}(%B%F{yellow}${elapsed_ms}ms%b%f%F{8})%b%f"
        fi
        _CMD_START=""
    fi
}

_zsh_render_prompt() {
    local exit_fg="%B%F{8}"
    (( _LAST_STATUS != 0 )) && exit_fg="%B%F{red}"

    local user_fg="%B%(#.%F{red}.%F{blue})"
    local prompt_fg="%B%(#.%F{red}.%F{cyan})"
    local prompt_char="%(#.#.\$)"

    if (( _SUDO_ACTIVE )); then
        user_fg="%B%F{red}"
        prompt_fg="%B%F{red}"
        prompt_char="#"
    elif (( _AUR_ACTIVE )); then
        user_fg="%B%F{yellow}"
        prompt_fg="%B%F{yellow}"
        prompt_char="+"
    fi

    local gray="%b%F{8}"
    local white="%B%F{white}"
    local cyan="%B%F{cyan}"
    local blue="%B%F{blue}"
    local rst="%b%f"

    PROMPT=$'\n  '"${rst}${gray}┌─${rst}${gray}[${white}ZSH${rst}${gray}]─(${user_fg}\%n${rst}${white}@${cyan}%m${rst}${gray})─${gray}[${blue}%~${rst}${gray}]   ${rst}{${exit_fg}${gray}[${exit_fg}${_LAST_STATUS}${rst}${gray}]${_PROMPT_TIMER}${rst}}"$'\n'"  ${gray}╰─ ${prompt_fg}${prompt_char}${rst} "
}

_zsh_set_prompt() {
    _LAST_STATUS=$?
    _SUDO_ACTIVE=0
    _AUR_ACTIVE=0
    _zsh_compute_timer
    _zsh_render_prompt
}

add-zsh-hook preexec _zsh_timer_start
add-zsh-hook precmd _zsh_set_prompt

# (...)
