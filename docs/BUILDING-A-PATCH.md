# Building a widescreen patch for GBA DS

This is the guide for making a Gee Bee Ayy patch: an IPS that GBA DS
(github.com/kyannon/gba-ds, v1.6.5 or later) shows at 16:9, 16:10 or 4:3, and that
changes the game so the wider picture actually works.

## 1. What GBA DS does, and what the patch must do

GBA DS's side (from its `docs/WIDESCREEN.md`, rules WS-1 to WS-6):

- **The game still draws 240×160.** GBA DS draws that as always and adds margins
  around it with two more renderers, each fed everything the game writes to the
  video hardware but looking a margin's width further out: text backgrounds by
  their scroll, affine (rotating) backgrounds by their reference point, sprites by
  their own position, windows that reach the screen's edge stretched to the
  picture's edge. **Nothing in the margins is GBA DS's own.** They show whatever the
  game has laid out past its screen, right or wrong.
- **The marker turns it on.** A 32-byte block anywhere in the ROM, on a 16-byte
  boundary, that the game never reads (end-of-ROM padding):

  | Offset | Size | Value |
  |---|---|---|
  | 0x00 | 16 | `GBADS-WIDESCREEN` |
  | 0x10 | 1 | version 1 |
  | 0x11 | 1 | ratio's first number (16) |
  | 0x12 | 1 | ratio's second number (9) |
  | 0x13 | 1 | flags, 0 |
  | 0x14 | 2 | picture width, little-endian |
  | 0x16 | 2 | picture height |
  | 0x18 | 8 | zeros |

