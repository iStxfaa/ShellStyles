# ASH

Custom ASH appearance and aliases

| File | Role |
| --- | --- |
| `/etc/profile` | Exports `ENV` so interactive ash loads the RC |
| `/etc/aliases.ashrc` | POSIX functions and aliases |
| `/etc/ash.ashrc` | Interactive RC: colors, identity, live-cwd prompt |

## Table of Contents

* [Profile](#profile)
* [Aliases](#aliases)
* [RC](#rc)

---

## Profile

`/etc/profile` | `/etc/profile.d/*`

`ENV` is honored by ash for **interactive** shells only. Bash ignores it
unless run in POSIX mode, so this is safe in a shared `/etc/profile`.

```sh
#
# /etc/profile
#

export ENV="/etc/ash.ashrc"
(...)
```

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>

---

## Aliases

`/etc/aliases.ashrc`

ash has no `function` keyword — use POSIX `name() { …; }`. This file is
sourced by the RC below; on its own it does nothing. `--color=auto` assumes
GNU or busybox `ls`/`grep`.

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

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>

---

## RC

`/etc/ash.ashrc`

Everything runs only for interactive shells (`case "$-" in *i*)`). ash has no
`PROMPT_COMMAND`, so the prompt stays live two ways: `${pwd_short}` is left
literal inside `PS1` for ash to re-expand on every prompt, and a `cd` wrapper
refreshes that variable whenever the directory changes.

```sh
#
# /etc/ash.ashrc
#

(...)

case "$-" in
    *i*)
        # -- palette (computed once) ------------------------------------
        c_gray="$(printf '\033[0;90m')"
        c_blue="$(printf '\033[1;34m')"
        c_cyan="$(printf '\033[1;36m')"
        c_white="$(printf '\033[1;37m')"
        c_red="$(printf '\033[1;31m')"
        c_reset="$(printf '\033[0m')"

        # -- identity ---------------------------------------------------
        cur_user="${USER:-$(id -un 2>/dev/null || echo user)}"
        raw_host="${HOSTNAME:-$(hostname 2>/dev/null || uname -n)}"
        host_short="${raw_host%%.*}"

        uid_num="$(id -u 2>/dev/null || echo 1000)"
        if [ "$uid_num" -eq 0 ]; then
            user_color="$c_red";  prompt_char='#'; arrow_color="$c_red"
        else
            user_color="$c_blue"; prompt_char='$'; arrow_color="$c_cyan"
        fi

        # -- live cwd (ash has no PROMPT_COMMAND) -----------------------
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

        # -- prompt (\${pwd_short} stays literal; expanded per prompt) --
        PS1="
  ${c_reset}${c_gray}┌─${c_gray}[${c_white}ASH${c_gray}]─(${user_color}${cur_user}${c_reset}${c_white}@${c_cyan}${host_short}${c_gray})─${c_gray}[${c_blue}\${pwd_short}${c_gray}]
  ${c_gray}╰─ ${arrow_color}${prompt_char}${c_reset} "

        # -- aliases ----------------------------------------------------
        [ -r /etc/aliases.ashrc ] && . /etc/aliases.ashrc
        ;;
esac

(...)
```

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>
