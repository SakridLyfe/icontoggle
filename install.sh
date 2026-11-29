#!/usr/bin/env bash
# DoubleTake installer
#   ./install.sh            link the package into Plasma and switch every desktop to DoubleTake
#   ./install.sh --link     only link the package (pick it yourself in Desktop and Wallpaper > Layout)
#   ./install.sh --uninstall switch desktops back to Folder View and remove the link
set -euo pipefail

HERE="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
ID="io.github.sakridlyfe.doubletake"
LINK="$HOME/.local/share/plasma/plasmoids/$ID"
RC="$HOME/.config/plasma-org.kde.plasma.desktop-appletsrc"

switch_desktops() { # $1 = from plugin, $2 = to plugin
    cp "$RC" "$HERE/backup/plasma-appletsrc.$(date +%Y%m%d-%H%M%S)"
    systemctl --user stop plasma-plasmashell.service
    sed -i "s/^plugin=$1\$/plugin=$2/" "$RC"
    systemctl --user start plasma-plasmashell.service
}

mkdir -p "$HERE/backup" "$(dirname "$LINK")"

case "${1:-}" in
    --uninstall)
        switch_desktops "$ID" "org.kde.plasma.folder"
        rm -f "$LINK"
        echo "DoubleTake removed; desktops are back on Folder View."
        ;;
    *)
        ln -sfn "$HERE/package" "$LINK"
        echo "Linked $LINK -> $HERE/package"
        if [[ "${1:-}" != "--link" ]]; then
            switch_desktops "org.kde.plasma.folder" "$ID"
            echo "All Folder View desktops switched to DoubleTake."
        fi
        ;;
esac
