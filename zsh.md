<a id="top"></a>

# ZSH

Custom ZSH aliases, plugin and theme

| File | Role |
| --- | --- |
| `$ZSH_CUSTOM/aliases.zsh` | Personal Zsh aliases (auto-loaded by Oh My Zsh) |
| `$ZSH_CUSTOM/plugins/sudo-prompt-char/sudo-prompt-char.plugin.zsh` | Live prompt color/symbol toggle for `sudo`/`doas` and `paru`/`yay` |
| `$ZSH_CUSTOM/themes/tailored.zsh-theme` | Prompt layout, exit status badge, and command execution stopwatch |

## Table of Contents

- [Requirements](#requirements)
- [Aliases](#aliases)
- [Plugin](#plugin)
- [Theme](#theme)

---

## Requirements

- [Oh My Zsh](https://ohmyz.sh/)
- Enable the theme and plugin in `~/.zshrc`:

```zsh
ZSH_THEME="tailored"
plugins=(git sudo-prompt-char)
```

## Aliases

Oh My Zsh automatically sources every *.zsh file inside $ZSH_CUSTOM (default: ~/.oh-my-zsh/custom/).

`$ZSH_CUSTOM/aliases.zsh`
```zsh
#
# $ZSH_CUSTOM/aliases.zsh
#

alias sudo='doas'
alias please='doas'
alias pls='doas'

alias up='yay -S'

alias fls='ls -liah'
alias la='ls -a'

# (...)
```

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>

---

## Plugin

Dynamically switches the username color, prompt symbol color, and prompt character mid-typing when the leading command (or its alias chain, up to 5 levels deep) resolves to an installed privilege or AUR helper command

`$ZSH_CUSTOM/plugins/sudo-prompt-char/sudo-prompt-char.plugin.zsh`
```zsh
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
```

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>

---

## Theme

Uses zsh/datetime ($EPOCHREALTIME) with preexec and precmd hooks to display the exact exit status and command execution time (ms / s), and resets the plugin toggle states before each new prompt.

`$ZSH_CUSTOM/themes/tailored.zsh-theme`
```zsh
#
# $ZSH_CUSTOM/themes/tailored.zsh-theme
#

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
```

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>
