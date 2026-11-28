# Gee Bee Ayy: notes for Claude sessions

Widescreen patches (IPS) for Game Boy Advance games, played in GBA DS
(github.com/kyannon/gba-ds, v1.6.5+, its `docs/WIDESCREEN.md`). The owner is
kyannon; they test patches in the web player's wide view
(kyannon.github.io/gba-ds/wide) and on their device, and report back.

Read first: `docs/BUILDING-A-PATCH.md` (the format, the workflow, common fixes),
`docs/TESTING.md` (states, the web player), then the game's `games/<slug>/README.md`.

## The owner's rules

- **One game per branch:** `game/<slug>` (lower-case, dashes), cut from the latest
  `main`, pushed. Nothing is committed on `main` except merges of finished game
  branches and repository-wide changes (tools, docs). Those also go on their own
  topic branch and are merged when done. If the branch already exists, carry on
  on it, merging `main` in first. Sessions can't delete branches: tell the owner
  when one can be deleted.
- **Ratios in order: 16:9, then 16:10, then 4:3.** Send the owner each ratio's patch
  and states when it's ready, and go on to the next only after it works (16:10 is
  usually 16:9's fixes with `p.MX = 8`; 4:3 is the vertical axis).
- **Patches may change the game.** GBA DS's own philosophy (leave the game as it
  is) doesn't apply here: change camera limits, the player's place on screen,
  culling, activation ranges, HUD positions, whatever makes the wide picture right.
  Write each change as a rule in the game's README first.
- **States for testing:** every ratio comes with save states for the edge cases
  (`docs/TESTING.md`), made from committed scripts, each with its GBA DS preview.
- **Say what you couldn't do.** Anything not fixed goes under Known issues in the
  game's README, in plain words.
- **Merge when the owner says the game is good:** merge `main` into the branch,
  `tools/wsp.py check <slug>`, update the root README's table (game, ratios,
  status), then merge into `main` in one step.

## Conventions

- **Commits:** kyannon is the author, Claude the (signed) committer:
  `git commit --author="kyannon <341221214+kyannon@users.noreply.github.com>"`,
  with the session's own git identity, plus the trailers the session asks for.
  Never force-push; never rewrite pushed history.
- **ROMs, battery saves and patched ROMs are never committed** (`roms/`, `*.gba`,
  `*.sav`, `build/` are ignored). Ask the owner to attach ROMs; put them in `roms/`.
  A patched ROM can be sent to the owner for testing, never pushed.
- **Built patches are committed** (`patches/<CODE>/`), rebuilt by `tools/wsp.py
  build`, never edited by hand; `patches/index.txt` is generated (`wsp.py index`).
  CI checks the index on every push.
- **Rules before code:** a change to what a patch does starts with its rule in the
  game's README (W-1, W-2...), then `patch.py`, then its states.
- Dated notes go in the game's README "Log", not here.

## Setup in a session

```
git clone https://github.com/kyannon/gba-ds ../gba-ds   # read-only use; attach it with add_repo
(cd ../gba-ds && scripts/setup-host.sh)                 # ~5 min: build/host/gba-ds, harness
tools/wsp.py selftest                                   # the whole chain on GBA DS's test ROM
```

GBA DS's investigation tools (harness `dumpram`/`peek`/`poke`/`io`/`layershot`,
`tools/ramdiff.py`, `tools/oam.py`, `tools/scout/wwatch.c`, `tools/romxref.py`)
are described in gba-ds's CLAUDE.md, "Testing without the device". Don't change
gba-ds from a Gee Bee Ayy session. If GBA DS needs a change (a bug in its margins,
a new marker flag), describe it to the owner for a gba-ds session.

## Tooling notes

- `tools/wslib.py` (marker, IPS, `Patch`, assembly, index), `tools/wsp.py` (CLI).
  The marker format and `index.txt` format must stay identical to gba-ds's
  `tools/widescreen.py`; re-check it if gba-ds's `docs/WIDESCREEN.md` changes.
- GBA DS pads a ROM a patch grows with zeros (`src/patch.c`); wslib does the same,
  so CRC32s agree.
- `wsp.py shots` checks GBA DS's log for `widescreen: N:D, W x H` and stops if the
  picture didn't turn on.
- Assembly: clang `--target=arm-none-eabi -mcpu=arm7tdmi`, ld.lld (veneers for
  out-of-range BL), llvm-objcopy. Thumb-1 only (`movs`, `adds` in unified syntax).
