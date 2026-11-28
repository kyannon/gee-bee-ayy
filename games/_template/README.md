# GAME TITLE

| | |
|---|---|
| Releases | CODE (No-Intro name, CRC32) |
| Branch | `game/SLUG` |
| Patches | `patches/CODE/` |
| Status | 16:9: not started · 16:10: not started · 4:3: not started |

## What the game draws past its edges

What the raw wide view shows before any fix (`tools/wsp.py shots SLUG --ratio 16:9 --raw`,
or kyannon.github.io/gba-ds/wide): which layers hold what, what's junk, what's culled.

## Rules

Numbered, in the player's terms, one per behaviour the patch changes or keeps. Each
names the states that show it. Example:

**W-1. The camera.** The level is seen MX pixels further each side; the camera still
stops at the level's edges, so at an edge the player is off-centre by up to MX.
States: `01-level-start`, `02-right-edge`.

## How it's done

Per rule, the addresses and what the fix changes (camera clamp, culling bounds,
tile streaming, HUD positions), and anything learned about the engine.

## States

| State | Ratio | Shows | Rule |
|---|---|---|---|
| `01-level-start` | all | the first level, standing still | W-1 |

## Known issues

What isn't fixed, in plain words (a cut-scene with junk at the sides, a boss whose
arena is exactly 240 wide).

## Log

Dated notes of what was tried, what the owner reported, what changed.
