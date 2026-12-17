# Ultron

An Omarchy bar plugin that opens the Ultron HUD, or focuses it if it is already open.

Click the **Ultron** bar item, or press Super+U. The label stays lit while the `ultron.service` user service is running.

This plugin does not install Ultron. It expects a user service named `ultron.service` that serves the HUD at `http://127.0.0.1:5173/ultron`.

## Install

```sh
omarchy plugin add https://github.com/htbzthtdht-byte/omarchy-ultron.git --enable
```

Add the hotkey in `~/.config/hypr/bindings.lua` if it is not there yet:

```lua
hl.unbind("SUPER + U")
o.bind("SUPER + U", "Ultron", "omarchy-shell io.github.htbzthtdht-byte.ultron toggle")
```

Shell commands:

```sh
omarchy-shell io.github.htbzthtdht-byte.ultron toggle
omarchy-shell io.github.htbzthtdht-byte.ultron status
```

## Remove

```sh
omarchy plugin remove io.github.htbzthtdht-byte.ultron
```

Remove the Super+U binding from `~/.config/hypr/bindings.lua` if you added it.
