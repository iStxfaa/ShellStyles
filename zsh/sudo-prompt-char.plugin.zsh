#
# $ZSH_CUSTOM/plugins/sudo-prompt-char/sudo-prompt-char.plugin.zsh
#

autoload -Uz add-zle-hook-widget

typeset -g _SUDO_ACTIVE=0
typeset -g _AUR_ACTIVE=0

_zsh_resolve_cmd() {
    local cmd="$1"
    local -i depth=0

    while (( depth < 5 )) && [[ -n "${aliases[$cmd]}" ]]; do
        cmd="${${(z)aliases[$cmd]}[1]}"
        (( depth++ ))
    done

    REPLY="$cmd"
}

_zsh_check_prompt_prefix() {
    local next_sudo=0
    local next_aur=0
    local -a words=(${(z)BUFFER})

    if (( ${#words} > 0 )); then
        local REPLY=""
        _zsh_resolve_cmd "${words[1]}"
        local resolved="$REPLY"

        # Verify the command exists in $PATH before toggling
        if (( $+commands[$resolved] )); then
            case "$resolved" in
                sudo|doas) next_sudo=1 ;;
                paru|yay)  next_aur=1 ;;
            esac
        fi
    fi

    if (( next_sudo != _SUDO_ACTIVE || next_aur != _AUR_ACTIVE )); then
        _SUDO_ACTIVE=$next_sudo
        _AUR_ACTIVE=$next_aur
        (( $+functions[_zsh_render_prompt] )) && _zsh_render_prompt
        zle reset-prompt
    fi
}

add-zle-hook-widget zle-line-pre-redraw _zsh_check_prompt_prefix
