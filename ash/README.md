<a id="top"></a>

# ASH

Custom ASH appearance and aliases

| File | Role |
| --- | --- |
| `/etc/profile` | Exports `ENV` so interactive ash loads the RC |
| `/etc/aliases.ash` | POSIX functions and aliases |
| `/etc/ash.ashrc` | Interactive RC: colors, identity, live-cwd prompt |

## Table of Contents

* [Previews](#previews)
  + [Root](#root)
  + [Rootless](#rootless)
* [Profile](#profile)
* [Aliases](#aliases)
* [RC](#rc)

---

## Previews

### Root
```text
  ┌─[ASH]─(root@host)─[~/ShellStyles/ash]  {[0] (123ms)}
  ╰─ #
```

### Rootless
```text
  ┌─[ASH]─(user@host)─[~/ShellStyles/ash]  {[0] (123ms)}
  ╰─ $
```

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>

---


## Profile

`ENV` is honored by ash for **interactive** shells only.

`/etc/profile` | `/etc/profile.d/*`


## Aliases

This file is sourced by the RC below; on its own it does nothing.

`/etc/aliases.ash`


## RC

Everything runs only for interactive shells (`case "$-" in *i*)`).

`/etc/ash.ashrc`

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>
