# Castlevania - Aria of Sorrow

| | |
|---|---|
| Releases | A2CE (Castlevania - Aria of Sorrow (USA), CRC32 35536183) |
| Branch | `game/castlevania-aria-of-sorrow` |
| Patches | `patches/A2CE/` |
| Status | 16:9: in progress · 16:10: not started · 4:3: not started |

Reference: the cvaos decompilation (github.com/testyourmine/cvaos) for names and
structures; everything else was found with GBA DS's harness and wwatch.

## What the game draws past its edges

Raw 16:9 (`tools/wsp.py shots castlevania-aria-of-sorrow --ratio 16:9 --raw`), before any fix:

- **Rooms (BG1-3) wrap.** Every room layer is a 32x32-tile map (screenblocks 29-31) and the
  game streams one column / row as the camera moves (sub_0803F3F8 and its siblings). A
  284-px picture shows 28 px of the same columns twice: the left margin repeats what's at
  the GBA's right edge (doors and walls appear on both sides).
- **At a room's edge** the camera stops with the GBA's screen at the edge (x 0 or
  width - 240), so the margin shows whatever is past the room: wrapped columns.
- **Rooms are whole 256-px screens wide.** A one-screen room keeps its camera at x 0; the
  room's last 16 px are never on the GBA's screen.
- **The HUD** (HP/MP bars, BG0, plus the HP number as sprites) sits at the GBA's top-left.
  BG0 is 32 tiles wide too, so its column 0 (the HP orb) wraps into the right margin's
  last 6 px, and its columns 30-31 hold leftovers that are never shown unscrolled.
- **Sprites** aren't culled at the GBA's edges: enemies, doors and candles draw into the
  margins. Enemies spawn 80 px beyond the GBA's edges (sub_0800F4F8: camera -80..+320),
  so nothing pops in inside the 22-px margins.
- **Full-screen pictures:** the Konami logo has green bars in its margins; the save-file
  screen shows black with bits of its torches; the intro's moon and title are affine
  (they extend on their own).

## Rules

**W-1. The camera.** In rooms the camera keeps MX px (22 at 16:9) inside the room's edges,
so the *picture's* edge stops at the room's edge. Away from edges Soma stays centred; at
an edge he is up to MX px off-centre. A room one screen (256 px) wide is centred (camera
x 8): the picture shows the whole room plus 14 px either side, where the room's main layer
is empty and the back layers continue. A room's other layers (parallax, backdrops) start
where the game would have put them for the clamped camera.
States: `02-entrance`, `04-corridor-left-edge`, `06-room-right-edge`.

**W-2. Room backgrounds.** All three room layers use 64x32-tile maps (screenblocks 2-7, free
during play) and are streamed 8 px beyond the picture's edges, so the margins show the room
itself: no repeated columns, no half-drawn ones, at any scrolling speed. Back layers that
are smaller than the picture repeat past their own edges (skies, castle silhouettes).
States: `03-corridor`, `05-corridor-scrolling`, `06-room-right-edge`.

**W-3. HUD.** The HUD stays where the game puts it, at the GBA's top-left (22 px in from the
picture's corner at 16:9). BG0 is widened too, so nothing of it wraps into the margins.
The enemy-name box stays at the GBA's bottom-right.
States: all gameplay states.

**W-4. Enemies and objects.** Unchanged: they already draw into the margins and spawn
before they reach them.

## How it's done

`wide.c` (compiled to `wide.s` by `mkasm.py`; `wide.s` is committed and assembled by
`patch.py` into free space at 0x08651200) replaces:

- `sub_0803FBBC` / `sub_0803FC6C` (move a layer by dx, dy each frame) with `ws_scroll` /
  `ws_scroll0`: for wide layers, the clamps (W-1) and the streaming (W-2); other layers go
  to the game's own streamers unchanged.
- `sub_0803F710` (draw a whole layer on room entry) with `ws_draw`: decides whether the layer
  is wide (its BGxCNT is the room setup: charbase 2, screenblock 28+n, 32x32, text mode),
  clamps BG1's start, moves BG2/3's start the way `sub_0800ED5C`/`sub_0800EE54` would for
  the clamped camera, draws 64x32 tiles, and clears screenblock 29 (BG0's new right half).
- The main loop's DMA of the shadow display registers (0x080002EE) with a long call to
  `ws_vblank`: the same DMA, then BG1-3CNT of wide layers point at their 64x32 maps
  (screenblocks 2, 4, 6, size 1), and BG0 is 64x32 while BG1 is wide, its columns 30-31
  blanked while it's unscrolled.

Per-layer flags (which layers are wide) and BG1's entry clamp live at 0x0203FE00 (EWRAM past
the game's data, zero in every state looked at). The game's map writes all go through
these functions (checked with wwatch: the column/row queue at 0x08001580, the full draw,
and a clear of screenblocks 29-31 on room changes).

## States

| State | Ratio | Shows | Rule |
|---|---|---|---|
| (made at the end of 16:9) | | | |

## Known issues

- To be filled as 16:9 is checked.

## Log

- 2026-11-28: raw look, wide maps + camera clamp + HUD wrap fix; first 16:9 build.
