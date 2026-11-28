"""Castlevania - Aria of Sorrow: widescreen fixes (see README.md beside this file for the rules).

tools/wsp.py build castlevania-aria-of-sorrow calls build(p) once per release and ratio.

Most of the work is in wide.c (compiled to wide.s with mkasm.py; wide.s is what's assembled
here): the room layers' wide maps and streaming, and the camera clamp. This file puts it
in free space and points the game at it.
"""
import os
import struct

HERE = os.path.dirname(os.path.abspath(__file__))

ADDR = {
    "A2CE": {
        # the game's functions wide.c calls (Thumb)
        "TileAt": 0x08001995,                  # sub_08001994(meta, col, row): a layer's tile
        "BgCmdBuffer_WriteData": 0x08001581,   # queue a run of map entries for vblank
        "ScrollRight": 0x0803F3F9,             # sub_0803F3F8 .. the game's own streamers,
        "ScrollLeft": 0x0803F4C9,              # still used for layers that aren't wide
        "ScrollDown": 0x0803F581,
        "ScrollUp": 0x0803F651,
        "ScrollDown0": 0x0803FA11,
        "ScrollUp0": 0x0803FAE1,
        # replaced by wide.c (each entry becomes a jump)
        "scroll": 0x0803FBBC,                  # sub_0803FBBC(bg, dx, dy): move a layer (rooms)
        "scroll0": 0x0803FC6C,                 # sub_0803FC6C: the same, rooms without the 48-px top
        "draw": 0x0803F710,                    # sub_0803F710(bg): draw a whole layer (room entry)
        # the main loop's DMA of the shadow display registers to BG0CNT.. (vblank)
        "regcopy": 0x080002EE,
        "regcopy_lit": 0x08000374,             # its source literal (0x03002C60), used only there
        # the main loop's DISPCNT write: 'movs r0,#0x80; lsls r0,#19; ldr r1,=0x03002CB0; ldrh r1,[r1];
        # strh r1,[r0]'; the hook above freed the literal at 0x08000378
        "dispcnt": 0x0800033A,
        "dispcnt_lit": 0x08000378,
        # pause menu palette: colour 0 (backdrop, seen only past the menu) navy 0x1001
        "pal_pause": 0x080E5C24,
        # boot screens' palettes: colour 0 is the backdrop, never seen on the GBA (W-5)
        "pal_license": 0x080E683C,             # "Licensed by Nintendo": black picture, backdrop 0x3524
        "pal_konami": 0x080E6C44,              # Konami logo: white picture, backdrop green 0x03E0
        # opening cut-scene: a flying skeleton waits at room x 0x119 + 0x56 = 367 ('adds r4, #0x56'),
        # just past the GBA's right edge
        "intro_flyer": 0x0805D270,
        # file select / name entry: a 240-px blue picture on a black backdrop (5 copies)
        "pal_menu": (0x080E5E28, 0x080E5F28, 0x080E5F48, 0x080E5F68, 0x080E5F88),
    },
}

JUMP = "00 4b 18 47"   # ldr r3, [pc, #0]; bx r3  (then the target word)


