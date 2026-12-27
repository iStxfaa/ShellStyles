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

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>

---

## Aliases

This file is sourced by the RC below; on its own it does nothing.

`/etc/aliases.ashrc`

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>

---

## RC

Everything runs only for interactive shells (`case "$-" in *i*)`).

`/etc/ash.ashrc`

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>
