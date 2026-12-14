#!/bin/bash
# Install Mate as a standalone app: a `mate` command and an app launcher entry that open this folder's
# index.html in a Chrome app window, in the current Omarchy theme. Run it again after moving the folder.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
mkdir -p ~/.local/bin ~/.local/share/applications

cat > ~/.local/bin/mate <<LAUNCHER
#!/bin/bash
# Open Mate, a standalone app (not part of Game Vibes), in a Chrome app window in the current Omarchy theme.
set -euo pipefail
game="$here/index.html"
palette=\$(omarchy-theme-color --all | jq -Rrn '[inputs | split("\t") | {(.[0]): .[1]}] | add | tojson | @uri')
url="file://\$(jq -rn --arg path "\$game" '\$path | split("/") | map(@uri) | join("/")')#palette=\$palette"
exec omarchy-launch-webapp "\$url"
LAUNCHER
chmod +x ~/.local/bin/mate

cat > ~/.local/share/applications/mate.desktop <<ENTRY
[Desktop Entry]
Version=1.0
Type=Application
Name=Mate
Comment=Chess against the computer or a friend
Exec=$HOME/.local/bin/mate
Icon=$here/icon.svg
Categories=Game;BoardGame;
Keywords=chess;game;checkmate;board;strategy;king;
Terminal=false
StartupNotify=true
ENTRY
update-desktop-database ~/.local/share/applications 2>/dev/null || true
echo "Installed: run 'mate', or find Mate in the app launcher."