def build(p):
    a = ADDR[p.code]
    assert p.MX % 2 == 0 and p.MY % 2 == 0   # (passed as absolute symbols: even = data)

    src = open(os.path.join(HERE, "wide.s")).read()
    table = """
        .word ws_scroll
        .word ws_scroll0
        .word ws_draw
        .word ws_vblank
        .word ws_dispcnt_hook
        .thumb_func
    ws_dispcnt_hook:               @ DISPCNT = ws_dispcnt(); r0 = 0x04000000, r1 = the value, as the game
        push {r2, r3, r4, lr}
        bl ws_dispcnt
        movs r1, r0
        movs r0, #0x80
        lsls r0, r0, #19
        strh r1, [r0]
        pop {r2, r3, r4, pc}       @ called with mov lr, pc: pc from the stack keeps Thumb state
        .thumb_func
    ws_vblank:                     @ the game's DMA, then the wide layers' BGxCNT
        push {r4, lr}
        ldr r2, =0x040000D4
        ldr r0, =0x03002C60
        str r0, [r2]
        ldr r0, =0x04000008
        str r0, [r2, #4]
        ldr r0, =0x84000014
        str r0, [r2, #8]
        ldr r0, [r2, #8]
        bl ws_bgcnt
        pop {r4}
        pop {r0}
        mov pc, r0                 @ called with mov lr, pc: return in Thumb state
        .pool
    """
    syms = {k: a[k] for k in ("TileAt", "BgCmdBuffer_WriteData", "ScrollRight", "ScrollLeft", "ScrollDown",
                              "ScrollUp", "ScrollDown0", "ScrollUp0")}
    syms.update(WS_MX=p.MX, WS_MY=p.MY)
    base = p.thumb(table + "\n" + src, syms=syms, note="W-1/W-2 wide maps, streaming, camera (wide.c)")
    blob = dict((o, d) for o, d, _ in p.writes)[p.off(base & ~1)]
    ent = struct.unpack_from("<5I", blob)
    for e in ent:
        assert e & 1, "entries must be Thumb"
    ws_scroll, ws_scroll0, ws_draw, ws_vblank, ws_dispcnt_hook = ent

    def jump(at, target, expect, note):
        assert at % 4 == 0
        p.write(at, bytes.fromhex(JUMP) + struct.pack("<I", target), expect=expect, note=note)

    jump(a["scroll"], ws_scroll, "f0 b5 47 46 80 b4 05 1c", "W-1/W-2 sub_0803FBBC -> ws_scroll")
    jump(a["scroll0"], ws_scroll0, "f0 b5 47 46 80 b4 05 1c", "W-1/W-2 sub_0803FC6C -> ws_scroll0")
    jump(a["draw"], ws_draw, "f0 b5 57 46 4e 46 45 46", "W-2 sub_0803F710 -> ws_draw")

    # regcopy: ldr r0,=ws_vblank; mov lr,pc; bx r0; ldr r2,=0x040000D4; 4 nops
    p.write(a["regcopy"], bytes.fromhex("21 48 fe 46 00 47 1e 4a c0 46 c0 46 c0 46 c0 46"),
            expect="20 4a 20 48 10 60 20 48 50 60 20 48 90 60 90 68", note="W-2 BGxCNT: wide maps (hook)")
    p.u32(a["regcopy_lit"], ws_vblank, expect=0x03002C60, note="W-2 hook target")
    # dispcnt: ldr r0,=ws_dispcnt_hook; mov lr,pc; bx r0; nop; nop  (the hook stores DISPCNT itself)
    p.write(a["dispcnt"], bytes.fromhex("0f 48 fe 46 00 47 c0 46 c0 46"),
            expect="80 20 c0 04 10 49 09 88 01 80", note="W-5 DISPCNT: menus' window (hook)")
    p.u32(a["dispcnt_lit"], ws_dispcnt_hook, expect=0x04000008, note="W-5 hook target")
    p.u16(a["pal_pause"], 0x0003, expect=0x1001, note="W-5 pause menu backdrop dark red")

    # W-5: the boot logos' margins continue their pictures (black, white)
    p.u16(a["pal_license"], 0x0000, expect=0x3524, note="W-5 license screen backdrop black")
    p.u16(a["pal_konami"], 0x7FFF, expect=0x03E0, note="W-5 Konami logo backdrop white")
    # W-6: the opening's flying skeleton waits past the picture's edge, not just the GBA's
    if p.MX:
        p.u16(a["intro_flyer"], 0x3400 | (0x56 + p.MX + 2), expect=0x3456, note="W-6 opening flyer waits MX+2 px further right")
    for pa in a["pal_menu"]:   # the picture's blue (its colour 4)
        p.u16(pa, 0x5821, expect=0x0000, note="W-5 file select backdrop blue")

    p.note(f"{p.ratio}: BG1-3 64x32 maps in rooms, streamed {p.MX}+8 px / {p.MY}+8 rows out; "
           f"camera kept {p.MX} px inside the room's edges ({p.MY} vertically); rooms one screen wide where the game keeps them")
