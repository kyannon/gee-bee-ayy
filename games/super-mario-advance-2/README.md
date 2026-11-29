# Super Mario Advance 2 - Super Mario World

| | |
|---|---|
| Releases | AA2E (Super Mario Advance 2 - Super Mario World (USA, Australia), CRC32 5206880a) |
| Branch | `game/super-mario-advance-2` |
| Patches | `patches/AA2E/` |
| Status | 16:9: sent for testing · 16:10: not started · 4:3: not started |

SMA2's engine is a C port of the SNES game's 65816 code, compiled to Thumb: the same
routines, working on RAM laid out much like the SNES game's. The SNES disassembly
(SMWDisC) is the best map of it; `patch.py` names the routines after it where they
are recognisably the same. References used: mstan/SuperMarioAdvance2Recomp (its
adaptive widescreen shifts the picture in the renderer instead of changing the game;
its notes gave the level block pointer, the camera and the tile streamer) and
VitorVilela7/wide-snes (the SNES game's widescreen hack: the list of things to fix).

## What the game draws past its edges

Raw 16:9 (unpatched, forced wide), November 2026:

- **Levels:** all four backgrounds are 64×64-tile (512×512) maps. BG1 is the level,
  BG2 the hills behind, BG3 the status bar, BG0 a third layer (empty in Yoshi's
  Island 1). The tile streamer keeps 32 columns, from 128 px left of the camera to
  368 px right of it, and writes the next column 0x120 px ahead (0x30 behind when
  going left). So **mid-level, both margins already show the right level**:
  no repeated columns, no half-drawn tiles.
- **Level edges:** the camera stops at 0 and at `width - 240`, so at the start of a
  level the left margin shows the far end of the 512-px map ring (sky with no
  ground), and at the end the right margin shows whatever the ring holds past the
  level.
- **Sprites:** drawn out to [-32, 271) of the GBA's screen; they show in both
  margins. Some despawn ranges end inside the left margin (one setting despawns 16 px
  left of the GBA's screen).
- **HUD:** BG3, scroll 0; its map is blank past column 30, so the margins beside it
  are empty. GBA DS's own SMA2 profile can show the counters on the second screen.
- **Title, file select:** 240-px screens framed by a wooden border. The right margin
  shows a column of "00" tiles, the left one a strip of the title's background.
- **Map:** a 240-px framed picture; the margins show wrapped strips of the map's
  border (water, stars).
- **Single-screen rooms** (the intro, Yoshi's House): 256 px wide; the game shows
  the left 240.

## Rules

**W-1. The camera stops with the picture's edges at the level's edges.** In horizontal
levels the camera runs from `MX` to `width - 240 - MX` (it used to run from 0 to
`width - 240`), so the picture, not the GBA's screen, stops at the level's ends. Near
an end Mario is up to MX px further from the centre than in the original. Rooms
narrower than the picture (the intro, Yoshi's House, other one-screen rooms) are
centred. While a level is loading or fading in, the game's own limits apply. Vertical
levels (two screens wide) get the same: camera X from MX to `0x110 - MX`.
States: `05-yi1-start`, `06-yi1-left-edge`, `10-yi1-right-edge`, `03-intro-message`.

**W-2. Mario's screen edges are the picture's edges.** The game pushes Mario back when
he gets within 2 px of the screen's left edge or past 0xE8 of the camera, and it
treats a Mario 3–16 px left of the screen as "off the edge" (no boundary checks, so
he drops through the floor). All three now count from the picture's edges. Mario can
walk to the level's very first pixel with the camera at MX, and in autoscroll or
locked-camera rooms the screen pushes him at the picture's edge.
States: `05-yi1-start`, `06-yi1-left-edge`.

**W-3. Sprites live until they're past the picture's edge.** Every left despawn bound
moves MX further out, so nothing disappears inside the left margin. The right bounds
(0x130 and more) are already past the picture. Spawning needs no change: new
enemies come in at the picture's right edge.
States: `08-yi1-banzai-bill`, `09-yi1-rex-group`, `07-yi1-fast-scroll`.

**W-4. Backgrounds: unchanged.** The streamer already writes far enough out (W-1's
camera keeps it inside the level). State: `07-yi1-fast-scroll`.

**W-5. The status bar stays where the game draws it**, over the middle 240 px (the
margins beside it are blank). State: `05-yi1-start`, `11-pause`.

**W-6. Menus and message boxes are left as they are**: centred, 240 px wide.
States: `03-intro-message`, `11-pause`.

**W-7. The title's and file select's wooden frame and the map's yellow border reach
the picture's edges.** Title and file select: the top and bottom planks carry on into
both margins (the same three plank tiles repeating), and the side posts' wood repeats
outward between them, so both margins are wood from top to bottom. Map: the yellow
star border fills both margins (its plain columns, without the frame's drop shadow).
States: `01-title`, `02-file-select`, `04-map-yoshis-house`.

## How it's done

RAM (AA2E): globals G = 0x03002340; camera X (SNES $1A) 0x03002C04 (G+0x8C4, copied
from the level block's +0xD0 each frame); the camera's step this frame 0x03002BA4;
level block pointer P at 0x03003F98 (0x03004378 in levels), P+0x28 the camera's left
limit (0), P+0x1175 the width in 256-px screens, P+0x1E bit 0 vertical level; Mario X
0x03003FD0 / 0x03003FB8 (SNES $94), Y 0x03003FD4 / FBC, screen X 0x03003FB0; game
mode 0x03002BC6 (0x24 = level running); sprite records hold X at +0x10, Y at +0x12.

- **W-1** `0x0800650E` (0x5E bytes, the clamp after `cam += step` in the scroll routine
  at 0x08006434) → a hook in free space: the same clamp with `[left + MX, right - MX]`
  in mode 0x24, the centre when that range is empty. Vertical levels: the constants at
  `0x0800662E` (`cmp/movs #0` → `#MX`) and `0x08006638` (`0x110` → `0x110 - MX`).
  The clamp only runs on frames the camera moves, as in the original.
- **W-2** the screen-boundary routine at 0x0806B7C8 (SNES CODE_00E9A1 area):
  `0x0806B834` `adds r0,#0x10` → `#0x10+MX` (the "off the left edge" range);
  `0x0806B8FC` `subs r1,#2` → `adds r1,#MX-2` (left push); `0x0806B8CA` hook adding MX
  to `camera + 0xE8` (right push).
- **W-7** the shadow-OAM clear at 0x080014F4 runs once a frame on every screen; its
  epilogue (`0x0800151C`) becomes a hook that reads BG3CNT, and if BG3 is a 64×64
  map whose tiles match a screen's signature (title / file select: tiles 058, 039,
  867 at the frame's corners; map: 1092, 1494, 1892 down the border's left edge),
  writes that screen's list of margin tiles or copies its border columns. Columns:
  30–32 right, 61–63 left.
- **W-3** the SubOffscreen tables at `0x080FF7D8` (5 pairs), `0x080FF7EC` (5),
  `0x080FF800` (4), (right, left) per setting, read by 0x0802EE08 / EED8 / EFA8:
  negative (left) entries minus MX. The vertical table (0x080FF7D0) is unchanged.
- Free space: 0x08380000–0x083F0000 (zero padding after the game's data, which ends at
  0x08300670); the marker sits at 0x083FFFE0.

Found on the way: if the clamp moved the camera while the level was loading, Mario
fell through the ground at the start. That happens because his screen X landed in
the "off the left edge" range, which is why W-2 exists, and why W-1 waits for
mode 0x24.

## States

Scripts are written by `states/scripts/gen.py` (run it, then `wsp.py state`). Moments
deep in a level use a "ghost walk": Mario's X and Y are written every frame so he
glides over the enemies and the camera follows as if he ran.

| State | Ratio | Shows | Rule |
|---|---|---|---|
| `01-title` | 16:9 | title screen | W-6 |
| `02-file-select` | 16:9 | Choose a File | W-6 |
| `03-intro-message` | 16:9 | the intro room (one screen, centred) with its message box | W-1, W-6 |
| `04-map-yoshis-house` | 16:9 | the map | W-6 |
| `05-yi1-start` | 16:9 | Yoshi's Island 1 start: picture's left edge = level's left edge | W-1, W-2, W-5 |
| `06-yi1-left-edge` | 16:9 | Mario walked back to the level's first pixels | W-1, W-2 |
| `07-yi1-fast-scroll` | 16:9 | camera moving 6 px a frame | W-3, W-4 |
| `08-yi1-banzai-bill` | 16:9 | Banzai Bill crossing, Rex | W-3 |
| `09-yi1-rex-group` | 16:9 | four Rexes, some in the margins | W-3 |
| `10-yi1-right-edge` | 16:9 | camera at the level's right end (after the goal, so the screen is dimmed by the course-clear) | W-1 |
| `11-pause` | 16:9 | pause menu mid-level | W-5, W-6 |

## Known issues

- **Sprites between 256 and 262 px** (the last 6 px of the 16:9 right margin) can't be
  shown: the GBA's sprite X is 9 bits, so they wrap. A sprite whose left edge is there
  shows only once it moves left of 256. That's a hardware limit, not this patch.
- **Not yet checked:** vertical levels, autoscroll levels, boss rooms (Mode 7 bosses
  use affine layers), Yoshi, cape flight, the side-exit levels. The side-exit check
  still uses the GBA's screen edge. W-1 and W-2 cover them in principle; states are
  to come.

## Log

- 2026-11-28: game set up; raw look; W-1 (camera), W-2 (Mario's screen edges), W-3
  (despawn ranges); 16:9 states 01–11; 16:9 sent to the owner for testing.
- 2026-11-28: owner asked for the title/file select planks and the map's yellow border
  to carry into the margins: W-7 (a hook on the per-frame shadow-OAM clear at
  0x080014F4 writes BG3's margin columns when the screen's tiles match). States 01–11
  remade.
- 2026-11-28: owner: the map's left margin showed the frame's drop shadow (copied from
  column 29), and the title's side posts should repeat outward too. Map margins now
  come from the plain border columns; title / file select margins are wood throughout.
