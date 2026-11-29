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
        # Clears the shadow OAM; runs once a frame on every screen. Its epilogue
        # (pop {r4} / pop {r0} / bx r0) is where W-7's margin fill hooks in.
        "frame_epilogue": 0x0800151C,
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
        frames(p, a)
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


def mo(row, col):
    """Byte offset of (row, col) in a 64x64 text BG map (four 32x32 screenblocks)."""
    sb = (col >= 32) + 2 * (row >= 32)
    return sb * 0x800 + ((row & 31) * 32 + (col & 31)) * 2


# The margins' map columns: right 30, 31, 32 (x 240..263), left 61, 62, 63 (x -24..-1).
RIGHT, LEFT = (30, 31, 32), (61, 62, 63)


def frames(p, a):
    """W-7: title / file select frame and the map's border carried into the margins.

    Every frame, after the shadow OAM is cleared, BG3's map (if 64x64) is checked
    against each screen's signature (three tiles); on a match its margin tiles are
    written. The game never writes these columns on these screens, so writing them
    every frame costs a few dozen VRAM stores and changes nothing else."""
    import struct
    # Title and file select: 30x20 frame. Planks: top rows 0/1 tiles 057-059 / 067-069,
    # bottom rows 18/19 tiles 867-869 / 857-859 (V-flipped), three to a plank.
    # Reading across the seam: ... 058 059 057 | col0 058 (top), ... 869 | col0 867 (bottom).
    top = {30: 0, 31: 1, 32: 2, 61: 1, 62: 2, 63: 0}       # 057 + n
    bottom = {30: 1, 31: 2, 32: 0, 61: 0, 62: 1, 63: 2}    # 867 + n
    writes = []
    for c in RIGHT + LEFT:
        writes += [(mo(0, c), 0x057 + top[c]), (mo(1, c), 0x067 + top[c]),
                   (mo(18, c), 0x867 + bottom[c]), (mo(19, c), 0x857 + bottom[c])]
    # The side posts (rows 2-17) are two tiles wide, repeating every four rows:
    # left 055 056 / 065 066 / 038 039 / 048 049, right the same H-flipped (+0x400,
    # columns swapped). They repeat outward: left ... 056 | 055 056 | col0 055,
    # right col29 455 | 456 455 | 456 ...
    left_post = [(0x055, 0x056), (0x065, 0x066), (0x038, 0x039), (0x048, 0x049)]
    right_post = [(0x456, 0x455), (0x466, 0x465), (0x439, 0x438), (0x449, 0x448)]
    for r in range(2, 18):
        l, rt = left_post[(r - 2) % 4], right_post[(r - 2) % 4]
        writes += [(mo(r, 61), l[1]), (mo(r, 62), l[0]), (mo(r, 63), l[1]),
                   (mo(r, 30), rt[0]), (mo(r, 31), rt[1]), (mo(r, 32), rt[0])]
    title = dict(sig=[(mo(0, 0), 0x058), (mo(0, 29), 0x039), (mo(18, 0), 0x867)], writes=writes, copies=[])
    # Map: BG3's yellow border is 32 columns wide (cols 30/31 are border already),
    # cols 32-63 are transparent. Copy plain border columns (no frame, no shadow: col 29
    # holds the frame's drop shadow): 32 <- 0, 61 <- 30, 62 <- 31, 63 <- 30 ten rows on,
    # so the stars don't line up in pairs.
    copies = []
    for r in range(32):
        copies += [(mo(r, 32), mo(r, 0)), (mo(r, 61), mo(r, 30)), (mo(r, 62), mo(r, 31)),
                   (mo(r, 63), mo((r + 10) % 32, 30))]
    worldmap = dict(sig=[(mo(3, 1), 0x1092), (mo(18, 1), 0x1892), (mo(4, 1), 0x1494)], writes=[], copies=copies)

    recs = []
    for scr in (title, worldmap):
        b = b"".join(struct.pack("<HH", o, v) for o, v in scr["sig"])
        b += b"".join(struct.pack("<HH", o, v) for o, v in scr["writes"]) + b"\xff\xff\xff\xff"
        b += b"".join(struct.pack("<HH", d, s_) for d, s_ in scr["copies"]) + b"\xff\xff\xff\xff"
        recs.append(p.data(b, note="W-7 margin tiles for one screen"))
    table = p.data(struct.pack(f"<{len(recs) + 1}I", *recs, 0), note="W-7 screens")
    p.hook(a["frame_epilogue"], f"""
        push {{r5-r7}}
        ldr r0, =0x0400000E         @ BG3CNT
        ldrh r0, [r0]
        lsrs r1, r0, #14
        cmp r1, #3                  @ 64x64 tiles only
        bne 9f
        lsls r1, r0, #19
        lsrs r1, r1, #27            @ screenblock
        lsls r1, r1, #11
        movs r2, #6
        lsls r2, r2, #24
        adds r1, r1, r2             @ r1 = BG3 map in VRAM
        ldr r4, =0x{table:08X}
    1:  ldr r2, [r4]                @ next screen's record
        cmp r2, #0
        beq 9f
        adds r4, #4
        movs r3, #3
    2:  ldrh r5, [r2]               @ signature: offset, tile
        ldrh r6, [r2, #2]
        adds r2, #4
        ldrh r7, [r1, r5]
        cmp r7, r6
        bne 1b
        subs r3, #1
        bne 2b
        ldr r7, =0xFFFF
    3:  ldrh r5, [r2]               @ writes: offset, tile
        ldrh r6, [r2, #2]
        adds r2, #4
        cmp r5, r7
        beq 4f
        strh r6, [r1, r5]
        b 3b
    4:  ldrh r5, [r2]               @ copies: to, from
        ldrh r6, [r2, #2]
        adds r2, #4
        cmp r5, r7
        beq 9f
        ldrh r6, [r1, r6]
        strh r6, [r1, r5]
        b 4b
    9:  pop {{r5-r7}}
        pop {{r4}}                  @ the hooked function's own epilogue
        pop {{r0}}
        bx r0
    """, expect="10 bc 01 bc", note="W-7 margin tiles for the title, file select and map")
