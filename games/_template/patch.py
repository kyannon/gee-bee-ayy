"""GAME TITLE: widescreen fixes (see README.md beside this file for the rules).

tools/wsp.py build SLUG calls build(p) once per release and ratio; p is a
wslib.Patch. Everything here should be written in terms of p.MX / p.MY (each
margin's size: 22 for 16:9, 8 for 16:10, 10 rows for 4:3) and p.W / p.H (the
picture: 284x160, 256x160, 240x180), so one fix serves all three ratios and
16:10 comes almost for free after 16:9.

The tools you have on p:
  p.read(addr, n) / p.r16 / p.r32       the original ROM
  p.find("4b 1c ?? 20")                 addresses of a byte pattern (?? = any)
  p.write(addr, data, expect=...)       a checked write (expect = the bytes there now)
  p.u8 / p.u16 / p.u32(addr, v, expect=...)
  p.nop(addr, n, expect=...)            Thumb NOPs
  p.data(bytes)                         bytes in free space -> address
  p.thumb(src, syms=, consts=)          assembled into free space -> address (Thumb bit set)
  p.thumb(src, at=ADDR, expect=...)     assembled in place
  p.arm(src, ...)                       the same in ARM mode (IWRAM routines)
  p.bl(at, target, expect=...)          a Thumb BL
  p.hook(at, src, expect, length=4)     BL from at into src in free space (see wslib)
  p.note("...")                         a line for the build report

Addresses are GBA addresses (0x08xxxxxx). Every write in game code should
carry expect=, so a wrong dump fails at build time, not in the game.
"""

# Per release: every address the fixes need, found once and named.
ADDR = {
    "CODE": {
        # "camera_clamp_right": 0x08012345,
    },
}


def build(p):
    a = ADDR[p.code]
    # 1. Camera: let it see MX more pixels each side (clamps at the level's edges, centring on the player).
    # 2. Culling: sprites spawned / drawn / despawned out to the picture's edges, not the GBA's.
    # 3. Backgrounds: tiles streamed in MX pixels (+ a tile) further out.
    # 4. HUD: anchored to the picture's edges (or left in the middle on purpose; say which in README).
    # 5. Screens that can't be fixed: say so in README (Known issues) rather than guess.
    p.note(f"{p.ratio}: {p.W}x{p.H}, margins {p.MX}x{p.MY}: no fixes yet (marker only)")
