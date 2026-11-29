# DoubleTake

Double-click empty desktop space to hide or show your desktop icons on KDE Plasma 6, like the Quick-Hide feature in Stardock Fences on Windows.

DoubleTake is a lightly modified copy of Plasma's own Folder View desktop, so icons, dragging, renaming, previews and right-click menus all work as usual.

- Double-click empty space: icons fade out on every screen. Double-click again: they come back.
- Double-clicking an icon still opens it.
- Right-click the desktop for a **Hide Desktop Icons** / **Show Desktop Icons** fallback.
- The hidden state is remembered across reboots.

## Requirements

Plasma 6.8 (`plasma-desktop` 6.8.x). Each release tracks one Plasma minor version, because it is built from that version's Folder View.

## Install

**Arch (AUR):** `plasma6-applets-doubletake` (coming soon)

**Manual:**

```bash
git clone https://github.com/SakridLyfe/DoubleTake.git
cp -r DoubleTake/package ~/.local/share/plasma/plasmoids/io.github.sakridlyfe.doubletake
```

Then right-click the desktop → **Desktop and Wallpaper** → **Layout** → **DoubleTake**, on each screen.

`install.sh` is the author's own setup script: it symlinks the package and switches every Folder View desktop to DoubleTake by editing Plasma's config, with a backup first.

## Uninstall

Switch **Layout** back to **Folder View** before removing the package, or the desktop will be blank until you do.

## License

GPL-2.0-or-later. Based on Plasma's Folder View by Eike Hein and the KDE community; all original copyright notices are kept. Changes are marked `DoubleTake` in the source (`grep -rn DoubleTake package/`).
