# ASH

Custom ASH appearance and aliases

## Table of Contents

* [Profile](#profile)
* [Aliases](#aliases)
* [RC](#rc)

---

## Profile

`/etc/profile` | `/etc/profile.d/*`
```sh
#
# /etc/profile
#

export ENV="/etc/ash.ashrc"
(...)
```


## Aliases

`/etc/aliases.ashrc`

```sh
#
# /etc/aliases.ashrc
#

la() {
    ls -la "$@"
}

alias ls='ls --color=auto'
alias grep='grep --color=auto'
```


## RC
`/etc/ash.ashrc`

```sh
#
# /etc/ash.ashrc
#

(...)

case "$-" in
    *i*)
        c_gray="$(printf '\033[0;90m')"
        c_blue="$(printf '\033[1;34m')"
        c_cyan="$(printf '\033[1;36m')"
        c_white="$(printf '\033[1;37m')"
        c_red="$(printf '\033[1;31m')"
        c_reset="$(printf '\033[0m')"

        cur_user="${USER:-$(id -un 2>/dev/null || echo user)}"
        raw_host="${HOSTNAME:-$(hostname 2>/dev/null || uname -n)}"
        host_short="${raw_host%%.*}"

        uid_num="$(id -u 2>/dev/null || echo 1000)"
        if [ "$uid_num" -eq 0 ]; then
            user_color="$c_red"
            prompt_char='#'
            arrow_color="$c_red"
        else
            user_color="$c_blue"
            prompt_char='$'
            arrow_color="$c_cyan"
        fi

        # ash has no PROMPT_COMMAND: refresh the cwd via a cd hook, and
        # leave ${pwd_short} literal in PS1 so ash expands it per prompt.
        _ash_pwd() {
            if [ -n "$HOME" ]; then
                case "$PWD" in
                    "$HOME")   pwd_short="~"; return ;;
                    "$HOME"/*) pwd_short="~${PWD#"$HOME"}"; return ;;
                esac
            fi
            pwd_short="$PWD"
        }
        cd() { command cd "$@" && _ash_pwd; }
        _ash_pwd

        PS1="
  ${c_reset}${c_gray}┌─${c_gray}[${c_white}ASH${c_gray}]─(${user_color}${cur_user}${c_reset}${c_white}@${c_cyan}${host_short}${c_gray})─${c_gray}[${c_blue}\${pwd_short}${c_gray}]
  ${c_gray}╰─ ${arrow_color}${prompt_char}${c_reset} "

        [ -r /etc/aliases.ashrc ] && . /etc/aliases.ashrc
esac

(...)
```

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>