- **GBA DS reads the marker only from a patch it applied itself** (Extras > Patches,
  or a `.ips` with the ROM's name beside the ROM). A ROM patched beforehand with
  another tool plays at 3:2. (The web player's wide view, and `GBADS_WIDE`, force a
  wide picture on any ROM. That's how you test a pre-patched ROM.)
- **One widescreen patch is on at a time** (WS-1); other patches stay on beside it.
- **The second screen stays 240×160** (WS-4).

The patch's side is **everything else**: making the game draw its world out to the
picture's edges. Unlike GBA DS itself, Gee Bee Ayy patches **may change how the game
plays**: camera limits, where the player sits on screen, which enemies are awake,
HUD positions, culling. The goal is a game that looks and plays right at the new
shape, not an untouched game.

### The three pictures

| Ratio | Picture | Each margin | Order |
|---|---|---|---|
| 16:9 | 284×160 | 22 px left and right | first |
| 16:10 | 256×160 | 8 px left and right | second: the 16:9 fixes with a smaller `p.MX` |
| 4:3 | 240×180 | 10 rows above and below | third: the vertical axis, its own fixes |

Margins are at most 64 px (GBA DS's limit). Every fix is written in terms of `p.MX`
and `p.MY`, so one `patch.py` builds all three.

## 2. The repository's pieces

```
games/<slug>/game.json        title, releases (code, No-Intro name, CRC32), free space, ratios started
games/<slug>/patch.py         build(p): the fixes, through wslib.Patch
games/<slug>/README.md        rules (W-1...), how each is done, states, known issues, log
games/<slug>/states/          scripts/NAME.txt (harness input) -> <ratio>/NAME.ss + NAME.png
patches/<CODE>/<Title> (16-9).ips   the built patches (what players download)
patches/<CODE>/dumps.txt      the CRC32s the patches fit
patches/index.txt             the list, in GBA DS's widescreen/index.txt format
tools/wsp.py, tools/wslib.py  build, check, states, screenshots
```

`patches/` uses exactly the layout and `index.txt` format of gba-ds's `widescreen/`
folder, so GBA DS can download from here with
`GBADS_WIDE_URL=https://raw.githubusercontent.com/kyannon/gee-bee-ayy/main/patches/`
(or by copying a game's folder into gba-ds's `widescreen/`).

**Patch file names** are what players see: `<Title> (16-9).ips`. Keep titles plain
(no tabs or slashes). A second release gets its own `patch_name` in `game.json` if
the titles would clash (`Game (Europe) (16-9).ips`).

**IPS limits:** it can't write past 16 MB. Keep fixes and free space below
0x09000000. If the game has no free space below 16 MB, that needs a BPS (not built
by the tools yet: say so before going that way). A write starting exactly at
0x454F46 is moved a byte earlier automatically.

## 3. The workflow for a game

1. **Branch:** `game/<slug>` from the latest `main`.
2. **Set up:** `tools/wsp.py new <slug> --code AXXE --title "Game" --crc CRC32`.
   Find free space: a long run of 0xFF/0x00 at the ROM's end (check that it really
   is unused: not inside a compressed asset, not read by the game). Record it in
   `game.json` `free_space` as GBA addresses.
3. **Look before fixing:** raw wide shots of a range of moments
   (`wsp.py shots <slug> --ratio 16:9 --raw`, or the web wide view). Note in the
   README what's in the margins: junk tiles, wrap-around, missing sprites, the HUD.
4. **Rules first:** write what the patch will do as numbered rules (W-1...) in the
   game's README, in the player's terms, each with the states that show it.
5. **Fix, 16:9:** add `"16:9": "in progress"` to `game.json` `ratios`, write
   `patch.py`, `wsp.py build <slug> --ratio 16:9`, make states, look at the shots,
   repeat. Send the owner the patch and states.
6. **16:10:** usually the same code with `p.MX = 8`. Check the states; send.
7. **4:3:** the vertical fixes (`p.MY = 10`): camera, row streaming, vertical culling,
   HUD rows. Check the states; send.
8. **Merge** into `main` when the owner says the game is good: `wsp.py check`, index
   up to date, the root README's table updated, in one merge.

## 4. Finding what to change

GBA DS's tools (in the gba-ds clone, host build) do most of the finding:

- `build/host/harness ROM OUT SCRIPT`: frame-by-frame runs, `dumpram`, `peek`,
  `poke`, `io` (I/O registers), `layershot` (each BG layer and the sprites alone),
  `save`/`load` states.
- `tools/ramdiff.py`: RAM before/after an input (camera X moves when you walk right).
- `tools/oam.py ROM STATE`: the sprite table.
- `tools/scout/wwatch.c`: the PCs that write a given address, frame by frame. This
  is how a camera variable leads to the clamp code.
- `llvm-objdump -D -b binary -m arm --adjust-vma=0x08000000 [-M force-thumb] ROM`
  disassembles.
- Many GBA games have public disassemblies or decompilations (pret, etc.): check
  first, and note the source in the README.

## 5. Common fixes

**Camera clamps (the most common).** The game stops scrolling at
`levelWidth - 240`. In 16:9 that would show 22 px past the level's right end, which
is usually junk. Change the clamp to `[MX, levelWidth - 240 - MX]` so the *picture*
(not the GBA's screen) stops at the level's edges. The player then sits up to `MX`
off-centre near edges. That's allowed, and the rule should say so. A level narrower
than the picture (a 256-px arena in 16:9) can't fill it. Centre it and accept the
margins as what they are, or leave the camera alone there; write which.

**Background streaming.** Most scrolling games keep a 256×256 (32×32 tile) map and
write the column (or row) entering the screen just before it shows. The margins then
show **the wrong columns**: the map wraps after 256 px, so a 284-px picture shows the
same columns twice, and the columns being streamed. Fixes, in order of preference:

1. Stream further out: write columns at `±(MX + 8)` px beyond the GBA's edges
   instead of `±8`. That works when the visible width plus margin fits the map:
   256-px maps fit 16:10 (256) only with the streamer's lead at zero. In practice
   **16:9 needs a 512-wide map**.
2. Switch the layer to a 64×32 tile map (BGxCNT screen size 1; it takes the next
   screenblock, so check that VRAM is free there) and change the streamer to write
   64-column rows (its column index `& 63`, its screenblock base for columns 32–63).
   This is the usual 16:9 fix for side-scrollers.
3. For games that redraw the whole map from RAM each frame (rare), widen the loop.

Vertical (4:3) is the same along rows: 180 + streaming lead fits a 256-tall map, so
usually only the lead distance changes.

**Sprite culling and activation.** Games skip drawing objects whose X is outside
`[-width, 240]`, and often stop *updating* or despawn them further out. Widen draw
culling to `[-width - MX, 240 + MX]`. Widen the activation and spawn ranges by at
least `MX` too, or enemies pop in inside the visible margin. OAM X is 9 bits
(-256..255): sprites at X 240..255 are in the right margin, and GBA DS's margins use
their own moved copy, so a sprite the game puts at X = 250 shows correctly.

**HUD.** A HUD drawn on its own BG layer shows that layer's map past 240 px: often
blank, sometimes the HUD again. Clear those tiles, or move HUD pieces outward (a BG
HUD by its scroll, a sprite HUD by its X) so they sit at the picture's corners, not
the GBA's. Say in the rules which the patch does.

**Full-screen graphics (title screens, cut-scenes, menus).** A 240-px illustration
has nothing past its edges. Options: leave it (margins show junk), make the margin
show the backdrop colour (clear the BG map's columns past 30 tiles, or set the layer
to a size that repeats a blank screenblock), or extend the art (rarely worth it).
Most patches settle for "a clean backdrop beside the 240-px picture". Write it as a
rule.

**Bitmap modes (3, 4, 5)** have nothing past 240×160. Treat them like full-screen art.

**Windows and blending** follow the game. A window that covers "the screen" gets
stretched to the picture by GBA DS. A window with explicit edges (a dialogue box)
stays where it is: centred, which is usually right.

**Code in IWRAM.** Many games copy routines to IWRAM at boot. Patch the copy's source
in ROM. A state saved before the patch still holds the old code in RAM, so **make
states again from their scripts whenever the patch changes** (`wsp.py state`).

## 6. Writing fixes (`patch.py`)

`build(p)` runs once per release and ratio. The essentials:

```python
ADDR = {"AXXE": {"clamp_right": 0x08012344, "stream_lead": 0x0801A0F0}}

def build(p):
    a = ADDR[p.code]
    # a constant in a CMP: 'cmp r0, #232' -> the margin added (Thumb, 8-bit immediate)
    p.u16(a["clamp_right"], 0x2800 | (232 - p.MX), expect=0x28E8, note="W-1 camera right clamp")
    # a longer change: hook into free space
    p.hook(a["stream_lead"], f"""
        subs r1, #{8 + p.MX}     @ stream MX further out
        lsrs r1, r1, #3
        bx lr
    """, expect="08 39 c9 08", note="W-2 stream columns MX further out")
    p.note(f"camera clamps {p.MX} px in from the level's edges")
```

- Thumb-1 (ARMv4T) only: `movs`/`adds`/`subs` with flags in unified syntax, 8-bit
  immediates, no `movw`/`cbz`/`it`.
- `expect=` on every write into game code: a wrong dump or a typo fails the build,
  not the game.
- `syms={"name": 0x08001235}` lets code call game functions (odd = Thumb). Out-of-
  range calls get a veneer from the linker.
- A hook's code runs with `lr` = the return address: do the replaced instructions'
  work, `push {lr}` if it calls anything, end with `bx lr`. Don't hook a leaf
  function's body (its `lr` is live): hook its caller, or replace a whole function.
- Look at `build/<slug>/<CODE>-<ratio>.txt` after a build: every write, its note,
  and the ROM's CRC32 before and after.

## 7. Checking

- `wsp.py build` checks each patch applies, and that its marker is where it was put
  and says the right ratio.
- `wsp.py shots` runs GBA DS itself (headless) with the patch beside the ROM, so the
  pictures are exactly what players get. It refuses if GBA DS didn't turn the wide
  picture on.
- `wsp.py check` rebuilds every committed patch from `patch.py` and compares (needs
  the ROMs), then checks `index.txt`.
- The owner checks in the web player and on the device. See `docs/TESTING.md`.
