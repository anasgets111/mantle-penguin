# Pip the Penguin

A desktop penguin with no function, built on the [Mantle](https://github.com/anasgets111/mantle)
shell engine in one Lua file.

Every 20–90 s (by default) Pip waddles in from the side or peeks up from the bottom edge, does one
to three of 32 antics, maybe says something, and leaves. Grab it and throw it while it's out; click
it for a giggle, or to wake it up when it dozes off. Right-click it to hide it for an hour, until
tomorrow morning, or to close it; a hide is saved, so it lasts across restarts. The same menu sets
how often it shows up: the shortest and longest wait between visits, from 10 s to 1 h. While hidden,
its panel is unmapped, so nothing is drawn or composited.

## Run it

Needs Mantle 0.17 or later and a compositor with layer-shell (niri, Hyprland, Sway, ...).

```sh
./pip.sh                # start Pip, or call it out now (ending any hide) if it is running
./pip.sh snooze 30      # hide Pip for 30 minutes (default 60), or `snooze tomorrow`
./pip.sh interval 60 300  # wait 1–5 min between visits (seconds, snapped to the menu's steps)
./pip.sh quit           # close Pip
./install-desktop.sh    # add "Pip the Penguin" to your app launcher, with the same hide and close
                        # choices on the entry's right-click menu
./install-desktop.sh --remove
```

Or run it directly with `mantle -c . -d`.

## License

[MIT](LICENSE).
