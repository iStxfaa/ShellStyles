<a id="top"></a>

# ASH

Custom ASH appearance and aliases

## Table of Contents

* [Previews](#previews)
  + [Root](#root)
  + [Rootless](#rootless)
* [Files](#files)
  + [Aliases](#aliases)
  + [RC](#rc)
  + [Profile](#profile)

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

## Files

| File | Role |
| --- | --- |
| `/etc/profile` | Exports `ENV` so interactive ash loads the RC |
| `/etc/aliases.ash` | POSIX functions and aliases |
| `/etc/ash.ashrc` | Interactive RC: colors, identity, live-cwd prompt |

### Aliases

`/etc/aliases.ash` - This file is sourced by the RC below; on its own it does nothing.

### RC

`/etc/ash.ashrc` - Everything runs only for interactive shells (`case "$-" in *i*)`).

### Profile

`/etc/profile` | `/etc/profile.d/*` - `ENV` is honored by ash for **interactive** shells only.

<p align="right">(<a href="#top">&uarr; Back to top</a>)</p>
