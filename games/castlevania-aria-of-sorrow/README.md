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
so the *picture's* edge stops at the room's edge. Away from edges Soma stays centred; at an
edge he is up to MX px off-centre, and can stand in the margin (where the GBA showed him at
its screen's edge). The camera gets there by ordinary scrolling in the first frames of a
room (still dark), never by moving it under the game: the game keeps Soma's place relative
to the camera, and moving it on room entry once moved him too (and soft-locked a door).
A room one screen (256 px) wide (307 of the game's 755) keeps the game's camera (x 0): the
margins show the room's own last 16 px on the right (never seen on the GBA) and, past
that and on the left, the room repeating, as the game's own maps do; rooms are walled at
their edges, so that's their walls carrying on. Where those last 16 px (columns 30-31) are
empty, as in most one-screen rooms, the room's last two columns carry on instead (in
symmetric rooms that reads as the wall mirrored), so there are no blank strips.
States: `05-entrance`, `06-corridor-left-edge`, `09-corridor-right-edge`, `10-stair-room`,
`15-save-room`, `16-study`, `17-top-floor`, `18-tall-shaft`, `29-one-screen-door`, `20`-`23`.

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

**W-5. Boot screens, menus, the opening.** The "Licensed by Nintendo" and Konami screens,
the file select, the name entry and the pause menu fill the picture with their background
colour: their 240-px pictures sit on the backdrop colour, which is made to match them
(black, white, the menus' blue, the pause menu's dark red), and on the menus window 0
covers the GBA's x 1-238 with only the backdrop outside it, so nothing of the menus' maps
wraps into the margins (the GBA's own outermost columns show that background colour too). The title and
the eclipse are rotating layers and extend on their own (the room code leaves them alone:
it works only in play, game mode 4). The opening's stairs and shrine (game mode 7) wrap
round: their maps' unused columns 30-31 get a copy of columns 0-1 each frame, so the
forest and ground continue instead of a purple backing layer; the GBA's own picture is
unchanged (checked frame by frame). The map screen stays as the game draws it: see Known issues.
States: `01-konami`, `02-title`, `03-select-data`, `24-name-entry`, `25-intro-stairs`,
`26-intro-shrine`, `27-eclipse`, `13-pause-menu`.

**W-6. The opening cut-scene.** A flying skeleton that waits just past the GBA's right edge
during the first dialogue (in sight in the margin) waits MX+2 px further right; it flies in
from there. State: `28-intro-flyer`.

## How it's done

`wide.c` (compiled to `wide.s` by `mkasm.py`; `wide.s` is committed and assembled by
`patch.py` into free space at 0x08651200) replaces:

- `sub_0803FBBC` / `sub_0803FC6C` (move a layer by dx, dy each frame) with `ws_scroll` /
  `ws_scroll0`: for wide layers, the clamps (W-1) and the streaming (W-2); other layers go
  to the game's own streamers unchanged.
- `sub_0803F710` (draw a whole layer on room entry) with `ws_draw`: decides whether the layer
  is wide (in play, its BGxCNT the room setup: charbase 2, screenblock 28+n, 32x32, text
  mode), draws 64x32 tiles where the game put the camera, and clears screenblock 29 (BG0's
  new right half).
- The main loop's DMA of the shadow display registers (0x080002EE) with a long call to
  `ws_vblank`: the same DMA, then BG1-3CNT of wide layers point at their 64x32 maps
  (screenblocks 2, 4, 6, size 1), and BG0 is 64x32 while BG1 is wide and BG0 has the
  HUD's setup (charbase 0; not dialogue's, which changes BG0 line by line), its columns
  30-31 blanked while it's unscrolled. A wide layer coming back to its room setup (after
  a menu) is redrawn here; drawing BG1 (after the map) marks BG2/3 for that too.
- Boot screens and menus: colour 0 of the palettes at 0x080E683C, 0x080E6C44, the five
  menu copies at 0x080E5E28.. and the pause menu's at 0x080E5C24, W-5. The menus' window:
  `ws_dispcnt`, called from a hook on the main loop's DISPCNT write (0x0800033A), in the
  main menu mode (2) and in play when no room layer is shown, unless the game's windows
  are in use. The opening scenes' columns: `intro_edges` in wide.c.
- The flyer: the immediate of 'adds r4, #0x56' at 0x0805D270 (its x: 0x119 + 0x56), W-6.
- Wide maps only in game mode 4 (0x02000010): the title's eclipse sets BG1 up like a room
  layer and keeps its rotating layer's tiles where the wide maps go.

Per-layer state (which room maps are wide, which were shown last frame) lives at 0x0203FE0C-0x0203FE1F (EWRAM past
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
| `24-name-entry` | 16:9 | name entry | W-5 |
| `25-intro-stairs` | 16:9 | the opening, on the stairs | W-5 |
| `26-intro-shrine` | 16:9 | the opening, the shrine gate | W-5 |
| `27-eclipse` | 16:9 | the title's eclipse | W-5 |
| `28-intro-flyer` | 16:9 | first dialogue (the flyer out of sight) | W-6 |
| `29-one-screen-door` | 16:9 | through a one-screen room's door and back | W-1 |

## Known issues

- **The map screen** shows a sliver of its percentage text at the left margin's edge (it
  uses window 1 and a rotating layer, so the menus' window isn't applied there).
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
- 2026-11-28: owner's device test. Fixed: soft-lock walking left from the stair room into a
  one-screen room (the entry clamp/centring moved Soma past that room's exit check, an
  exit loop with the screen off): the camera is no longer moved on entry, one-screen rooms
  keep x 0. Junk on the eclipse (wide maps over the rotating layer's tiles): play mode only.
  File select's black bars: backdrop blue. Purple bars in the opening: columns wrapped.
  The flyer in the first dialogue: waits further out. States re-made, 29 now.
- 2026-11-28: owner: menus' wrapped edges (file select's torch, name entry's keyboard
  border, the pause menu) and blank strips past one-screen rooms. Menus: window 0 + the
  backdrop colour; rooms: empty columns 30-31 continue the last two columns.
