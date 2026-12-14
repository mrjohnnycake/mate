# Mate

3D chess on four sculpted sets, against the computer or a friend on the same computer. It runs as a standalone app on [Omarchy](https://omarchy.org) and follows the desktop's current theme.

Mate is a fork of **Checkmate**, the chess game in Omarchy's Game Vibes, turned into an app of its own. Changes from the original:

- **A gentler opening.** On every level the computer warms up over the first 22 moves instead of playing at full strength from move one.
- **An easier Casual level.** On half of its moves, Casual plays carelessly and picks any move within about three pawns of its best. It can leave pieces hanging and miss tactics, but it still finishes a checkmate when it has one.
- **Standalone.** Game Vibes doesn't list it. It has its own launcher and its own copy of three.js.

## Install

```bash
git clone https://github.com/mrjohnnycake/mate.git ~/Games/mate
~/Games/mate/install.sh
```

This adds a `mate` command and a **Mate** entry to the app launcher (Super + Space). If you move the folder, run `install.sh` again.

It needs Omarchy for `omarchy-launch-webapp` and `omarchy-theme-color`, and `jq`.

## Play

- Click a piece, then a highlighted square. Right-drag to orbit the board, and scroll to zoom.
- **Space** to play, **N** for a new match, **?** for every keyboard shortcut.
- Pick Casual, Thoughtful or Challenging on the title screen.

## Files

| File | What it is |
|---|---|
| `index.html` | the whole game: rules, engine, sculpted sets, and interface |
| `icon.svg` | app icon |
| `scenes/` | backdrops for the four sets |
| `three.min.js` | three.js 0.180 with its bloom passes |
| `install.sh` | installs the launcher and the app entry |
