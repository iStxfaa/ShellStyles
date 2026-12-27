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


## Plugin

Dynamically switches the username color, prompt symbol color, and prompt character mid-typing when the leading command (or its alias chain, up to 5 levels deep) resolves to an installed privilege or AUR helper command

`$ZSH_CUSTOM/plugins/sudo-prompt-char/sudo-prompt-char.plugin.zsh`


## Theme

Uses zsh/datetime ($EPOCHREALTIME) with preexec and precmd hooks to display the exact exit status and command execution time (ms / s), and resets the plugin toggle states before each new prompt.

`$ZSH_CUSTOM/themes/tailored.zsh-theme`

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>
