# Gee Bee Ayy

Widescreen patches for Game Boy Advance games, made for
[GBA DS](https://github.com/kyannon/gba-ds) (v1.6.5 or later). Each game gets a
16:9, a 16:10 and a 4:3 patch: GBA DS shows more of the game to its sides (or above
and below), and the patch changes the game so that wider view works: camera,
scenery, enemies, HUD.

## Games

| Game | Code | 16:9 | 16:10 | 4:3 | Notes |
|---|---|---|---|---|---|
| *(none yet)* | | | | | |

## Using a patch

1. Download the `.ips` for your screen's shape from `patches/<CODE>/`.
2. Put it in GBA DS's `patches/<GAME NAME (CODE)>/` folder (GBA DS makes it the first
   time the game starts).
3. Pause > Extras > Patches: switch it on. The game restarts at the new shape.

Patches are for the ROM dumps listed in each folder's `dumps.txt`. Only one
widescreen patch is on at a time. To try one in a browser, see
[docs/TESTING.md](docs/TESTING.md).

## Making patches

- [docs/BUILDING-A-PATCH.md](docs/BUILDING-A-PATCH.md): the marker GBA DS reads, the
  workflow, and the usual fixes (camera clamps, tile streaming, culling, HUD).
- [docs/TESTING.md](docs/TESTING.md): save states, the web player's wide view, the
  device.
- [docs/NEW-GAME-PROMPT.md](docs/NEW-GAME-PROMPT.md): the prompt for starting a game.
- `tools/wsp.py`: build, check, make states, render GBA DS's own pictures.
- `games/_template/`: a new game's folder.

No ROMs are in this repository, and none are distributed.
