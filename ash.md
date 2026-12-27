<a id="top"></a>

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

`ENV` is honored by ash for **interactive** shells only.

`/etc/profile` | `/etc/profile.d/*`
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

This file is sourced by the RC below; on its own it does nothing.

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

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>

---

## RC

Everything runs only for interactive shells (`case "$-" in *i*)`).

`/etc/ash.ashrc`
```sh
#
# /etc/ash.ashrc
#

case "$-" in
    *i*)
        # ANSI colors (with strict bold/reset parity)
        c_gray="$(printf '\033[0;90m')"
        c_blue="$(printf '\033[1;34m')"
        c_cyan="$(printf '\033[1;36m')"
        c_white="$(printf '\033[1;37m')"
        c_yellow="$(printf '\033[1;33m')"
        c_red="$(printf '\033[1;31m')"
        c_rst="$(printf '\033[0m')" # Reset

        # Host & user metadata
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

        # Detect whether `date +%s%3N` returns numeric milliseconds (BusyBox varies by build)
        _ASH_HAS_MS=0
        case "$(date +%s%3N 2>/dev/null)" in
            ''|*[!0-9]*) _ASH_HAS_MS=0 ;;
            *)           _ASH_HAS_MS=1 ;;
        esac

        _ash_now_ms() {
            if [ "$_ASH_HAS_MS" -eq 1 ]; then
                date +%s%3N
            else
                printf '%s000\n' "$(date +%s)"
            fi
        }

        _ASH_T0="$(_ash_now_ms)"

        # Shorten $PWD with ~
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

        # Dynamic {[exit] (stopwatch)} segment evaluated on every prompt render
        _ash_meta() {
            _rc="$1"
            _now="$(_ash_now_ms)"
            _elapsed_ms=$(( _now - _ASH_T0 ))
            _ASH_T0="$_now"

            # Exit code color
            if [ "$_rc" -ne 0 ]; then
                _rc_color="$c_red"
            else
                _rc_color="$c_gray"
            fi

            # Format stopwatch
            _timer=""
            if [ "$_elapsed_ms" -ge 1000 ]; then
                _whole_s=$(( _elapsed_ms / 1000 ))
                _frac_s=$(( (_elapsed_ms % 1000) / 10 ))
                if [ "$_frac_s" -lt 10 ]; then
                    _frac_s="0${_frac_s}"
                fi
                _timer=" ${c_gray}(${c_yellow}${_whole_s}.${_frac_s}s${c_rst}${c_gray})"
            elif [ "$_elapsed_ms" -gt 0 ]; then
                _timer=" ${c_gray}(${c_yellow}${_elapsed_ms}ms${c_rst}${c_gray})"
            fi

            printf '%s%s{%s%s[%s%s%s]%s%s%s}%s' \
                "$c_rst" "$c_gray" "$c_rst" "$c_gray" "$_rc_color" "$_rc" "$c_gray" "$_timer" "$c_rst" "$c_gray" "$c_rst"
        }

        PS1="
  ${c_rst}${c_gray}┌─${c_gray}[${c_white}ASH${c_gray}]─(${user_color}${cur_user}${c_rst}${c_white}@${c_cyan}${host_short}${c_gray})─${c_gray}[${c_blue}\${pwd_short}${c_gray}]  \$(_ash_meta \$?)
  ${c_gray}╰─ ${arrow_color}${prompt_char}${c_rst} "

        [ -r /etc/aliases.ashrc ] && . /etc/aliases.ashrc
        ;;
esac

(...)
```

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>
