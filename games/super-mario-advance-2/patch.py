"""Super Mario Advance 2 - Super Mario World: widescreen fixes (rules in README.md).

SMA2's engine is a C port of the SNES game's 65816 code: the same routines,
working on a block of RAM laid out like the SNES game's. Names below follow the
SNES disassembly (SMWDisC) where the routine is recognisably the same.

RAM (AA2E):
  G  = 0x03002340          globals base
  G+0x8C4 = 0x03002C04     Layer 1 X (the camera, SNES $1A), working copy
  G+0x864 = 0x03002BA4     camera step this frame (SNES $1462-ish)
  G+0x1C58 = 0x03003F98    P: pointer to the level block (0x03004378 in levels)
  P+0x28                   the camera's left limit (0 in every level seen)
  P+0x1175                 the level's width in screens of 256 px (SNES $5E)
  G+0x1C90 = 0x03003FD0    Mario's X in the level (SNES $94); +0x1C78 his screen X
"""

ADDR = {
    "AA2E": {
        # Horizontal levels' camera clamp (SNES CODE_00F713 area), in the routine at 0x08006434.
        "h_clamp": 0x0800650E,      # ldrh r0,[r5] ... b 0x0800664A: 0x5E bytes replaced
        "h_clamp_len": 0x5E,        # up to and including the 'b 0x0800664A' at 0x0800656A
        "h_clamp_end": 0x0800664A,  # the code after the clamp
        # Vertical levels' X clamp: [0, 0x110] (two screens wide, 512 - 240 = 272).
        "v_left": 0x0800662E,       # cmp r0,#0 / bge / movs r2,#0 (r0 = X << 16)
        "v_right": 0x08006638,      # movs r1,#0x88 / lsls r1,r1,#1
        # Mario and the screen's edges (SNES CODE_00E9A1 area), routine at 0x0806B7C8.
        "edge_skip": 0x0806B834,    # adds r0,#0x10: screen X -16..-3 -> no boundary checks (he falls)
        "edge_right": 0x0806B8CA,   # ldrh r0,[r0] / adds r0,r0,r3: camera + 0xE8, the right push
        "edge_left": 0x0806B8FC,    # subs r1,#2: Mario X - 2 < camera -> pushed right
        # Sprites' despawn ranges (SNES SubOffscreen), (right, left) pairs relative to the camera,
        # read by the routines at 0x0802EE08, 0x0802EED8 and 0x0802EFA8.
        "offscreen": [(0x080FF7D8, 5), (0x080FF7EC, 5), (0x080FF800, 4)],
    },
}

G = 0x03002340


def build(p):
    a = ADDR[p.code]
    MX = p.MX
    if p.wide:
        camera(p, a, MX)
        edges(p, a, MX)
        despawn(p, a, MX)
    p.note(f"{p.ratio}: {p.W}x{p.H}, margins {p.MX}x{p.MY}")


def camera(p, a, MX):
    """W-1: the camera stops with the picture's edges at the level's edges."""
    at = a["h_clamp"]
    old = p.read(at, a["h_clamp_len"])
    # The replaced block: cam += step, clamp to [P+0x28, last screen's right edge], store.
    hook = p.thumb(f"""
        push {{r4-r7, lr}}
        ldr r6, =0x03002C04         @ &camera X
        ldrh r0, [r6]
        ldr r1, =0x03002BA4         @ &step
        ldrh r1, [r1]
        adds r0, r0, r1
        lsls r0, r0, #16
        asrs r0, r0, #16            @ new camera X, signed
        ldr r7, =0x03003F98
        ldr r7, [r7]                @ P
        ldrh r4, [r7, #0x28]        @ left limit (0)
        ldr r2, =0x1175
        ldrb r5, [r7, r2]           @ screens
        subs r5, #1
        lsls r5, r5, #24
        asrs r5, r5, #16            @ (screens - 1) * 256, signed as the game does
        bpl 1f
        movs r5, #0x80
    1:  cmp r5, #0
        beq 2f
        adds r5, #16                @ right limit: screens * 256 - 240
    2:  adds r5, r5, r4             @ (the game adds the left limit when it clamps right)
        ldr r3, =0x03002BC6         @ game mode: 0x24 = level running
        ldrb r3, [r3]
        cmp r3, #0x24
        bne 6f                      @ loading / fading in: the game's own clamps
        adds r4, #{MX}              @ widened: [left + MX, right - MX]
        subs r5, #{MX}
    6:
        cmp r5, r4
        bge 3f
        adds r0, r4, r5             @ a level narrower than the picture: centre it
        asrs r0, r0, #1
        b 5f
    3:  cmp r0, r4
        bge 4f
        movs r0, r4
    4:  cmp r0, r5
        ble 5f
        movs r0, r5
    5:  strh r0, [r6]
        pop {{r4-r7}}
        pop {{r0}}
        bx r0
    """, note="W-1 camera clamp, horizontal levels")
    from wslib import thumb_bl
    new = thumb_bl(at, hook) + thumb_branch(at + 4, a["h_clamp_end"])
    new += b"\xc0\x46" * ((len(old) - len(new)) // 2)
    p.write(at, new, expect=old, note="W-1 camera clamp -> hook")
    # Vertical levels: X in [MX, 0x110 - MX].
    # (r0 holds the new X shifted left by 16, r2 the X itself: compare the X)
    p.hook(a["v_left"], f"""
        asrs r0, r0, #16
        cmp r0, #{MX}
        bge 1f
        movs r2, #{MX}
    1:  bx lr
    """, expect="00 28 00 da 00 22", length=6, note="W-1 vertical levels: camera X >= MX")
    hi = 0x110 - MX
    assert hi % 2 == 0 and hi // 2 < 256
    p.write(a["v_right"], bytes([hi // 2, 0x21, 0x49, 0x00]), expect="88 21 49 00",
            note="W-1 vertical levels: camera X <= 0x110 - MX")
    p.note(f"W-1: camera X clamped to [{MX}, right - {MX}]; levels narrower than the picture centred")


def thumb_branch(at, target):
    d = (target - (at + 4)) >> 1
    assert -1024 <= d < 1024
    return bytes([d & 0xFF, 0xE0 | ((d >> 8) & 0x7)])


def edges(p, a, MX):
    """W-2: Mario's screen edges are the picture's edges, not the GBA's."""
    # The game skips Mario's boundary checks (and he drops through the floor) when his
    # screen X is -16..-3: a range he never reaches when the camera can't leave him.
    p.u16(a["edge_skip"], 0x3000 | (0x10 + MX), expect=0x3010, note="W-2 'off the left edge' range moved MX left")
    p.u16(a["edge_left"], 0x3100 | (MX - 2), expect=0x3902, note="W-2 left push at the picture's edge")
    p.hook(a["edge_right"], f"""
        ldrh r0, [r0]
        adds r0, r0, r3
        adds r0, #{MX}
        bx lr
    """, expect="00 88 c0 18", note="W-2 right push at the picture's edge")


def despawn(p, a, MX):
    """W-3: sprites stay alive until they are past the picture's edge, not the GBA's."""
    import struct
    for at, n in a["offscreen"]:
        old = p.read(at, 4 * n)
        pairs = struct.unpack(f"<{2 * n}h", old)
        new = []
        for i in range(0, len(pairs), 2):
            right, left = pairs[i], pairs[i + 1]
            # every right bound is >= 0x130, past the picture already; a left bound moves out by MX
            new += [right, left - MX if left < 0 else left]
        p.write(at, struct.pack(f"<{2 * n}h", *new), expect=old,
                note=f"W-3 despawn ranges, left bounds {MX} px further out")
