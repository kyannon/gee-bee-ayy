# Testing a patch

## Save states

Each game keeps the moments worth checking as save states:

```
games/<slug>/states/scripts/NAME.txt   how to get there (GBA DS harness commands), committed
games/<slug>/states/16-9/NAME.ss       the state, made on the 16:9-patched ROM
games/<slug>/states/16-9/NAME.png      what GBA DS shows there with the patch (284×160)
games/<slug>/states/16-10/..., 4-3/... the same per ratio
games/<slug>/states/base/NAME.ss       states on the unpatched ROM (for --raw looks)
```

- **Made with GBA DS's harness** (`tools/wsp.py state <slug> NAME --ratio 16:9`): the
  script's inputs from power-on, or from `--from STATE` (a state the owner sent,
  from the web player's Save State, or an earlier one). `--sav FILE` gives the game a
  battery save (for a moment deep into the game). They're mGBA state files, the same
  format the web player and GBA DS load.
- **One state per ratio**, made on that ratio's patched ROM, because the patch can
  change code the game copied to RAM, and a state carries RAM. When `patch.py`
  changes, make the states again (same command; the script is kept for that).
- **Name them by order and moment:** `01-title`, `02-level-1-start`,
  `03-level-1-right-edge`, `04-boss-arena`, `05-pause-menu`. Choose them for the
  edge cases: level edges (the camera clamp), fast scrolling (streaming), many
  enemies just off the GBA's screen (culling), the HUD, menus and cut-scenes,
  vertical scrolling (4:3), and any rule's own moment. Each rule in the game's
  README names its states.
- The PNG beside each state is GBA DS's own picture (the app, headless, with the
  patch beside the ROM), so it's what the owner should see.

`wsp.py shots <slug> --ratio 16:9` redraws every state's picture into
`build/shots/` with a contact sheet; `--raw` shows the unpatched game forced wide
(what the margins hold before any fix).

## In the web player's wide view

https://kyannon.github.io/gba-ds/wide (GBA DS's web player with the **Wide view**
setting in its bar: 16:9, 16:10, 4:3 or Off). Two ways to play a patch there:

**A. A patched ROM** (quickest):
1. Apply the patch to your ROM (`tools/wsp.py apply <slug> --ratio 16:9` in a
   session, or any IPS patcher such as Rom Patcher JS).
2. Set **Wide view** to the patch's ratio. GBA DS reads the marker only from patches
   it applies itself, so a pre-patched ROM needs the wide view to be wide.
3. Drop the patched ROM on the page, then drop the state (`.ss`) to jump there.

**B. The patch, applied by GBA DS** (as on the device; Chrome or Edge, which can use a
folder):
1. Choose a folder in the start screen's *Your files* box, start the game once so
   GBA DS makes `patches/<GAME NAME (CODE)>/`, and put the `.ips` there.
2. Wide view **Off** (the marker then decides), reload, start the game, Pause >
   Extras > Patches, switch the patch on (the game restarts).
3. Drop the state (`.ss`).

What to look at, every state: the margins hold the game's own world (no repeated
columns, no half-drawn tiles, no garbage), sprites draw and move through the
margins, nothing pops in inside them, the HUD sits where the rule says, and the
camera stops with the picture's edge at the level's edge.

## On the device

Put the `.ips` in GBA DS's `patches/<GAME NAME (CODE)>/` folder (made the first time
the game starts) and switch it on in Pause > Extras > Patches. A patched game gets
its own battery save and states unless you change that in the same menu. To try a
state there, load it from the web player's folder, or ask for one in GBA DS's slot
format.

Once a game is merged, GBA DS can offer its patches for download from this
repository: `GBADS_WIDE_URL=https://raw.githubusercontent.com/kyannon/gee-bee-ayy/main/patches/`,
or by copying the game's folder into gba-ds's `widescreen/`.

## Tool setup for sessions

`tools/wsp.py` needs Python 3 with Pillow, clang + ld.lld + llvm-objcopy (for
assembly), and GBA DS's host build beside this repository:

```
git clone https://github.com/kyannon/gba-ds ../gba-ds
(cd ../gba-ds && scripts/setup-host.sh)     # builds build/host/gba-ds and harness
tools/wsp.py selftest                       # the whole chain on GBA DS's test ROM
```

ROMs go in `roms/` (never committed); `wsp.py` finds a release's ROM there by CRC32.
