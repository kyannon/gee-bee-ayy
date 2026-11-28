# Castlevania - Aria of Sorrow

| | |
|---|---|
| Releases | A2CE (Castlevania - Aria of Sorrow (USA), CRC32 35536183) |
| Branch | `game/castlevania-aria-of-sorrow` |
| Patches | `patches/A2CE/` |
| Status | 16:9: sent for testing · 16:10: not started · 4:3: not started |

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
an edge he is up to MX px off-centre. A room one screen (256 px) wide (307 of the game's 755
rooms) is centred (camera x 8): the picture shows the whole room, including the 16 px the
GBA never showed, plus 14 px either side where the room repeats, as the game's own maps
do; rooms are walled at their edges, so that's their walls carrying on. A room's other
layers (parallax, backdrops) start where the game would have put them for the clamped camera.
States: `05-entrance`, `06-corridor-left-edge`, `09-corridor-right-edge`, `10-stair-room`,
`15-save-room`, `16-study`, `17-top-floor`, `18-tall-shaft`, `20`-`23` (boss arenas).

**W-2. Room backgrounds.** All three room layers use 64x32-tile maps (screenblocks 2-7, free
during play) and are streamed 8 px beyond the picture's edges, so the margins show the room
itself: no repeated columns, no half-drawn ones, at any scrolling speed. Back layers that
are smaller than the picture repeat past their own edges (skies, castle silhouettes).
Menus and the map draw over the same VRAM; coming back, the wide maps are drawn again.
States: `07-corridor-enemies`, `08-corridor-fast-scroll` (the camera at its top speed, 8 px a
frame), `11-stair-room-vertical`, `12-stair-room-fast-vertical`, `14-after-map`.

**W-3. HUD.** The HUD stays where the game puts it, at the GBA's top-left (22 px in from the
picture's corner at 16:9). BG0 is widened too, so nothing of it wraps into the margins.
The enemy-name and item boxes stay at the GBA's bottom corners. Dialogue boxes and
portraits are left as the game draws them (centred).
States: all gameplay states; `04-intro-dialogue`, `19-graham-dialogue`.

**W-4. Enemies and objects.** Unchanged: they already draw into the margins and spawn
before they reach them.
States: `07-corridor-enemies`, `20`-`23`.

**W-5. Boot screens and menus.** The "Licensed by Nintendo" and Konami screens fill the
picture (their backdrop colours, green and blue-grey on the GBA where nobody saw them, are
made black and white). The title and the intro are rotating layers and extend on their
own. Menus (file select, name entry, pause, map) stay 240 wide as the game draws them:
see Known issues. States: `01-konami`, `02-title`, `03-select-data`, `13-pause-menu`.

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
  (screenblocks 2, 4, 6, size 1), and BG0 is 64x32 while BG1 is wide and BG0 has the
  HUD's setup (charbase 0; not dialogue's, which changes BG0 line by line), its columns
  30-31 blanked while it's unscrolled. A wide layer coming back to its room setup (after
  a menu) is redrawn here; drawing BG1 (after the map) marks BG2/3 for that too.
- Boot screens: colour 0 of two palettes (0x080E683C, 0x080E6C44), W-5.

Per-layer state (which room maps are wide, which were shown last frame) and BG1's entry clamp live at 0x0203FE04-0x0203FE1F (EWRAM past
the game's data, zero in every state looked at). The game's map writes all go through
these functions (checked with wwatch: the column/row queue at 0x08001580, the full draw,
and a clear of screenblocks 29-31 on room changes).

## States

Scripts in `states/scripts/` run from power-on (new game, name "A", the intro skipped).
Rooms past the first corridor are reached by pointing the entrance's door at another room
for that run (a `poke` into the ROM image in memory; the state itself is ordinary).

| State | Ratio | Shows | Rule |
|---|---|---|---|
| `01-konami` | 16:9 | Konami logo | W-5 |
| `02-title` | 16:9 | title screen | W-5 |
| `03-select-data` | 16:9 | file select (menu) | W-5 |
| `04-intro-dialogue` | 16:9 | opening dialogue with portrait | W-3 |
| `05-entrance` | 16:9 | castle entrance, camera at the room's left edge | W-1 |
| `06-corridor-left-edge` | 16:9 | Castle Corridor's left end and door | W-1, W-2 |
| `07-corridor-enemies` | 16:9 | zombies either side, in the margins | W-2, W-4 |
| `08-corridor-fast-scroll` | 16:9 | camera chasing at 8 px a frame | W-2 |
| `09-corridor-right-edge` | 16:9 | corridor's right end, Soma off-centre | W-1 |
| `10-stair-room` | 16:9 | 2x2 room, its three layers lined up | W-1, W-2 |
| `11-stair-room-vertical` | 16:9 | vertical scrolling, item box | W-2, W-3 |
| `12-stair-room-fast-vertical` | 16:9 | vertical scrolling at 8 px a frame | W-2 |
| `13-pause-menu` | 16:9 | pause menu | W-5 |
| `14-after-map` | 16:9 | the room after pause menu and map | W-2 |
| `15-save-room` | 16:9 | save room (one screen, centred) | W-1 |
| `16-study` | 16:9 | one-screen room | W-1 |
| `17-top-floor` | 16:9 | one-screen room | W-1 |
| `18-tall-shaft` | 16:9 | one screen wide, five tall | W-1, W-2 |
| `19-graham-dialogue` | 16:9 | dialogue in a room | W-3 |
| `20-boss-creaking-skull` | 16:9 | boss arena (3 screens) | W-1, W-4 |
| `21-boss-death` | 16:9 | boss arena | W-1, W-4 |
| `22-boss-big-golem` | 16:9 | boss arena with water effect | W-1, W-4 |
| `23-boss-balore` | 16:9 | boss arena (Balore's hands) | W-1, W-4 |

## Known issues

- **Menus are 240 wide.** File select, name entry, the pause menu and its pages, and the map
  show slivers of their own frames in the margins (the left margin repeats the GBA's last
  6 px; past that, the menu's unused columns). A clean backdrop there would mean moving
  every menu layer's map or covering the GBA area with a sprite window; not done.
- **The HUD isn't at the picture's corner**: it stays 22 px in (W-3). Moving it means
  scrolling BG0, which also carries centred text (area names, dialogue).
- The debug menus (still in the game) aren't touched.

## Log

- 2026-11-28: raw look, wide maps + camera clamp + HUD wrap fix; first 16:9 build.
  Fixed on the way: BG2/3 misaligned after BG1's entry clamp; wide maps first put in
  screenblocks 0-1 (BG0's tile 0: dots everywhere); menus/map leaving stale wide maps;
  one-screen rooms first showed backdrop colours past their edges (now repeat); BG0
  widened during dialogue (strips at the picture's edges). Streaming checked against full
  redraws in 100+ states (incl. 8 px/frame chases): no differences. 16:9 sent.
